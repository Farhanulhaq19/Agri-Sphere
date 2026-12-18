# AgriSphere — Requirements Traceability (Report Chapter 3)

Every functional requirement from Table 3.1 / the revised statements in Table 3.4, mapped to the screen that shows it, the API that implements it, and the automatic check.
Run the check with `npm run demo:check` in `backend` (132 steps, all must pass), then `npm run seed:demo` to reset the demo data.

Screens are under `lib/presentation/<module>/screens/`. APIs are under `/api/agri` unless they start with `/auth`.

## Registration and Login

| FR | Requirement (revised) | Screen | API | Checked |
|---|---|---|---|---|
| FR-01 | Register as Farmer, Machinery Owner, Warehouse Owner, Market Person or Fertilizer Supplier with name, **email**, password and role; reject an email already registered. *(The report says mobile number. Changed to email because the email is what we verify; the mobile number is asked at the first order or booking and kept on the profile.)* | `auth/signup_screen` (name, email, password), `role_selection_screen`, `shared/widgets/contact_prompt` (mobile number and address, asked once) | `POST /api/auth/signup`, `PUT /profile` | ✔ email-only sign-up, duplicate email refused, weak password refused |
| FR-02 | Log in with **email** and password; error for invalid credentials | `auth/login_screen` ("Email"); Change password → *Forgot password?* | `POST /api/auth/login` | ✔ email login, wrong password refused |
| FR-03 | Update profile | `auth/profile_screen`, `account_screen` | `PUT /profile` | ✔ wrong mobile number refused; phone and address saved at the first order |

Password rule (UC-01, NFR): at least 8 characters with uppercase, lowercase, number and special character, checked in the app (`business/shared/validators.dart`) and on the server.

## Machinery Management (Machinery Owner)

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-04 | Add machinery with availability and price | `machinery/machine_form_screen` | `POST /machinery-owner/machines` | ✔ |
| FR-05 | Update status and location | `machinery/my_machines_screen`, `machine_form_screen` | `PATCH /machinery-owner/machines/:id/status`, `PUT …/machines/:id` | ✔ |
| FR-06 | View booking schedule | `machinery/owner_schedule_screen` | `GET /machinery-owner/schedule` | ✔ |
| FR-07 | Accept or reject a booking request; requester is notified | `machinery/owner_bookings_screen`, `booking_detail_screen` | `PATCH /machinery-bookings/:id/respond` | ✔ |
| FR-08 | View payments received (amount, date, payer, status) | `machinery/earnings_screen` | `GET /machinery-owner/earnings` | ✔ |
| FR-09 | Add a technician | `machinery/technicians_screen` | `POST /machinery-owner/technicians` | ✔ |
| FR-10 | Record maintenance, assign a technician, mark completed | `machinery/maintenance_screen` (technician picker, Done button) | `POST /machinery-owner/maintenance` (`technicianId`), `PATCH …/:id/done` | ✔ |
| FR-11 | Track machinery delivery | `machinery/booking_detail_screen` (start, live location, complete) | `PATCH /machinery-bookings/:id/progress`, `…/location` | ✔ |

## Machinery Booking and Tracking

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-12 | Farmer views all machinery | `machinery/machinery_browse_screen` | `GET /machinery` | ✔ |
| FR-13 | Book a free future slot; a slot already booked is refused | `machinery/book_machine_screen` | `POST /machinery/:id/book` (clash check on accepted bookings) | ✔ incl. double booking refused |
| FR-14 | Track booked machinery | `machinery/my_machine_bookings_screen`, `booking_detail_screen` | `GET /machinery-bookings/:id` | ✔ |
| FR-15 | Pay the booking amount and get confirmation | `booking_detail_screen` (Pay) | `POST /machinery-bookings/:id/pay` | ✔ |
| FR-16 | View booking history | `my_machine_bookings_screen` | `GET /machinery-bookings/mine` | ✔ |
| FR-17 | Rate machinery and service | `booking_detail_screen` (Rate) | `POST /machinery-bookings/:id/rate` | ✔ |
| FR-18 – FR-20 | Warehouse Owner views, books, tracks machinery | `warehouse/warehouse_owner_home_screen` → Rent machinery | same as FR-12 – FR-14 | ✔ FR-19 |
| FR-21 – FR-23 | Market Person views, books, tracks machinery | `farm/dashboard_screen` → Rent tractor | same as FR-12 – FR-14 | ✔ FR-22 |

