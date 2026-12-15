# Changelog

## 0.2.1 — 2026-12-15

Tag `commerce@0.2.1`. In the app format of platform TASK-111.2; installs on today's platform too.

- Which forms a role may open is the role's own `forms` list (26 grants on the 6 roles), no longer the boards'
  `form_permissions`. Once installs are exact (TASK-111.2), a version with the grants only on boards would drop them.
- `meta_fact` and `meta_action` rows carry `enabled` (all true, as before). The `online-store` sales channel row
  leaves out `updated_at`. The order process's nodes are ordered by id. No change in behaviour.

## 0.2.0 — 2026-12-14

Tag `commerce@0.2.0`. Needs platform 9c81c906 or later (TASK-111.6 / 111.7).

- `schema/` is meta rows plus logic files. Tables, columns, relations, constraints and enums are in
  `schema/meta_*/`. Functions, views, policies, the app's triggers, the indexes meta rows can't express, and the
  app's grants are in `schema/function|view|policy|trigger|index/` and `schema/grants.sql`, as Postgres renders them
  back. The hand-written `NN-*.sql` files are gone, and so is the old file-level prose: prose about functions,
  views and tables is now their `COMMENT ON` or meta `description`.
- `order.display_id` is a meta identity column (`always`). In each table, `id` and `created_at` now come first.
- Reference rows are managed rows of the app's own tables: the 41 currencies, the `manual` fulfillment_provider and
  the `storefront` sales_channel, in `managed/commerce.<table>/`. Each id is `md5('commerce.<table>:<key>')::uuid`.
  The `manual` provider used to get a random id per org: an org installed before 0.2.0 has to re-id that row
  (together with its stock_location references) or reinstall. The demo copy of the storefront sales_channel is
  removed.
- cube_reader's column grants are in `schema/grants.sql`, and they cover the same columns as before.
- The one-time payment-ledger backfill from `57-payment-ledger.sql` is dropped: no org needs it.
- The per-domain design notes moved to the repo's `docs/commerce/`.

## 0.1.2 — 2026-12-13

Tag `commerce@0.1.2`.

- Items are named bare inside the app (platform TASK-104): meta-actions lose the `commerce.` prefix, and in-app
  scripts call them by the bare name (`cart_complete`). Schema SQL calling `public.meta_action_call` keeps
  `commerce.cart_complete`, and the storefront starts its session in the realm `commerce.storefront`.
- The app's folder is the canonical tree (platform TASK-111.1). `managed/` and `template/` hold one row per file,
  as `public.app_export` gives it, with multi-line text beside the row. The rows are the same as in 0.1.1.
- Document lines are listed in export's order: meta_table's direct lines first, and cart lines by depth, then
  table.

An org upgrading from 0.1.1 keeps its process copies. Those still call the prefixed action names, which resolve.

## 0.1.1 — 2026-12-09

- No content change. The storefront's address follows the installed version (platform TASK-96.5).

## 0.1.0 — 2026-12-09

- First version in this repo, moved from the platform repo (platform TASK-96.6). It covers:
  - catalog, carts, checkout, orders, payments (Stripe), fulfillment and refunds
  - channels (Amazon SP-API)
  - addresses (Google Maps)
- The Cube models ship as managed items.
- The storefront is the app's customer-facing UI (`ui.path` `storefront`).
- The order, refund and fulfillment processes carry dry-run scenarios. Demo rows are in `demo/`.
