# ShelfCheck — Sync Design

## Offline-First Rule

The Android app should be useful without a network connection. The backend is the source of truth, but the local device has a working cached copy.

## Mutation Queue

Local mutations are queued:

- Add copy.
- Remove copy.
- Restore copy.
- Move copy.
- Add location.
- Edit location.
- Add integration link.
- Resolve manual match.

Each mutation has:

- Local UUID.
- Operation type.
- Payload.
- Created timestamp.
- Retry count.
- Sync status.

## Conflict Handling

Likely conflict cases:

- Same copy edited on both phones.
- Location renamed on one phone while another move is pending.
- Copy removed on one phone while moved on another.

Initial policy:

- Most recent server event wins for simple metadata.
- Copy removal wins over move.
- Location deletion requires reassignment.
- Manual conflict screen only when data loss is possible.

## Pull Sync

Pull changes by monotonic server sequence or updated timestamp.

Recommended:

- Add `server_revision` to syncable tables.
- `/sync/pull?since_revision=1234` returns changed records.