## Warehouse Management (Warehouse Owner)

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-24 | Add warehouse with space, location, facilities | `warehouse/warehouse_form_screen` | `POST /warehouse-owner/warehouses` | ✔ |
| FR-25 | Edit space, location, facilities; remove listing | `warehouse/my_warehouses_screen`, `warehouse_form_screen` | `PUT` / `DELETE /warehouse-owner/warehouses/:id` | ✔ |
| FR-26 | Add labour | `warehouse/labour_screen` | `POST /warehouse-owner/labour` | ✔ |
| FR-27 | Record products in (owner, quantity), update, record out | `warehouse/owner_storage_screen`, `storage_booking_detail_screen` | `PATCH /storage-bookings/:id/respond`, `…/stored`, `POST …/readings`, `PATCH …/release` | ✔ |
| FR-28 | Record storage payments; view amount, date, payer, status | `warehouse/warehouse_payments_screen` | `POST /storage-bookings/:id/pay`, `PATCH …/payments/:pid`, `GET /warehouse-owner/payments` | ✔ |
| FR-29 | Record loading / unloading tasks with date, product, quantity, labour | `storage_booking_detail_screen` (tasks) | `POST /storage-bookings/:id/tasks`, `PATCH …/tasks/:taskId` | ✔ |

## Warehouse Storage

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-30 | Farmer views all warehouses | `warehouse/warehouse_browse_screen` | `GET /warehouses` | ✔ |
| FR-31 | Request warehouse space | `warehouse/request_storage_screen` | `POST /warehouses/:id/request` | ✔ |
| FR-32 | Monitor stored products and stock | `warehouse/my_storage_screen`, `storage_booking_detail_screen` | `GET /storage-bookings/mine`, `/:id` | ✔ |
| FR-33 – FR-34 | Machinery Owner requests space, monitors stock | `machinery/owner_home_screen` → Store / My stored stock | same as FR-31 – FR-32 | ✔ FR-33 |
| FR-35 – FR-36 | Market Person requests space, monitors stock | `farm/dashboard_screen` → Store crop | same | ✔ FR-35 |
| FR-37 – FR-38 | Fertilizer Supplier requests storage, monitors stock | `agri_inputs/supplier_dashboard_screen` → Rent storage / My stored stock | same | ✔ FR-37 |

## Agricultural Inputs (Fertilizer Supplier)

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-39 | Add seeds, fertilizers, pesticides with stock and price | `agri_inputs/add_product_screen` (with "Suitable for crops") | `POST /supplier/products` | ✔ |
| FR-40 | Update stock and price | `agri_inputs/supplier_products_screen` | `PATCH /supplier/products/:id` | ✔ |
| FR-41 | Accept or reject an order; update status (Dispatched, Delivered) | `agri_inputs/supplier_orders_screen` (Accept order / Reject), `product_selling/widgets/order_actions` | `PATCH /orders/:id/status` (`confirmed`, `rejected`, `picked_up`, `out_for_delivery`, `delivered`) | ✔ accept, reject, dispatch |
| FR-42 | Add an expert service; accept or reject a farmer's request | `agri_inputs/expert_services_screen` → `SupplierServicesScreen`, `SupplierServiceRequestsScreen` (Home → Expert services) | `POST /supplier/services`, `GET /supplier/service-requests`, `PATCH /expert-requests/:id/respond` | ✔ add, accept, reject |
| FR-43 | View inputs filtered by the selected crop | `product_selling/marketplace_screen` → Farm inputs → "For my crop" chips | `GET /listings?kind=input&crop=Wheat` | ✔ |
| FR-44 | Buy seeds, fertilizers, pesticides | `product_selling/cart_screen`, `checkout_screen` | `POST /cart`, `POST /orders` | ✔ |
| FR-45 | Request experts | `agri_inputs/expert_services_screen` → `ExpertServicesScreen` (Home → Request expert); `ask_expert_screen` for questions | `GET /expert-services?crop=`, `POST /expert-services/:id/request`, `POST /queries` | ✔ |

## Selling Agricultural Products

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-46 | (a) List a product with quantity and price; (b) accept, reject or counter an offer | `product_selling/sell_produce_screen`; `offers_screen`, `offer_sheet` | `POST /listings`; `PATCH /offers/:id/respond` (`accept`/`reject`/`counter`) | ✔ |
| FR-47 | View, edit and cancel requests and see their status | `offers_screen`, `my_machine_bookings_screen`, `my_storage_screen`, `MyExpertRequestsScreen` (Edit / Cancel) | `GET /offers`, `PATCH /offers/:id/cancel`, `PATCH /expert-requests/:id`, `…/cancel`, booking and storage cancel | ✔ |
| FR-48 | Market Person adds products | `marketplace_screen` → Sell | `POST /listings` (Market Person allowed) | ✔ |
| FR-49 | Market Person views available products | `marketplace_screen`, `product_detail_screen` | `GET /listings` | ✔ |
| FR-50 | Make an offer | `offer_sheet` | `POST /listings/:id/offers` | ✔ |
| FR-51 | Buy products | `checkout_screen`; accepted offer → order | `POST /orders` | ✔ |
| FR-52 | View orders and update their status | `order_tracking_screen` ("I received the order") | `GET /orders`, `PATCH /orders/:id/status` (`delivered` by buyer) | ✔ |
| FR-53 | Track pickup and delivery | `order_tracking_screen` (status timeline, map) | `GET /orders/:id` | ✔ |

