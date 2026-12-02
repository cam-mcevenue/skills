# Set up listings

Creates the listings content type in `work/prose/_ai-docs/listings/`, with the shared content-type layout plus what listings need. Runs once per repo, before the first listing.

1. **The content type.** Add `listings` as `DIRECTORY-LAYOUT.md` in [[mode-prose]] says under Adding a content type. A Voice must exist first; if `work/prose/_ai-docs/voices/` is empty, create one with [[prose-voice]]. In the `## Voice` settings, propose Voice Weight `low` and Attribution Mode `none`: listings speak about the home, and Conventions lead.
2. **`STRUCTURE.md`.** Ask, and record under `## Deliverables`:
   - the Feature Sheet's target length in characters including spaces (a soft limit), and how many headline options to offer;
   - the MLS Remarks limit, in characters including spaces, from the board (a hard limit).

   Under `## Order`: each listing's Order is decided for that listing, from its Main Draw. Both pieces are continuous prose with no headings.
3. **`CONVENTIONS.md`.** Ask what always stays out of the copy, how neighbourhood and transit are named, and how weaker features are framed. Add `## MLS shorthand`, starting with `w/` for "with" and `&` for "and", plus any abbreviations the board's readers expect.
4. **`HARD-RULES.md`.** Ask for the board's and regulator's advertising rules: restricted claims, required disclaimers, discriminatory language. Record each with its source, or `None recorded yet.`
5. **`INTAKE.md`.** Write the template below, then go through it with the operator: rename the property types to the ones they list, add the sections their market needs (a local school system, a kind of transit, a building feature buyers ask about), and cut what never applies. Add it to the router: `- [INTAKE.md](./INTAKE.md): the questions Intake asks, by property type. Read at Intake and Research.`
6. **`styles/`.** Ask for real published listings and whose they are. Save each, stripped, in its voice's `examples/listings/` (a writer with no voice yet gets one with [[prose-voice]]). With examples, extract one Style per kind of listing they show; without, write `styles/provisional.md` from the operator's description, marked provisional. Drafting needs at least one Style.

**Done when** every file in the router exists, `STRUCTURE.md` has both limits, `styles/` has a Style, and the operator approves the setup.

## `INTAKE.md` template

```md
# Listings: Intake

The sections Intake asks, in order. Ask those that apply to the property type and transaction.

## Property types

- **Condo**: Apartment · Townhouse · Loft
- **House**: Detached · Semi-detached · Townhouse (row)
- **Other** (co-op, multiplex, vacant land): ask the Every property sections, and let the operator add the rest

## Every property

1. **Overview**: beds, baths, interior square footage, exposure, number of levels
2. **Rooms**: room by room, standout features and condition. Take dimensions from the floor plan; ask only if there isn't one.
3. **Kitchen and baths**: style, condition even if dated, renovations with their year
4. **Outdoor space**: balcony, terrace or yard; its size; what it looks onto
5. **Parking**: how many spaces, and what kind (owned, rented, tandem, EV charging)
6. **Being there**: views, light, quiet, how the home feels
7. **Weak spots**

## Condo

- **Building**: amenities, management and reputation, what the fees include
- **Locker**: whether one comes with the unit, and where it is
- Apartment: floor, and unit position (corner, end of hall)
- Townhouse: private entrance, rooftop terrace
- Loft: ceiling height, original features

## House

- **Lot and exterior**: lot size, frontage, yard, garage and driveway
- **Basement**: finished or not, ceiling height, separate entrance, income potential
- **Systems**: age and updates of roof, windows, heating and cooling, electrical
- Townhouse (row): end or interior unit; any shared fees

## Neighbourhood

The operator may answer these or leave them for Research, which covers only the location and a condo's building. Their own knowledge is what a search can't find ("everyone goes to the bakery on the corner").

1. **Transit**: rail and stations, buses, highways, commute time downtown
2. **Daily needs**: groceries, pharmacy, everyday errands
3. **Food and drink**: cafés, restaurants, bars
4. **Shopping**: main streets, malls, notable shops
5. **Parks and outdoors**: parks, trails, waterfront
6. **Schools**: the school systems nearby, and private schools
7. **Community**: rec centres, libraries, events
8. **Character**: the feel of the streets, what draws people to the area

## Sale

- **Likely buyer**: who this home suits
- **Recent investment**: new roof, renovations, anything that adds value

## Lease

- **Inclusions**: furnished, appliances, parking, locker, pets
- **Likely tenant**: who this home suits
```
