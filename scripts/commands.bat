oc delete all --all 
::(doesn't work with sandbox)
oc version
oc login --token=sha256~uvZxQJPLLpmRI6uZN1OWxP2t0hKr9ilI3_GiYHVTDrM --server=https://api.rm1.0a51.p1.openshiftapps.com:6443
oc new-project data-loader 
::(doesn't work with sandbox)
oc get projects
oc get deployments
oc delete deployment pacman
oc get deployments
oc get services
oc delete svc pacman
oc delete svc mongodb
oc delete svc modelmesh-serving
oc get services
:: I then deleted everthing else there was to delete in the GUI
oc create -f Desktop\data-loader\infrastructure\k8s\mysql-deployment.yaml -n ymh53r-dev
oc create -f Desktop\data-loader\infrastructure\k8s\mysql-service.yaml -n ymh53r-dev
oc create -f Desktop\data-loader\infrastructure\k8s\mysql-pvc.yaml -n ymh53r-dev
oc new-app mysql-persistent -p MYSQL_USER=myuser -p MYSQL_PASSWORD=mypassword -p MYSQL_DATABASE=guestbook -p MYSQL_ROOT_PASSWORD=rootpass
