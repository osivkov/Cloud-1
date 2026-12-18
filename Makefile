INVENTORY ?= ansible/inventory/local/hosts.ini
PLAYBOOK := ansible/site.yaml
ANSIBLE := ansible-playbook -i $(INVENTORY) $(PLAYBOOK)
FLAGS ?= -K --ask-vault-pass


deploy:
	$(ANSIBLE) $(FLAGS)

syntax:
	$(ANSIBLE) --syntax-check

tasks:
	$(ANSIBLE) --list-tasks

hosts:
	$(ANSIBLE) --list-hosts

tags:
	$(ANSIBLE) --list-tags


.PHONY: deploy syntax tasks hosts tags check status
