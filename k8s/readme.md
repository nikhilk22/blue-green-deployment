                   Deployment (smart-app-green)
                 ┌─────────────────────────────┐
Selector ------> │ matchLabels:                │
                 │   app: smart-app            │
                 │   version: green            │
                 └──────────────┬──────────────┘
                                │ (match pods)
                                ▼
                    Pod Template (actual pods created)
                 ┌─────────────────────────────┐
                 │ labels:                     │
                 │   app: smart-app            │  <-- POD LABELS
                 │   version: green            │
                 └─────────────────────────────┘


1. selector.matchLabels

This tells Kubernetes:

“These are the pods that belong to THIS deployment.”

This part is for Kubernetes’ internal tracking.


2. template.metadata.labels

This assigns labels to the pods that will be created.

These are the actual pod labels that Kubernetes will use to match the selector above.



##############
They must be identical

If the two sets do NOT match:

The Deployment will not recognize its own pods

Rolling updates won't work
