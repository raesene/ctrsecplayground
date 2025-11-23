FROM ghcr.io/iximiuz/labs/rootfs:ubuntu-docker

# Setup apt packages for general tools
RUN sudo apt update && sudo apt install -y wget curl git mount openssl unzip iproute2\
 iputils-ping iputils-arping traceroute dnsutils tcpdump libcap2-bin ruby whois\
 socat apt-transport-https ca-certificates curl software-properties-common\
  openssh-server openssh-client python3 python-is-python3 vim nano net-tools nmap

WORKDIR /tmp

  #Install kubectl 1.34
RUN curl -OL https://dl.k8s.io/v1.34.2/bin/linux/amd64/kubectl && \
chmod +x kubectl && sudo mv kubectl /usr/local/bin/kubectl

# Install amicontained
RUN curl -OL https://github.com/raesene/amicontained/releases/download/v0.0.3/amicontained_0.0.3_linux_amd64.tar.gz &&\
 tar -xzvf amicontained_0.0.3_linux_amd64.tar.gz && sudo mv amicontained /usr/local/bin && rm -f amicontained_0.0.3_linux_amd64.tar.gz 


# Install rbac-tool
RUN curl -OL https://github.com/alcideio/rbac-tool/releases/download/v1.20.0/rbac-tool_v1.20.0_linux_amd64.tar.gz && \
tar -xzvf rbac-tool_v1.20.0_linux_amd64.tar.gz && chmod +x ./rbac-tool && sudo mv rbac-tool /usr/local/bin && \
rm -f rbac-tool_v1.20.0_linux_amd64.tar.gz LICENSE README.md

#Get nerdctl
RUN curl -OL https://github.com/containerd/nerdctl/releases/download/v2.2.0/nerdctl-2.2.0-linux-amd64.tar.gz && \
tar -xzvf nerdctl-2.2.0-linux-amd64.tar.gz && chmod +x nerdctl && sudo mv nerdctl /usr/local/bin && \
rm -f nerdctl-1.7.6-linux-amd64.tar.gz && rm -f containerd-rootless-setuptool.sh && rm -f containerd-rootless.sh

#Get crictl
RUN curl -OL https://github.com/kubernetes-sigs/cri-tools/releases/download/v1.34.0/crictl-v1.34.0-linux-amd64.tar.gz && \
tar -xzvf crictl-v1.34.0-linux-amd64.tar.gz && chmod +x ./crictl && sudo mv crictl /usr/local/bin &&\
rm -f crictl-v1.34.0-linux-amd64.tar.gz


#Get JWT-CLI
RUN curl -OL https://github.com/mike-engel/jwt-cli/releases/download/6.2.0/jwt-linux.tar.gz && \
tar -xzvf jwt-linux.tar.gz && chmod +x ./jwt && sudo mv jwt /usr/local/bin && rm -f jwt-linux.tar.gz

#Setup Starship prompt
RUN curl -fsSL https://starship.rs/install.sh | sudo sh -s -- -y 

#Add starship to the bashrc
RUN echo 'eval "$(starship init bash)"' >> /home/laborant/.bashrc

#Copy the starship config
COPY /config_files/starship.toml /root/.config/starship.toml

#Get Kubectx and Kubens
RUN sudo git clone https://github.com/ahmetb/kubectx /opt/kubectx && \
sudo ln -s /opt/kubectx/kubectx /usr/local/bin/kubectx && \
sudo ln -s /opt/kubectx/kubens /usr/local/bin/kubens


#Get Kubeletctl
RUN curl -LO https://github.com/cyberark/kubeletctl/releases/download/v1.13/kubeletctl_linux_amd64 && \
chmod a+x ./kubeletctl_linux_amd64 && \
sudo mv ./kubeletctl_linux_amd64 /usr/local/bin/kubeletctl

#Install Kind
RUN curl -LO https://github.com/kubernetes-sigs/kind/releases/download/v0.30.0/kind-linux-amd64 &&\
chmod +x ./kind-linux-amd64 && sudo mv kind-linux-amd64 /usr/local/bin/kind

#Set the workdir back
WORKDIR /home/laborant