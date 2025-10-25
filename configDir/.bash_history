aws --version
aws cli
aws --version
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.34.1/2025-09-19/bin/linux/amd64/kubectl
curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.34.1/2025-09-19/bin/linux/amd64/kubectl.sha256
chmod +x ./kubectl
mkdir -p $HOME/bin && cp ./kubectl $HOME/bin/kubectl && export PATH=$HOME/bin:$PATH
kubectl version
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"
tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz
ls
tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz
ls
sudo install -m 0755 /tmp/eksctl /usr/local/bin && rm /tmp/eksctl
ls
eksctl create cluster --name saidemy --region ap-south-1 --node-type c7i-flex.large
date
eks --version
eksctl --version
eksctl version
kubectl get pods
vi pod1.yml
ls
vi pod1.yml
kubectl apply -f pod1.yml 
kubectl get all
kubectl get pods
kubectl get pod
kubectl get po
kubectl decribe pods pod1.yml 
kubectl decribe pod pod1.yml 
kubectl describe pod pod1.yml 
kubectl describe pod testpod
kubectl get pods
vi pod1.yml 
kubectl get all
kubectl describe pod/testpod
kubectl log pod/testpod
kubectl logs pod/testpod
kubectl logs -f pod/testpod
kubectl delete pod/testpod
kubectl apply -f pod1.yml 
kubectl delete -f pod1.yml 
kubectl get all
ls
vi pod2.yml
kubectl apply -f pod2.yml 
vi pod2.yml
kubectl apply -f pod2.yml 
kubectl get all
kubectl get pods
kubectl describe pod/testpod2
kubectl get pods
kubectl exec testpod2 -it -- /bin/bash
kubectl exec testpod2 -- cat /etc/os-release 
kubectl exec testpod2 -it -- /bin/bash
kubectl exec testpod2 -c c00 -it -- /bin/bash
kubectl delete -f pod2.yml 
ls
vi pod3.yml
vi pod2.yml 
kubectl apply -f pod3.yml 
kubectl get all
kubectl get pods
kubectl describe pod/testpod3
kubectl get pods testpod3
kubectl get pods -o wide
kubectl get pods
kubectl logs -f pod/testpod3
kubectl logs -f pod/testpod3 -c c00
kubectl logs -f pod/testpod3 -c c01
kubectl exec testpod3 -c c00 -- /etc/os-release 
kubectl exec testpod3 -c c00 -- cat /etc/os-release 
kubectl delete pod testpod3
vi pod4.yml
kubectl apply -f pod4.yml 
kubectl get all
kubectl exec pod/testpod4 -- env
kubectl exec testpod4 -- env
kubectl exec testpod4 -it -- /bin/bash
kubeclt delete -f pod4.yml 
exit
kubeclt delete -f pod4.yml 
kubeclt delete pod pod4.yml 
kubeclt get all
ls
kubectl version
kubectl delete -f pod4.yml 
vi pod5.yml
kubectl apply -f pod5.yml 
kubectl get pods
kubectl get pods -o wide
kubectl get pods --show-labels
kubectl label pods labelspod1  course=devops
kubectl get pods --show-labels
kubectl label pod labelspod1  course-
history
kubectl get pods class=kubernetes
kubectl get pods -l class=kubernetes
kubectl get pods -l 
kubectl get pods -l class=ansible
kubectl delete pod class-
kubectl delete pod -l class-
kubectl delete pod -l day-
kubectl get pods --show-labels
kubectl delete pod -l day=fri
kubectl delete -f pod5.yml 
ls
kubectl delete -f pod5.yml 
exit
kubectl delete -f pod5.yml 
kubectl apply -f pod5.yml
vi pod6
ls
vi pod6.yml
kubectl apply -f pod6.yml 
kubectl get pods
kubectl get pods -o wide
kubectl get all --show-labels
kubectl get pods -l day=fri
kubectl get pods -l day!=sat
vi pod6.yml 
kubectl get pods -l day!=sat
kubectl get pods -l day!=fri
kubectl get pods -l 'day in (fri,sat)'
kubectl get pods -l 'day in (fri,sun)'
kubectl get pods -l 'day notin (fri,sun)'
kubectl get pods -l 'class in (kubernetes,ansible)'
kubectl delete pods -l 'day in (fri,sat)'
vi nodelabel.yml
kubectl apply -f nodelabel.yml 
kubectl get all
kubectl get pods
kubectl get nodes
kubectl label nodes ip-192-168-18-216.ap-south-1.compute.internalmynode=saidemy
kubectl get pods
vi nodelabel.yml
kubectl get pods
kubectl delete -f nodelabel.yml 
kubectl get pods
kubectl apply -f nodelabel.yml 
kubectl get pods
kubectl get nodes
kubectl label nodes ip-192-168-50-227.ap-south-1.compute.internalmynode=saidemy
kubectl get nodes
kubectl get pods
kubectl label nodes ip-192-168-50-227.ap-south-1.compute.internalmynode=saidemy
vi nodelabel.yml 
kubectl label nodes ip-192-168-50-227.ap-south-1.compute.internalmynode=saidemy
kubectl label nodes ip-192-168-50-227.ap-south-1.compute.internal mynode=saidemy
kubectl get pods
kubectl delete -f nodelabel.yml 
kubectl label node ip-192-168-50-227.ap-south-1.compute.internal mynode-
history
vi rc.yml
kubectl apply -f rc.yml 
vi rc.yml 
kubectl apply -f rc.yml 
vi rc.yml 
kubectl apply -f rc.yml 
exit
vi rc.yml 
exit
kubectl apply -f rc.yml 
vi rc.yml 
vi pod6.yml 
vi rc.yml 
kubectl apply -f rc.yml 
vi rc.yml 
kubectl apply -f rc.yml 
kubectl delete -f rc.yml 
vi rc.yml 
kubectl delete -f rc.yml 
kubectl apply -f rc.yml 
vi rc.yml 
kubectl apply -f rc.yml 
vi rc.yml 
kubectl apply -f rc.yml 
vi rc.yml 
kubectl apply -f rc.yml 
cat rc.yml 
kubectl get all
kubectl get pods
kubectl get rc
kubectl get replicationcontroller
kubectl get rc my-replication-controller
kubectl describe rc my-replication-controller
kubectl delete pod my-replication-controller-qpjhw
kubectl get all
kubectl delete pod/my-replication-controller-l9sjl
kubectl get all
kubectl scale --replicas=1 replicationcontroller/my-replication-controller
kubectl get all
kubectl scale --replicas=1 rc/my-replication-controller
kubectl get all
kubectl scale --replicas=3 replicationcontroller/my-replication-controller
kubectl get all
kubectl delete -f rc.yml 
kubectl get all
vi rs.yml
kubectl apply -f rs.yml 
kubectl get rs
kubectl get rs pods
kubectl get rs/pods
kubectl get rs/pod
kubectl get all
kubectl delete pod/myreplicaset-7l4vq
kubectl get all
kubectl scale --replicas=1 replicaset.apps/myreplicaset
kubectl get all
kubectl scale --replicas=4 replicaset.apps/myreplicaset
kubectl get all
kubectl get pods -o wide
kubectl scale --replicas=2 replicaset.apps/myreplicaset
kubectl get pods -o wide
kubectl get rc
kubectl delete -f rc.yml 
kubectl delete -f rs.yml 
eksctl delete cluster --name saidemy --region ap-south-1 --node-type c7i-flex.large
eksctl delete cluster --name saidemy --region ap-south-1 
eksctl create cluster --name saidemy --region ap-south-1 --node-type c7i.flex-large
eksctl create cluster --name saidemy --region ap-south-1 --node-type c7i-flex.large
eksctl delete cluster --name saidemy --region ap-south-1 
eksctl create cluster --name saidemy --region ap-south-1 --node-type c7i-flex.large
kubectl get nod
kubectl get node
vi deployments.yml
kubectl apply -f deployments.yml 
kubectl get pods
kubectl describe pod mydeployments-59b64b4d9d-nk6mk
kubectl get all
kubectl logs -f pod/mydeployments-59b64b4d9d-nk6mk
kubectl get all
vi deployments.yml
kubectl get all
kubectl apply -f deployments.yml 
kubectl get all
kubectl get all -o wide
kubectl logs -f pod/mydeployments-6b7994887f-2hcdg
kubectl rollout undo deployment.apps/mydeployments 
kubectl get all
kubectl logs -f pod/mydeployments-59b64b4d9d-p7g5g
kubectl rollout undo deploy/mydeployments
kubectl get all
kubectl get all -o wide
kubectl logs -f pod/mydeployments-6b7994887f-bp4jw
kubectl rollout undo deploy/mydeployments
kubectl get pods 
kubectl get all
kubectl scale --replicas=3 deployment.apps/mydeployments
kubectl get all
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl logs -f pod/mydeployments-6b7994887f-b5v8c
kubectl scale --replicas=4 deployment.apps/mydeployments
kubectl get all
kubectl logs -f pod/mydeployments-6b7994887f-kgf9c
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl logs -f pod/mydeployments-59b64b4d9d-6cbvs
vi deployments.yml 
kubectl apply -f deployments.yml 
kubectl get all
kubectl logs -f pod/mydeployments-7f9b5b8658-fvmzz
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl logs -f pod/mydeployments-59b64b4d9d-7c9l2
kubectl rollout undo deployment.apps/mydeployments
kubectl get all
kubectl logs -f pod/mydeployments-59b64b4d9d-zjfdz
kubectl get all
kubectl logs -f pod/mydeployments-7f9b5b8658-jvd4b
kubectl delete deployment.apps/mydeployments
kubectl get all
vi deployments.yml 
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml 
kubectl get all
kubectl get all -o wide
vi deployhttpd.yml
kubectl apply -f deployhttpd.yml 
kubectl delete -f deployhttpd.yml 
kubectl apply -f deployhttpd.yml 
vi deployhttpd.yml 
kubectl apply -f deployhttpd.yml 
kubectl get all -o wide
kubectl delete pod/mydeployments-fd788cd96-vhth5
kubectl get all -o wide
kubectl delete pod/mydeployments-fd788cd96-b87dx
vi clusterIPService.yml
history
vi clusterIPService.yml 
kubectl apply -f clusterIPService.yml 
vi clusterIPService.yml 
kubectl apply -f clusterIPService.yml 
vi deployhttpd.yml 
vi clusterIPService.yml 
kubectl get all 
kubectl get all -o wide
kubectl delete -f clusterIPService.yml 
vi clusterIPService.yml 
kubectl applu -f clusterIPService.yml 
kubectl apply -f clusterIPService.yml 
kubectl get all -o wide
vi clusterIPService.yml 
kubectl delete pod/mydeployments-fd788cd96-ndql9
kubectl deploy pod/mydeployments-fd788cd96-nr6sq
kubectl delete pod/mydeployments-fd788cd96-nr6sq
kubectl get all -o wide
kubectl delete clusterIPService.yml 
exit
eksctl create cluster --name saidemy --region ap-south-1 --node-type t3.small
ls
ls -a
ls -la
kubectl get nodes
vi emptyDir.yml
kubectl apply -f emptyDir.yml 
kubectl get pods
kubectl get all
kubectl exec -it my-pod -c c1 -- /bin/bash 
kubectl exec -it my-pod -c c2 -- /bin/bash
kubectl delete -f emptyDir.yml 
vi hostPath.yml
kubectl apply -f hostPath.yml 
vi hostPath.yml 
kubectl apply -f hostPath.yml 
kubectl get all
kubectl describe pod mypod
kubectl exec -it mypod -- /bin/bash
kubectl get all
kubectl exec -it mypod -- /bin/bash
kubectl delete -f hostPath.yml 
vi myEFSpv.yml
kubectl apply -f myEFSpv.yml 
vi myEFSpv.yml
kubectl apply -f myEFSpv.yml 
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
kubectl get all
kubectl get pv
vi efsPVClaim.yml
eksctl create cluster --name saidemy --region ap-south-1 --node-type t3.small
eksctl create cluster --name saidemy1 --region ap-south-1 --node-type t3.small
kubectl get node
ls
vi EFSpvclaim.yml
kubectl get pv
kubectl apply -f myEFSpv.yml 
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
\exit
kubectl apply -f myEFSpv.yml 
kubectl get ns
kubectl get pv
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
mv myEFSpv.yml myefspv.yml
kubectl apply -f myEFSpv.yml 
kubectl apply -f myefspv.yml
vi myefspv.yml 
kubectl apply -f myefspv.yml
exit
kubectl apply -f myefspv.yml
mv myefspv.yml  myEFSpv.yml
kubectl apply -f myEFSpv.yml 
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
kubectl delete -f myEFSpv.yml 
vi myEFSpv.yml 
kubectl delete -f myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
kubectl apply -f EFSpvclaim.yml 
vi EFSpvclaim.yml 
kubectl apply -f EFSpvclaim.yml 
vi EFSdeploy.yml
kubectl apply EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
vi EFSpvclaim.yml 
kubectl apply EFSdeploy.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 

