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

`demo:check` runs 80 steps covering FR-01 to FR-54 and the NFR-02 tests with the demo accounts, including refusals (wrong password, mobile number already used, double booking). It must end with **`80 passed, 0 failed`**. The full mapping is in [REQUIREMENTS_TRACEABILITY.md](REQUIREMENTS_TRACEABILITY.md).

Optional, for the NFR-01 proof (100 users booking, paying and ordering at the same time):

```powershell
cd backend
npm run load:test
```

It must end with **`NFR-01 PASS`**.

Then reset the demo data so the screens look clean:

```powershell
cd backend
npm run seed:demo
```

All demo accounts use the password **`Demo@12345`**. You can log in with the email or the mobile number, e.g. farmer `03001112233`. *(FR-01, FR-02)*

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

## 5. Closing (30 seconds)

- Switch the app to **Urdu** (top bar) to show the full Urdu interface with the Nastaliq font. This answers the language NFR.
- Show a notification arriving after any action above. *(FR-54)*

## If something goes wrong

- A screen is empty: run `npm run seed:demo` again and pull down to refresh.
- Login fails: check that `http://localhost:5000/api/health` shows `"db":"connected"`.
- The phone can't reach the server: the phone and laptop must be on the same Wi-Fi, and the app's server address must be the laptop's IP.
