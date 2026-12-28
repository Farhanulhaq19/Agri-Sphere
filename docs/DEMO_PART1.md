# AgriSphere — FYP Part 1 Demo (4 modules)

The Part 1 demo covers four modules: **Machinery**, **Warehouse**, **Fertilizer Supplier (Agricultural Inputs)**, and the **Marketplace** (Farmer ↔ Market Person).
Each step lists the requirement it shows (FR numbers from Chapter 3 of the report).

## Before the demo (5 minutes)

```powershell
cd backend
npm start
```

In a second terminal:

```powershell
cd backend
npm run demo:check
```

`demo:check` runs 132 steps covering FR-01 to FR-54, the 30-minute holds, warehouse space per type, the extra features below, the contact details asked at the first order and the NFR-02 tests, including refusals (wrong password, email already registered, wrong mobile number, double booking, expired pesticide). It must end with **`132 passed, 0 failed`**. The full mapping is in [REQUIREMENTS_TRACEABILITY.md](REQUIREMENTS_TRACEABILITY.md).

Optional, for the NFR-01 proof (100 users booking, paying and ordering at the same time):

```powershell
cd backend
npm run load:test
```

It must end with **`NFR-01 PASS`**. Logins are rate-limited, so run `demo:check` before the load test, or wait 15 minutes after it.

Then reset the demo data so the screens look clean:

```powershell
cd backend
npm run seed:demo
```

All demo accounts use the password **`Demo@12345`**. Log in with the email, e.g. `farmer.demo@agrisphere.test`. *(FR-01, FR-02)*

- **Sign-up asks only for name, email and password.** The email is what we verify (a code is sent to it), so there is no phone field.
- **The mobile number and address are asked once**, the first time the user books a machine, asks for storage, orders, or lists something for sale. They are saved on the profile, so the form does not come back. A new sign-up shows this form; the demo accounts already have both saved.
- **Every demo owner and seller has the contact number 0319 5082175**, so the Call and WhatsApp buttons in the demo reach that phone. The Help button's WhatsApp uses the same number.
- **Forgot your password while logged in?** Account → Change password → *Forgot password?* sends a code to the email.

| Role | Email |
|---|---|
| Farmer | `farmer.demo@agrisphere.test` |
| Market Person | `buyer.demo@agrisphere.test` |
| Fertilizer Supplier | `supplier.demo@agrisphere.test` |
| Machinery Owner | `machinery.demo@agrisphere.test` |
| Warehouse Owner | `warehouse.demo@agrisphere.test` |

Tip: log in on two phones or emulators (owner and farmer side by side). Each request then shows up live on the other screen, which shows the notifications (FR-54).

---

## 1. Machinery module (about 4 minutes)

**Machinery Owner** (`machinery.demo`)

1. Home: dashboard with machines, bookings and earnings.
2. My machines → **Add machine**: name, category, rent per day/hour, location, photo. *(FR-04)*
3. Open a machine → change status (available / maintenance) and location. *(FR-05)*
4. **Technicians** → add a driver/operator. *(FR-09)*
5. **Maintenance** → log an oil change with date and cost, **assign a technician**, then tap Done. *(FR-10)*

**Farmer** (`farmer.demo`)

6. Rent machinery → list of all machines, *Near me* filter. *(FR-12)*
7. Open a tractor → **Book**: date, days/hours, field location, with or without technician. *(FR-13)*

**Machinery Owner**

8. Bookings → the new request → **Accept**. *(FR-07)*
9. Schedule → calendar of booked slots. *(FR-06)*
10. Start the job, which shows tracking to the farmer, then mark it complete. *(FR-11)*

**Farmer**

11. My bookings → open the booking: status timeline and tracking. *(FR-14)*
12. **Pay** (cash / Easypaisa proof). *(FR-15)* → booking history *(FR-16)* → **Rate** 5 stars. *(FR-17)*

**Machinery Owner**

13. **Earnings** screen shows the payment. *(FR-08)*

Point out: Warehouse Owners and Market Persons can book machinery too. *(FR-18 to FR-23)*

---

## 2. Warehouse module (about 3 minutes)

**Warehouse Owner** (`warehouse.demo`)

1. My warehouses → **Add warehouse**: capacity, city, rate per ton per day, storage types (Cold Storage, Dry Store, Grain Silo, Open Yard), facilities. *(FR-24)* Edit it. *(FR-25)*
2. **Labour** → add a loader. *(FR-26)*

**Farmer**

3. Warehouses → browse all, compare price and free space. *(FR-30)*
4. Open one → **Request storage**: crop, tons, days, start date, loading needed. *(FR-31)*

**Warehouse Owner**

5. Storage requests → **Approve** → **Mark as stored** (weighed tons). *(FR-27, FR-29)*
6. Add a temperature/humidity reading to the stored crop. *(FR-27)*

**Farmer**

7. My storage → open the booking: stock, readings and days left. *(FR-32)*
8. **Pay** for storage. *(FR-28)*

**Warehouse Owner**

9. **Payments** screen *(FR-28)* → **Release** the stock when the farmer collects it. *(FR-29)*

