# ShelfCheck — Product Overview

> Product type: Android-first, self-hosted home-library inventory app  
> Primary users: Andru and Stephanie  
> Core question: **"Do we own this book, and where is it?"**  
> Last updated: 2026-05-31

---

## 1. Executive Summary

ShelfCheck is a private household book inventory app for tracking the physical books you own at home. It is **not** a lending, check-out, or public-library-management system. The goal is to make your home library feel searchable, discoverable, and connected to the places Stephanie already uses for book discovery, reading, listening, and tracking.

The app should be optimized around fast, satisfying answers:

1. **Do we own this book?**
2. **Where is it in the house?**
3. **Do we own this exact edition, another edition, a digital copy, or an audiobook?**
4. **Is it on Goodreads, Libby, a wishlist, or a reading-history import?**
5. **Should we buy it, borrow it, ignore it, remove it, or organize it?**

The flagship experience is **Share-to-check**: Stephanie can share a Goodreads, Libby, Amazon, Barnes & Noble, Google Books, StoryGraph, or browser page to ShelfCheck and immediately see whether the household already owns that book. The second flagship experience is **Bookstore Mode**: scan barcodes rapidly while shopping or organizing and get instant ownership/location feedback.

The app will be Android-first because both users have Android phones and because native Android gives the cleanest access to barcode scanning, Android Sharesheet, deep links, widgets, Quick Settings tiles, and offline-first local storage.

---

## 2. Product Definition

### 2.1 Product Vision

ShelfCheck is a **private, beautiful, low-friction home library companion**.

It does not try to replace Goodreads, Libby, audiobook apps, or ebook readers. Instead, it acts as a personal ownership layer across them. When Stephanie sees a book anywhere, ShelfCheck should help answer whether it is already in the house.

### 2.2 Product Promise

> "Wherever you discover a book, ShelfCheck tells you whether you already own it."

### 2.3 Primary Value

- Prevent duplicate purchases.
- Make the home collection searchable.
- Make physical shelves feel digitally discoverable.
- Let Stephanie keep using Libby and Goodreads while adding a household ownership layer.
- Reduce inventory friction with barcode scanning and shelf QR tags.
- Preserve history when books are removed, donated, gifted, or replaced.

### 2.4 Product Positioning

ShelfCheck is not:

- A library circulation system.
- A lending tracker.
- A social reading network.
- A Goodreads clone.
- A Libby clone.
- A DRM bypass tool.
- A scraper of private app data.

ShelfCheck is:

- A household-owned book inventory.
- A book discovery companion.
- A physical/digital bridge.
- A self-hosted personal data system.
- A fast Android lookup tool.

---

## 3. Product Principles

### 3.1 Zero Inventory Friction

The user should not feel like they are maintaining a database. Every action should answer a real-life question or remove future friction.

Good actions:

- "Scan this shelf."
- "Do we own this?"
- "Where is this book?"
- "Remove this duplicate."
- "Show me books I wanted to read that we already own."

Bad actions:

- Long manual data-entry forms.
- Required metadata cleanup before saving.
- Forcing edition details when only title-level ownership matters.
- Making the user classify everything perfectly.

### 3.2 Meet Her Where She Already Is

Stephanie already uses apps like Libby and Goodreads. ShelfCheck should not demand that she change her habits. Instead, it should receive shared links, imports, and title metadata from those apps.

### 3.3 Fast Ownership Feedback

The app should prioritize immediate ownership states:

- `Owned exact copy`
- `Owned different edition`
- `Owned digitally/audio only`
- `Maybe owned`
- `Previously owned`
- `Not owned`

### 3.4 Honest Integrations

Some services do not provide consumer OAuth or stable public APIs. The app should still present a polished "Connect" experience, but the implementation must be honest:

- Imports where imports are available.
- Shared links where sharing is available.
- Deep links and Custom Tabs where direct APIs are unavailable.
- No credential scraping.
- No accessibility abuse.
- No fake sync promises.

### 3.5 Private by Default

This is a household data app. It should be self-hostable, exportable, and understandable. Avoid unnecessary cloud dependencies.

---

## 4. Main User Stories

### 4.1 Owned Book Lookup

As Stephanie, when I see a book on Goodreads, Libby, Amazon, or in a bookstore, I want to know whether we already own it so I do not buy or borrow something unnecessarily.

### 4.2 Home Shelf Search

As Stephanie, I want to search our home collection by title, author, series, tag, location, or format so I can find books quickly.

### 4.3 Barcode Inventory

As Andru or Stephanie, I want to scan the ISBN barcode on a physical book so the app can add it automatically with cover, title, author, publisher, and edition metadata.

### 4.4 Shelf Location Tracking

As Stephanie, I want books to have simple home locations like "Bedroom shelf," "Office bookcase," or "Living room fantasy shelf" so I know where they are.

### 4.5 Bulk Shelf Scanning

As Andru, I want to scan a shelf QR code once and then scan many book barcodes so every book is automatically assigned to that shelf.

### 4.6 Remove Book

As Stephanie, I want to remove a book from the home library when it is donated, gifted, sold, lost, discarded, or removed as a duplicate.

### 4.7 Preserve Removed Book History

As Stephanie, I want removed books to be archived instead of erased so later the app can say "previously owned" and explain what happened.

### 4.8 Goodreads Companion

As Stephanie, I want ShelfCheck to understand my Goodreads shelves and ratings enough to show things like "Want to Read books we already own."

### 4.9 Libby Companion

As Stephanie, I want ShelfCheck to understand Libby shared links, tags, and timeline exports so it can connect borrowed/read/listened history with our physical collection.

### 4.10 Bookstore Mode

As Stephanie, when I am in a bookstore, thrift store, library sale, or used book shop, I want to scan books quickly and see whether we own them, have a different edition, or have them on a wishlist.

---

## 5. Non-Goals

The following are intentionally out of scope unless explicitly revisited later:

- Loaning books to friends.
- Check-in/check-out workflows.
- Borrower records.
- Due dates.
- Fines.
- Public catalog publishing.
- Replacing Goodreads.
- Replacing Libby.
- Logging into Libby with username/password from ShelfCheck.
- Scraping Goodreads or Libby private state.
- DRM bypassing or ebook extraction.
- Mandatory cloud hosting.
- A complex social network.
