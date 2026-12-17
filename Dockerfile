FROM docker.io/frappe/erpnext:version-16

USER frappe
WORKDIR /home/frappe/frappe-bench
ENV PATH="/home/frappe/.nvm/versions/node/v24.22.2/bin:${PATH}"

RUN bench get-app --branch version-16 https://github.com/frappe/hrms.git \
    && rm -rf /home/frappe/frappe-bench/apps/hrms/node_modules \
              /home/frappe/frappe-bench/apps/hrms/frontend/node_modules \
              /home/frappe/frappe-bench/apps/hrms/roster/node_modules \
              /home/frappe/frappe-bench/apps/hrms/islands/node_modules \
              /home/frappe/.cache/pip \
              /home/frappe/.cache/yarn