## Notifications

| FR | Requirement | Screen | API | Checked |
|---|---|---|---|---|
| FR-54 | In-app notification when an order, request or payment is created or changes status, and on tracking updates | `notifications/` (bell icon) + push | `GET /notifications`; `services/notification.service.js` called from every controller | ✔ |

## Extra features beyond the report (checked by `demo:check`)

| Feature | Module | API | Check |
|---|---|---|---|
| Cart holds stock 30 min; machinery / storage requests hold their slot / space 30 min, then expire | Marketplace, Machinery, Warehouse | `config/holds.js`, `services/holds.service.js` | HOLD steps |
| Warehouse space per storage type, counted for the dates asked | Warehouse | `GET /warehouses/:id?from=&days=` | SPACE steps |
| Fertilizer calculator (crop + acres → bags → cheapest suppliers → cart) | Fertilizer Supplier | `GET /fertilizer-plan?crop=&acres=` | CALC |
| Availability calendar | Machinery, Warehouse | `GET /machinery/:id` (`bookedSlots`), `GET /warehouses/:id/calendar` | CAL |
| Sell stored crop on the marketplace | Warehouse + Marketplace | `POST /storage-bookings/:id/sell` | SELL |
| Price alerts | Marketplace | `GET/POST /price-alerts`, `DELETE /price-alerts/:id`, `GET /market-price` | PRICE |
| Warehouse receipt PDF with QR check | Warehouse | `GET /storage-bookings/:id/receipt`, `GET /receipts/storage/:id/:code` | RCPT |
| Out-of-range temperature / humidity alert | Warehouse | `POST /storage-bookings/:id/readings` (`alert`, `safeRange`) | ALERT |
| Per-acre price, transport charge, diesel estimate, group booking | Machinery | `POST /machinery/:id/book` with `rateUnit: 'acre'`, `group` | ACRE |
| Batch number, expiry date, verified-only filter | Fertilizer Supplier | `POST /supplier/products`, `GET /listings?verified=1` | EXPIRY, VERIFY |
| Owner usage, last 30 days | Machinery, Warehouse | `GET /machinery-owner/usage`, `GET /warehouse-owner/usage` | USAGE |

## Non-Functional Requirements

| NFR | Test case | How it is met | Result (measured on the project laptop) |
|---|---|---|---|
| NFR-01 Booking, ordering and payment within 5 s for 95% of requests, 100 concurrent users, 3G | TC-N1-01 | Indexed queries, small JSON responses, atomic cart update | `npm run load:test`: 100 users × 6 actions = 600 requests in about 6 s, 0 server errors. 95th percentile 3.6 s locally and 3.9 s with a 3G estimate (1 Mbps, 300 ms round trip); 99.3% of requests within 5 s. Worst case: all 100 users book the **same** machine at the same second. |
| NFR-02 Changes visible within 2 s | TC-N2-01 | The server broadcasts `catalog:changed` over Socket.IO after any change to machines, warehouses, products, stock or bookings; browse and detail screens refresh themselves (`presentation/shared/widgets/live.dart`) | `npm run demo:check`: another user's app received the change in **14 ms** |
| NFR-02 10 users, same slot → exactly one booking | TC-N2-02 | A waiting request holds its slot; the check-and-save runs one at a time per machine (`backend/utils/lock.js`) | `npm run demo:check`: **1 booked, 9 refused** |
| NFR-03 Android 8.0+, iOS 15+ | TC-N3-01, TC-N3-02 | Android minimum SDK is Flutter's default (Android 7.0), iOS deployment target 13.0, so both include the required versions | Needs a real-device install to confirm |
| NFR-03 Installed size ≤ 50 MB | TC-N3-03 | 21 MB of unused logo images moved out of the app bundle to `design/brand/` | APK size before: 54–56 MB; after: see the build output |
| NFR-03 Urdu and English, switch within 2 taps | TC-N3-04 | Language button in the top bar of every home screen; Noto Nastaliq Urdu font | 1 tap |

The checks above are also in [DEMO_PART1.md](DEMO_PART1.md). Reset the demo data with `npm run seed:demo` after running either script.
