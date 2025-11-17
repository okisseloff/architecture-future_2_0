## Диаграмма автоматизации развёртывания облачной инфраструктуры

```mermaid
graph TD
    subgraph "Разворачивается вручную"
        SRE["DevOps Workstation"]
        State["Terraform State (S3)"]
    end

    TF("Terraform CLI")

    subgraph "Облачная инфраструктура"
        subgraph "Сеть"
            VPC("VPC Network")
            Subnet("Subnet")
            SG("Security Group")
            NAT("NAT Gateway")
            RT("Route Table")
        end
        
        subgraph "Вычисления и хранение"
            VM("VM Instance")
            Disk[("Data Disk")]
            IP("External IP")
        end
    end

    SRE -- "выполняет команды (init, plan, apply)" --> TF
    TF -- "читает/пишет состояние" --> State
    TF -- "управляет" --> VPC
    TF -- "управляет" --> Subnet
    TF -- "управляет" --> SG
    TF -- "управляет" --> NAT
    TF -- "управляет" --> RT
    TF -- "управляет" --> VM
    TF -- "управляет" --> Disk
    TF -- "управляет" --> IP

    VPC --> Subnet
    Subnet --> VM
    SG -. "применяет к" .-> VM
    RT -- "маршрутизируется через" --> NAT
    IP -- "назначается" --> NAT
    VM -. "монтирует" .-> Disk
```