Point out: Machinery Owners, Market Persons and Suppliers can also request space. *(FR-33 to FR-38)*

---

## 3. Fertilizer Supplier module (about 2 minutes)

**Fertilizer Supplier** (`supplier.demo`)

1. Dashboard: products, orders and sales.
2. Products → **Add product**: DAP / urea / seed / pesticide, brand, price, stock. *(FR-39)*
3. Edit price and stock. *(FR-40)*

**Farmer**

4. Marketplace → *Seeds, fertilizer & tools* → See all → **For my crop: Wheat**. Only wheat inputs remain. *(FR-43)*
5. Add to cart → checkout with Cash on Delivery. *(FR-44)*
6. Home → **Request expert** → choose *Soil testing* → Request. Then open *My requests* and **Edit** it. *(FR-45, FR-47)*

**Fertilizer Supplier**

7. Orders → the farmer's order → **Accept order** (or **Reject**) → Picked up → Out for delivery. *(FR-41)*
8. Home → **Expert services** → **Add service** (e.g. Soil testing, Rs 1500, Wheat/Rice). Open *Requests* (inbox icon) → **Accept** the farmer's request. *(FR-42)*
9. Home → **Expert advice** tile → open the farmer's question → answer it (the supplier acts as the expert). *(FR-42)*

---

## 4. Marketplace: Farmer ↔ Market Person (about 3 minutes)

**Farmer**

1. **Sell crop** → title, grade, price per kg, quantity, photo. The app shows the market average as a guide. *(FR-46)*

**Market Person** (`buyer.demo`)

2. Marketplace → browse, filter and search (voice search works too). *(FR-49)*
3. Open the farmer's listing → **Make offer** (price + quantity). *(FR-50)*

**Farmer**

4. Offers → **Counter** with a higher price, which shows negotiation. *(FR-46, FR-47)*

**Market Person**

5. **Accept** the counter offer → it becomes an order. *(FR-50, FR-51)*
6. Orders → order tracking: confirmed → picked up → on the way → **I received the order**. *(FR-52, FR-53)*
7. **Sell** button: a Market Person can also list products. *(FR-48)*

---

## Extra features worth showing (pick 2–3 if time allows)

| Feature | Where | What to say |
|---|---|---|
| **Fertilizer calculator** | Farmer → More → *Fertilizer calculator* (or Marketplace → Inputs → *How many bags do I need?*) | "5 acres of wheat needs 5 bags DAP and 10 bags Urea." The cheapest suppliers in stock are listed; *Add all to cart* holds the stock for 30 minutes. |
| **Availability calendar** | Any machine page, any warehouse page | Green / amber / red days. The warehouse shows free tons per day for each storage type, so the farmer picks a free date before asking. |
| **Per-acre price and group booking** | Book *Massey Ferguson 385* → *Acre* | Price per acre, transport charge and diesel estimate. *Add a neighbour*: each pays their own acres and the transport is split. |
| **Sell from storage** | Farmer → My storage → stored potato → *Sell from storage* | The stored crop goes on the marketplace and buyers collect it from the warehouse. |
| **Price alert** | Same booking → *Price alert for my crop* (or More → *Price alerts*) | "Tell me when potato is above Rs 70/kg." The farmer gets a notification when the market reaches it. |
| **Warehouse receipt with QR** | Stored booking → *Warehouse receipt (PDF)* | Scan the QR with any phone: the page says whether the receipt is genuine and whether the crop is still in store. It can be shown to a buyer or a bank. |
| **Reading alerts** | Warehouse owner adds a reading of 12 °C for potato | Farmer and owner are warned at once: "above the safe 2–5 °C". |
| **Batch and expiry** | Supplier → Add product | An expired pack cannot be listed or sold; the expiry date shows on the product. *Verified only* filter in the input marketplace. |
| **Usage chart** | Machinery owner home, warehouse owner home | "Massey Ferguson busy 10 of 30 days", warehouses on average 53% full. |

> The receipt QR opens a page on the backend computer, so the phone that scans it must reach that computer (same Wi-Fi), or the backend must be online.

## 5. Closing (30 seconds)

- Switch the app to **Urdu** (top bar) to show the full Urdu interface with the Nastaliq font. This answers the language NFR.
  Notifications and server messages also come in Urdu, and the speaker button reads Urdu in Urdu mode (on the phone, install the Google Urdu voice first: Settings → Text-to-speech → Google → Voice data → Urdu). In English mode it reads only English.
- Show a notification arriving after any action above. *(FR-54)*

## If something goes wrong

- A screen is empty: run `npm run seed:demo` again and pull down to refresh.
- Login fails: check that `http://localhost:5000/api/health` shows `"db":"connected"`.
- The phone can't reach the server: the phone and laptop must be on the same Wi-Fi, and the app's server address must be the laptop's IP.
- **Continue with Google** in the APK on the phone needs the APK to be rebuilt after the SHA-1 was added in Firebase (see [DEPLOY.md](DEPLOY.md) step 4). If it still shows a message that Google is not enabled for this build, log in with email and password for the demo instead.
