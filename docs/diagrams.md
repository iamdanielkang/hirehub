# HireHub Demo Diagrams

## Architecture

```mermaid
flowchart LR
  applicant[Applicant browser]
  owner[Store owner browser]

  subgraph rails[Rails 8 app]
    public[Public application flow\nPublicApplicationsController]
    portal[Store owner portal\nStorePortal controllers]
    devise[Devise sessions]

    applicant_model[(Applicant)]
    store_model[(Store)]
    application_model[(JobApplication\napplications table)]
    user_model[(User)]
    active_storage[(Active Storage\nvideo attachment)]
  end

  db[(PostgreSQL)]
  files[(Local Active Storage files\nPOC video storage)]

  applicant -->|GET /apply, POST /apply| public
  owner -->|GET /login| devise
  owner -->|GET /store_portal/applicants| portal

  devise --> user_model
  public --> applicant_model
  public --> store_model
  public --> application_model
  public --> active_storage
  portal --> user_model
  portal --> store_model
  portal --> application_model
  portal --> applicant_model
  portal --> active_storage

  user_model --> db
  store_model --> db
  applicant_model --> db
  application_model --> db
  active_storage --> db
  active_storage --> files

  user_model -. owns .-> store_model
  applicant_model -. applies through .-> application_model
  store_model -. receives through .-> application_model
  applicant_model -. has one .-> active_storage
```

## Demo workflow

```mermaid
sequenceDiagram
  actor Applicant
  participant Public as Public application form
  participant App as Rails app
  participant DB as PostgreSQL
  participant Storage as Active Storage
  actor Owner as Store owner
  participant Portal as Store portal

  Applicant->>Public: Opens /apply or /apply/:store_slug
  Public->>App: Loads subscribing stores
  App->>DB: Read Store.subscribing
  DB-->>App: Store list
  App-->>Applicant: Application form

  Applicant->>Public: Enters details, selects store(s), uploads/records optional video
  Public->>App: POST /apply
  App->>DB: Validate/create Applicant
  App->>DB: Resolve selected Store.subscribing IDs
  App->>DB: Create JobApplication per selected store
  alt Video provided
    App->>Storage: Attach applicant video
  end
  App-->>Applicant: Confirmation

  Owner->>Portal: Logs in from /login
  Portal->>App: Authenticate with Devise
  App->>DB: Load current_user.stores
  Owner->>Portal: Opens /store_portal/applicants
  Portal->>DB: Read applications scoped to current owner's stores
  DB-->>Portal: Owner-scoped applicants
  Portal-->>Owner: Applicant list

  Owner->>Portal: Opens applicant detail
  Portal->>DB: Find application through owner scope
  Portal-->>Owner: Applicant details, notes, status, video
  Owner->>Portal: Updates status or notes
  Portal->>DB: Save status/notes
  Portal-->>Owner: Updated applicant detail
```
