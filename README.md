# GOOGLE ADS RBAC Restructuring

## Goal
Restructure a flat CSV-loaded table (`google_ads`) to support **multiple role assignments** using Role-Based Access Control (RBAC).

---

## Tables

### google_ads
Raw ads data imported from CSV.  
Enhanced with `scope_id` to link each ad row to an access scope.

### pages
Represents campaign-level resources derived from `campaign_name`.

| id | page_name |
|----|-----------|

### scopes
Defines access boundaries.

| id | type | reference_id |
|----|------|---------------|
|    | page | pages.id      |

### roles
Predefined roles: admin, moderator, member, organizer.

### user_role_assignments
Maps users → roles → scopes.

---

## Key Design

google_ads → scope_id → scopes → pages  
                             ↓  
                user_role_assignments → roles

This allows:
- One user to have **multiple roles**
- Roles assigned **per campaign/page**
- Ads visibility controlled by role & scope

---

## Important Queries

### Map ads to scopes
```sql
UPDATE google_ads ga
JOIN pages p ON fa.campaign_name = p.page_name
JOIN scopes s ON s.type = 'page' AND s.reference_id = p.id
SET fa.scope_id = s.id;

## Step 4 — Save the file

You now have proper **project documentation** for what you implemented.