kubectl apply -f EFSdeploy.yml 
eksctl create cluster --name saidemy --region ap-south-1 --node-type
eksctl delete cluster --name saidemy --region ap-south-1
eksctl delete cluster --name saidemy1 --region ap-south-1
eksctl create cluster --name saidemy --region ap-south-1 --node-type 
eksctl create cluster --name saidemy --region ap-south-1 --node-type t3.small
eksctl create cluster --name saidemy1 --region ap-south-1 --node-type t3.small
ls
kubectl get pv
kubectl apply -f myEFSpv.yml 
kubectl apply -f EFSpvclaim.yml 
kubectl apply -f EFSdeploy.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
kubectl get pvc
vi EFSd
ls
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
kubectl get all
kubectl exec -it my-efs-deploy-945c4d5d5-924hh -- /bin/bash
kubectl apply -f EFSdeploy.yml 
kubectl get all
kubectl get node
kubectl get all
kubectl delete -f EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
kubectl get all
kubectl apply -f EFSdeploy.yml 
kubectl delete -f EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
kubectl get all
eksctl create cluster --name saidemy --region ap-south-1
eksctl delete cluster --name saidemy --region ap-south-1
history 
eksctl create cluster --name saidemy1 --region ap-south-1 --node-type t3.small
kubectl get nodes
ls
kubectl apply -f myEFSpv.yml 
kubectl apply -f EFSpvclaim.yml 
kubectl apply -f EFSdeploy.yml 
kubectl get pv
kubectl get pvc
kubectl delete -f myEFSpv.yml 
kubectl delete -f EFSdeploy.yml 
kubectl delete -f EFSpvclaim.yml 
ls
vi myEFSpv.yml 
kubectl apply -f myEFSpv.yml 
vi EFSpvclaim.yml 
kubectl apply -f EFSpvclaim.yml 
vi EFSdeploy.yml 
kubectl apply -f EFSdeploy.yml 
kubectl get pv
kubectl get pvc
kubectl apply -f EFSdeploy.yml 
kubectl get pods
rm -rf myEFSpv.yml EFSpvclaim.yml  EFSdeploy.yml 
ls
vi myefspv.yml
kubectl apply -f myefspv.yml 
vi myefspv.yml
kubectl apply -f myefspv.yml 
kubectl get pv
kubectl delete my-efs-pv
kubectl delete pv my-efs-pv
kubectl get pvc
kubectl delete pvc my-efs-pvclaim
kubectl get pvc
kubectl delete pvc my-efs-pvclaim
vi efspvc.yml
kubectl apply -f efspvc.yml 
kubectl get pvc
vi efsdeploy.yml
kubectl apply -f efsdeploy.yml 
kubectl get pvc
kubectl apply -f efsdeploy.yml 
kubectl get pvc
kubectl get pv
kubectl delete -f myefspv.yml 
kubectl get pv
kubectl get pvc
eksctl delete cluster --name saidemy1 --region ap-south-1 
eksctl create cluster --name saidemy --region ap-south-1 --node-type t3.small
kubectl nodes
kubectl get nodes
ls
kubectl get pv
kubectl get myefspv.yml 
kubectl apply -f myefspv.yml 
kubectl apply -f efspvc.yml 
kubectl apply -f efsdeploy.yml 
kubectl get pv
kubectl get pvc
kubectl get po
kubectl get pods
kubectl get all
kubectl apply -f efsdeploy.yml 
kubectl delete -f efsdeploy.yml 
kubectl delete -f efspvc.yml 
kubectl delete -f myefspv.yml 
vi livenessprobe.yml
kubectl apply -f livenessprobe.yml 
kubectl get all
cat > saifile
echo $?
cat saifile 
echo $?
cat harifile
echo $?
rm -rf saifile 
kubectl describe livenessprobe.yml 
kubectl describe pod mypod
kubectl get all
kubectl exec -it mypod -- /bin/bash
kubectl get all
kubectl describe pod mypod
kubectl exec -it mypod -- /bin/bash
kubectl get all
kubectl delete -f livenessprobe.yml 
vi readinessprobe.yml
kubectl apply -f readinessprobe.yml 
kubectl get all
kubectl apply -f readinessprobe.yml 
vi readinessprobe.yml
kubectl apply -f readinessprobe.yml 
cat readinessprobe.yml 
vi readinessprobe.yml 
kubectl apply -f readinessprobe.yml 
kubectl describe pod mypod
kubectl delete -f readinessprobe.yml 
eksctl delete cluster --name saidemy1 --region ap-south-1 
eksctl delete cluster --name saidemy --region ap-south-1 
eksctl create cluster --name saidemy1 --region ap-south-1 --node-type t3.small
ls
find -type f -name readinessprobe.yml 
kubectl apply -f readinessprobe.yml 
kubectl get pods
kubectl delete -f readinessprobe.yml 
kubectl get ns
kubectl get namespace
kubectl get namespaces
kubectl get pods
vi nsdev.yml
kubectl apply -f nsdev.yml 
kubectl get ps
kubectl get pods
kubectl get ns
vi nstest.yml
kubectl apply -f nstest.yml 
kubectl get ns
vi mypod1.yml
kubectl apply -f mypod1.yml 
vi mypod1.yml 
kubectl apply -f mypod1.yml 
vi mypod1.yml 
kubectl apply -f mypod1.yml --namespace=development
kubectl get pods
kubectl get pods -n development
kubectl get all
kubectl get all -n development
kubectl delete -f mypod1.yml 
kubectl delete -f mypod1.yml -n development
kubectl get ns
kubectl delete -n development
kubectl delete namespace development
kubectl get ns
kubectl apply -f nsdev.yml 
kubectl get ns
kubectl apply -f mypod1.yml -n development
kubectl get all -n development
kubectl delete -f nsdev.yml 
kubectl get all -n development
kubectl get ns
kubectl config context $(kubectl config current-context) --namespace=testing
kubectl config set-context $(kubectl config current-context) --namespace=testing
kubectl config set-context $(kubectl config current-context) --namespace=default
kubectl config set-context $(kubectl config current-context) -n testing
kubectl config set-context $(kubectl config current-context) --n testing
kubectl config set-context $(kubectl config current-context) --namespace=testing
kubectl apply -f mypod1.yml 
kubectl config view
kubectl config view | grep namespace
kubectl ns
kubectl get ns
kubectl get pods
kubectl get all
kubectl describe pod/testpod
kubectl config set-context $(kubectl config current_context) --namespace=default
kubectl config set-context $(kubectl config current-context) --namespace=default
kubectl get all
kubectl get pods
kubectl get pods -n testing
kubectl config view | grep namespace
kubectl delete -f nstest.yml 
kubectl get pods -n testing
kubectl get ns
kubectl get pods -n testing
echo "root" > username.txt
echo "password" > password.txt
ls
kubectl create secret generic mytestsecret --from-file=username.txt --from-file=password.txt
kubectl get secret
kubectl get secrets
kubectl describe secrets mytestsecret
vi volsecrets.yml
kubectl apply -f volsecrets.yml 
kubectl get pods
kubectl describe pod myvolsecret
kubectl exec -it myvolsecret -- /bin/bash
kubectl delete -f volsecrets.yml 
vi volsecrets.yml 
cat volsecrets.yml 
vi envsecrets.yml
kubectl get pods
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
cat envsecrets.yml 
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
kubectl get pods
kubectl exec -it myenvsecret -- /bin/bash
kubectl delete -f envsecrets.yml 
vi envsecrets.yml 
kubectl apply -f envsecrets.yml 
kubectl get pods
kubectl exec -it myenvsecret -- /bin/bash
kubectl delete -f envsecrets.yml 
cat volsecrets.yml 
vi sampledfile
ls
mv sampledfile samplefile
kubectl create configmap mymap --from-file=samplefile
kubectl get configmap
kubectl describe configmap mymap
vi volconfig.yml
kubectl apply -f vol
kubectl apply -f volconfig.yml 
kubectl get all
kubectl exec -it pod/myvolconfig -- /bin/bash
kubectl delete -f volconfig.yml 
cat envsecrets.yml 
vi envconfig.yml
kubectl apply -f envconfig.yml 
kubectl get pods
kubectl exec -it myenvconfig -- /bin/bash
ls
vi resourcequota.yml
kubectl get ns
kubectl apply -f nstest.yml 
kubectl get ns
ku
vi mydeployments.yml
kubectl delete -f resourcequota.yml 
kubectl apply -f resourcequota.yml -n testing
kubectl apply -f mydeployments.yml -n testing
kubectl get pods -n testing
kubectl delete -f mydeployments.yml -n testing
vi mydeployments.yml 
kubectl apply -f mydeployments.yml -n testing
kubectl get pods -n testing
kubectl delete -f mydeployments.yml -n testing
vi mydeployments.yml 
kubectl delete -f resourcequota.yml -n testing
kubectl apply -f mydeployments.yml -n testing
kubectl get pods -n testing
kubectl delete -f mydeployments.yml -n testing
kubectl get ns
vi limitrange.yml
kubectl apply -f limitrange.yml  -n testing
vi limitrange.yml
kubectl apply -f limitrange.yml  -n testing
vi mydeployments-lr.yml 
kubectl apply -f mydeployments-lr.yml  -n testing
kubectl get pods -n testing
kubectl delete -f mydeployments-lr.yml  -n testing
kubectl delete -f limitrange.yml  -n testing
kubectl apply -f limitrange.yml  -n testing
vi mydeployments-lr.yml 
kubectl apply -f mydeployments-lr.yml  -n testing
kubectl get pods -n testing
kubectl delete -f limitrange.yml  -n testing
kubectl apply -f limitrange.yml  -n testing
kubectl delete -f mydeployments-lr.yml  -n testing
vi mydeployments-lr.yml 
kubectl apply -f mydeployments-lr.yml  -n testing
kubectl get pods -n testing
kubectl delete -f mydeployments-lr.yml  -n testing
kubectl delete -f limitrange.yml  -n testing
kubectl get ns
kubectl delete namespace testing
history 
eksctl delete cluster --name saidemy1 --region ap-south-1
kubectl get pods
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl delete pod load-generator
kubectl get pods
kubectl top pods
kubectl get all
kubectl get pods
kubectl get hpa
eksctl create cluster --name saidemy --region ap-south-1 --node-type t3.small
kubectl get nodes
ls
ls -l
ls
kubectl apply -f nstest.yml 
kubectl get ns
vi mydeployments-exceed.yml
kubectl apply -f mydeployments-exceed.yml
vi mydeployments-exceed.yml
kubectl apply -f mydeployments-exceed.yml
kubectl delete -f mydeployments-exceed.yml
kubectl apply -f mydeployments-exceed.yml -n testing
kubectl get pods -n testing
kubectl delete -f mydeployments-exceed.yml -n testing
kubectl get pods -n testing
vi job1.yml
kubectl apply -f job1.yml 
vi job1.yml
kubectl apply -f job1.yml 
vi job1.yml
kubectl apply -f job1.yml 
vi job1.yml
kubectl apply -f job1.yml 
kubectl get pods
kubectl get all
kubectl delete -f job1.yml 
vi job2.yml
kubectl apply -f job2.yml 
kubectl get pods
kubectl get all
kubectl delete -f job2.yml 
vi cronjob.yml
kubectl apply -f cronjob.yml 
vi cronjob.yml
kubectl apply -f cronjob.yml 
kubectl get pods
kubectl get all
kubectl delete -f corejob.yml
kubectl delete -f cronjob.yml 
vi inti.yml
kubectl apply -f inti.yml 
vi inti.yml
kubectl apply -f inti.yml 
vi inti.yml
kubectl apply -f inti.yml 
vi inti.yml
kubectl apply -f inti.yml 
vi inti.yml
cat inti.yml 
mv inti.yml init.yml
vi init.yml 
kubectl apply -f inti.yml 
kubectl apply -f init.yml 
kubectl get pods
kubectl get all
kubectl exec -it myinitpod -- /bin/bash
kubectl delete -f init.yml 
kubectl top nodes
top ip-192-168-5-61.ap-south-1.compute.internal
top file1
top init.yml 
top
ps
top
mkdir HPA
cd HPA
vi 01_Deployment.yml
vi 02_Service.yml
vi 01_Deployment.yml 
vi 02_Service.yml
vi 03_HPA.yml
kubectl apply -f 01_Deployment.yml 
kubectl apply -f 02_Service.yml 0
kubectl apply -f 02_Service.yml
kubectl apply -f 03
kubectl apply -f 03_HPA.yml 
vi 03_HPA.yml 
cat 01_Deployment.yml 
cat 03_HPA.yml 
vi 03_HPA.yml 
kubectl apply -f 03_HPA.yml 
vi 03_HPA.yml \
vi 03_HPA.yml 
kubectl apply -f 03_HPA.yml 
vi 03_HPA.yml 
kubectl apply -f 03_HPA.yml 
kubectl run -i --itty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -0- http://mydeployment; done"
kubectl run -i --itty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://mydeployment; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://mydeployment; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://myservice; done"
vi 01_Deployment.yml 
vi 02_Service.yml 
vi 03_HPA.yml 
kubectl delete -f 01_Deployment.yml 
kubectl apply -f 01_Deployment.yml 
kubectl apply -f 02_Service.yml 
kubectl apply -f 03_HPA.yml 
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl delete pod load-generato
kubectl delete pod load-generator
kubectl get pods
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
kubectl get pods
kubectl get all
vi 03_HPA.yml 
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://myhpa; done"
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
vi 03_HPA.yml 
kubectl apply -f 03_HPA.yml 
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://myhpa; done"
vi 03_HPA.yml 
kubectl apply -f 03_HPA.yml 
vi 02_Service.yml 
kubectl apply -f 02_Service.yml 
kubectl delete -f 02_Service.yml 
kubectl apply -f 02_Service.yml 
cat 02_Service.yml 
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://myservice; done"
kubectl apply -f 01_Deployment.yml 
kubectl delete -f 01_Deployment.yml 
kubectl apply -f 01_Deployment.yml 
kubectl delete -f 02_Service.yml 
kubectl apply -f 02_Service.yml 
kubectl delete -f 03_HPA.yml 
kubectl apply -f 03_HPA.yml 
vi 03_HPA.yml 

kubectl delete -f 03_HPA.yml 
kubectl delete -f 02_Service.yml 
kubectl delete -f 01_Deployment.yml 
kubectl apply -f 01_Deployment.yml 
kubectl apply -f 02_Service.yml 
kubectl apply -f 03_HPA.yml 
kubectl run -i --tty load-generator --rm --image=busybox --restart=Never -- /bin/sh -c "while sleep 0.01; do wget -q -O- http://hpa-demo-deployment; done"
cd 
eksctl delete cluster --name saidemy --region ap-south-1
