# Portfolio

Ahad's personal portfolio website: projects, experience, a blog, and a way to get in touch. This repo owns the site itself; the server it runs on is managed in a separate repo.

## Language

### Delivery

**Site image**:
The packaged, ready to run copy of the site that this repo produces. It is the only thing handed to the server.
_Avoid_: build, artifact, bundle

**Server repo**:
The separate repo that owns the machine the site runs on and everything that runs the Site image.
_Avoid_: homelab repo, infra

### Environments

**Environment**:
One place the site runs. There are exactly three: Development, Staging and Production.
_Avoid_: stage, tier

**Development**:
The Environment on Ahad's own machine.
_Avoid_: local, dev server

**Staging**:
The hosted Environment where a change is checked before it reaches Production. Only Ahad can open it.
_Avoid_: preview, test site

**Production**:
The public site that visitors see.
_Avoid_: live, prod server

**Promotion**:
Moving a Site image that was already checked on Staging to Production, unchanged and without building it again.
_Avoid_: release, redeploy, merging to production
