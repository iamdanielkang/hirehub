import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["preview", "playback", "startBtn", "stopBtn", "retakeBtn", "fileInput", "recordedVideoData", "fileName"]

  connect() {
    this.mediaRecorder = null
    this.chunks = []
  }

  disconnect() {
    this.stopStream()
  }

  async start() {
    try {
      this.stream = await navigator.mediaDevices.getUserMedia({ video: true, audio: true })
      this.previewTarget.srcObject = this.stream
      this.previewTarget.muted = true
      this.previewTarget.play()
      this.previewTarget.classList.remove("hidden")
      this.playbackTarget.classList.add("hidden")

      this.chunks = []
      this.recordedVideoDataTarget.value = ""
      this.mediaRecorder = new MediaRecorder(this.stream, this.recorderOptions())
      this.mediaRecorder.ondataavailable = (e) => { if (e.data.size > 0) this.chunks.push(e.data) }
      this.mediaRecorder.onstop = () => this.onRecordingComplete()
      this.mediaRecorder.start()

      this.startBtnTarget.classList.add("hidden")
      this.stopBtnTarget.classList.remove("hidden")
      this.retakeBtnTarget.classList.add("hidden")
    } catch (err) {
      console.error("Camera access denied:", err)
      alert("Unable to access camera. Please allow camera access or upload a video file instead.")
    }
  }

  stop() {
    if (this.mediaRecorder && this.mediaRecorder.state === "recording") {
      this.mediaRecorder.stop()
    }
    this.stopStream()
    this.stopBtnTarget.classList.add("hidden")
  }

  retake() {
    this.playbackTarget.classList.add("hidden")
    this.retakeBtnTarget.classList.add("hidden")
    this.startBtnTarget.classList.remove("hidden")
    this.chunks = []
    this.recordedVideoDataTarget.value = ""
    this.fileInputTarget.value = ""
    this.fileNameTarget.textContent = "No file selected"
  }

  fileSelected() {
    this.recordedVideoDataTarget.value = ""
    this.fileNameTarget.textContent = this.fileInputTarget.files[0]?.name || "No file selected"
  }

  onRecordingComplete() {
    const blob = new Blob(this.chunks, { type: this.chunks[0]?.type || "video/webm" })
    const url = URL.createObjectURL(blob)

    this.previewTarget.classList.add("hidden")
    this.playbackTarget.src = url
    this.playbackTarget.classList.remove("hidden")
    this.retakeBtnTarget.classList.remove("hidden")
    this.startBtnTarget.classList.remove("hidden")

    const reader = new FileReader()
    reader.onloadend = () => {
      this.recordedVideoDataTarget.value = reader.result
    }
    reader.readAsDataURL(blob)

    try {
      const file = new File([blob], "video-intro.webm", { type: blob.type })
      const dataTransfer = new DataTransfer()
      dataTransfer.items.add(file)
      this.fileInputTarget.files = dataTransfer.files
      this.fileNameTarget.textContent = "Recorded video ready"
    } catch (err) {
      console.warn("Browser blocked assigning recorded video to file input; using hidden recorded video fallback.", err)
    }
  }

  stopStream() {
    if (this.stream) {
      this.stream.getTracks().forEach(track => track.stop())
      this.stream = null
    }
  }

  recorderOptions() {
    const mimeType = this.supportedMimeType()
    return mimeType ? { mimeType } : {}
  }

  supportedMimeType() {
    const types = ["video/webm;codecs=vp9,opus", "video/webm;codecs=vp8,opus", "video/webm", "video/mp4"]
    return types.find(t => MediaRecorder.isTypeSupported(t)) || ""
  }
}
