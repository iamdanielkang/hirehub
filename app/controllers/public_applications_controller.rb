class PublicApplicationsController < ApplicationController
  def new
    @applicant = Applicant.new
    @source_store = Store.subscribing.find_by(slug: params[:store_slug])
    @stores = Store.subscribing.order(:name)
    @selected_store_ids = Array(@source_store&.id).map(&:to_s)
  end

  def create
    selected_store_ids = Array(applicant_params[:store_ids]).reject(&:blank?)
    @selected_store_ids = selected_store_ids.map(&:to_s)
    selected_stores = Store.subscribing.where(id: selected_store_ids).order(:name)

    @applicant = Applicant.find_or_initialize_by(email: applicant_params[:email])
    @applicant.assign_attributes(applicant_params.except(:store_ids, :video, :recorded_video_data))

    if selected_stores.none?
      @applicant.valid?
      @applicant.errors.add(:base, "Select at least one listed store.")
      return render_new
    end

    ApplicationRecord.transaction do
      @applicant.save!
      attach_video_intro

      selected_stores.each do |store|
        @applicant.job_applications.find_or_create_by!(store: store) do |app|
          app.source_slug = params[:source_slug]
        end
      end
    end

    ApplicationNotificationJob.perform_later(@applicant.id, selected_stores.map(&:id)) if defined?(ApplicationNotificationJob)

    redirect_to application_confirmation_path(@applicant.claim_token), status: :see_other
  rescue ActiveRecord::RecordInvalid
    render_new
  end

  def confirmation
    @applicant = Applicant.find_by!(claim_token: params[:claim_token])
    @applied_stores = @applicant.stores.order(:name)
  end

  private

  def applicant_params
    params.require(:applicant).permit(:first_name, :last_name, :email, :phone, :availability, :experience_summary, :video, :recorded_video_data, store_ids: [])
  end

  def attach_video_intro
    return @applicant.video.attach(applicant_params[:video]) if applicant_params[:video].present?

    recorded_video_data = applicant_params[:recorded_video_data]
    return if recorded_video_data.blank?

    content_type, encoded_data = recorded_video_data.match(/\Adata:(.*?);base64,(.*)\z/m)&.captures
    return if encoded_data.blank?

    @applicant.video.attach(
      io: StringIO.new(Base64.decode64(encoded_data)),
      filename: "video-intro.#{video_extension(content_type)}",
      content_type: content_type.presence || "video/webm"
    )
  end

  def video_extension(content_type)
    case content_type
    when "video/mp4" then "mp4"
    when "video/ogg" then "ogv"
    else "webm"
    end
  end

  def render_new
    @source_store = Store.subscribing.find_by(slug: params[:source_slug])
    @stores = Store.subscribing.order(:name)
    @selected_store_ids ||= Array(@source_store&.id).map(&:to_s)
    render :new, status: :unprocessable_entity
  end
end
