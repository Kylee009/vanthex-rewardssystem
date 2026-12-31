# VANTHEX ESPORTS [VTX] Rewards Portal

A branded, offline-capable, local-first prototype for the VANTHEX player rewards program.

## Run locally
- Extract the ZIP.
- Open `index.html` in a modern browser for basic local use.
- For installable PWA/offline caching, serve the folder over HTTPS or localhost (for example, VS Code Live Server or `python -m http.server 8000`).
- Open the local URL once while online, then use the browser's Install App option. The service worker caches the app shell.

## Demo admin
- Open the ADMIN tab.
- Default local PIN: `246810`.
- This PIN is only a prototype convenience. It is visible in client-side JavaScript/local browser storage and is NOT secure.

## Reward tiers
1000→300, 2000→500, 2500→700, 3000→900, 4000→1000, 4500→1200, 5000→1500, 6000→2000, 7000→2500, 8000→3000, 10000→4000, 12000→5000, 15000→6500, 20000→9000 diamonds.

## Important limitations before real launch
This is an offline local prototype, not a production multi-user service:
- Data is stored in the current browser's `localStorage`; it is not shared between players, browsers, or devices.
- Local admin access is not secure. Client-side code cannot safely protect admin secrets or payout details.
- Offline submissions cannot be centrally verified or synchronized. A player can alter local browser data.
- Payout/bank details and screenshot data are stored locally and should only be test data.
- A GitHub Pages deployment hosts static files; it does not provide a centralized database or secure server-side admin actions.

## Production architecture recommended
Use GitHub for source/version control and deploy the frontend, then connect it to a backend such as Supabase:
1. Supabase Auth for player/admin identities and role-based access.
2. Postgres tables for profiles, point submissions, claims, VIP levels and payment events.
3. Private Storage bucket for screenshots, with signed URLs and file validation.
4. Row Level Security policies so players can access only their own records and only admins can review/approve/reject/mark paid.
5. Server-side transaction/RPC for claim reservation, balance changes, duplicate prevention and audit logging.
6. Offline queue with an explicit sync state; server re-validates all submissions on reconnect.

Do not collect real bank details or promise real payouts until the production backend, access controls, privacy notice, retention policy and admin workflow have been implemented and tested.
