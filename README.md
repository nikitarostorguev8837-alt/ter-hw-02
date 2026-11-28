# Домашнее задание «Основы Terraform. Yandex Cloud»

Выполнены задания 1–6. Использован Terraform 1.12.2.

## Задание 1

В исходном проекте исправлены ошибки:

- `standart-v4` - опечатка в идентификаторе платформы. Актуальная документация Yandex Cloud не содержит платформу `standard-v4`, поэтому для web-ВМ выбрана `standard-v1`.
- `cores = 1` - недопустимая конфигурация. Установлено 2 vCPU.
- Путь к JSON-ключу сервисного аккаунта обёрнут в `pathexpand()` для корректной работы на Windows.

Создана ВМ `netology-develop-platform-web` с внешним IP `89.169.148.209`.

Подключение по SSH выполнено командой:

```bash
ssh -i ~/.ssh/netology_ed25519 ubuntu@89.169.148.209
```

Результат `curl ifconfig.me`:

```text
89.169.148.209
```

Скриншот ВМ с внешним IP:

![ВМ и внешний IP](img/task1-vm.png)

Скриншот SSH и результата curl:

![SSH и curl](img/task1-ssh.png)

`preemptible = true` делает ВМ прерываемой. Такая ВМ дешевле обычной, подходит для учебных и временных задач, но может быть остановлена облаком и работает не дольше 24 часов без перезапуска.

`core_fraction = 5` выделяет ВМ 5% производительности ядра. Это уменьшает стоимость и подходит для задач с низкой нагрузкой, но не для ресурсоёмких приложений.

## Задание 2

Значения ресурсов `yandex_compute_image` и `yandex_compute_instance` заменены отдельными типизированными переменными с префиксом `vm_web_`. Значения по умолчанию сохранены. После рефакторинга существующая web-ВМ не изменилась.

## Задание 3

Переменные ВМ перенесены в `vms_platform.tf`. Добавлена ВМ `netology-develop-platform-db` с 2 vCPU, 2 ГБ RAM и `core_fraction = 20`.

В условии указана зона `ru-central1-b`, но API вернул `Zone ru-central1-b is not available`. Поэтому ВМ создана в `ru-central1-d` на платформе `standard-v3`: в этой зоне `standard-v1` недоступна. Для второй ВМ добавлена подсеть `10.0.2.0/24`.

Подтверждение недоступности зоны в консоли Yandex Cloud:

![Зона ru-central1-b недоступна](img/no-acess.png)

## Задание 4

В `outputs.tf` объявлен один output `vms` с именем, внешним IP и FQDN каждой ВМ.

Вывод `terraform output`:

```text
vms = {
  "db" = {
    "external_ip" = "81.26.191.243"
    "fqdn" = "fv4aa9lr8bgkgv4438ub.auto.internal"
    "instance_name" = "netology-develop-platform-db"
  }
  "web" = {
    "external_ip" = "89.169.148.209"
    "fqdn" = "fhmuu9koo6nmfr6j4p1s.auto.internal"
    "instance_name" = "netology-develop-platform-web"
  }
}
```

Скриншот вывода `terraform output`:

![Вывод terraform output](img/task4-output.png)

## Задание 5

В одном блоке `locals` имена ВМ собраны через интерполяцию из общего префикса и роли каждой ВМ. Ресурсы используют `local.vm_web_name` и `local.vm_db_name`. Имена ресурсов не изменились.

## Задание 6

Количество ядер, память, доля CPU, размер и тип диска объединены в `vms_resources` с типом `map(object)`. Для общих настроек ВМ создана переменная `metadata`, также использующая `map(object)`.

Неиспользуемые переменные закомментированы. Публичный SSH-ключ и идентификаторы облака хранятся в `personal.auto.tfvars`, файл исключён из Git.

Итоговая проверка `terraform plan`:

```text
No changes. Your infrastructure matches the configuration.
```

Дополнительно обе ВМ проверены по SSH. Команда `curl ifconfig.me` на db-ВМ вернула `81.26.191.243`.
