# The webhook URL that Jenkins X discovers takes its scheme from the first listener of the route
# "hook", which is "http": the boot job would register an address that is not served. This
# variable, read by "verify" in versionStream/src/Makefile.mk, selects the target below, which
# gives the HTTPS endpoint explicitly.
GITOPS_WEBHOOK_UPDATE ?= gitops-webhook-update-https

include versionStream/src/Makefile.mk

# Domain of the ingress, read from jx-requirements.yml (the second word of the line "domain: ...").
WEBHOOK_DOMAIN = $(word 2,$(shell grep -E '^ *domain:' jx-requirements.yml))

.PHONY: gitops-webhook-update-https
gitops-webhook-update-https:
	jx gitops webhook update --warn-on-fail --fast --endpoint https://hook-jx.$(or $(WEBHOOK_DOMAIN),$(error no ingress domain found in jx-requirements.yml))/hook
