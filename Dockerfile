FROM docker.io/frappe/erpnext:version-16

USER frappe
WORKDIR /home/frappe/frappe-bench
ENV PATH="/home/frappe/.nvm/versions/node/v24.22.2/bin:${PATH}"

RUN bench get-app --branch v16.53.2 https://github.com/frappe/hrms.git \
    && rm -rf /home/frappe/frappe-bench/apps/hrms/node_modules \
              /home/frappe/frappe-bench/apps/hrms/frontend/node_modules \
              /home/frappe/frappe-bench/apps/hrms/roster/node_modules \
              /home/frappe/.cache/pip \
              /home/frappe/.cache/yarn

# Register hrms assets in the image-level assets dir (sites/assets is a symlink to it at runtime)
COPY --chown=frappe:frappe register_hrms_assets.py /tmp/register_hrms_assets.py
RUN python3 /tmp/register_hrms_assets.py && rm -f /tmp/register_hrms_assets.py
