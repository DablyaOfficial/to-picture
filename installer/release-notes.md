Update for 1.0.1.

### Download

| File | For |
|---|---|
| **ToPicture-Setup.exe** | Regular install: no admin rights, installs over the previous version and keeps your settings. |
| **ToPicture-Portable.zip** | No install: unzip and run `To Picture.exe`. |

### What's new

- **Sign-in from Firefox is tried automatically.** If a site asks for sign-in or YouTube asks to confirm you're not a bot, the app uses your Firefox sign-in, if there is one. Nothing to set up.
- **Works from the keyboard and with screen readers**: you can reach the controls with Tab, and they have names. Text has better contrast.
- **Links sent from the browser during a download** wait for the next one instead of getting lost.

### Fixed

- A crash during conversion no longer leaves a broken file that looks finished.
- The app never overwrites a file that already exists.
- yt-dlp and ffmpeg no longer keep running after the app closes.
- **Cancel** works while yt-dlp is updating.
- Sign-in from the extension works on sites that keep it in protected cookies.

### Privacy

- The extension sends only the cookies of the site the link leads to.
- The proxy password is hidden in the log.
- New [privacy policy](https://github.com/DablyaOfficial/to-picture/blob/main/PRIVACY.md).

The app is now built on GitHub from the public source code. The ready-made app is distributed under GPL-3.0; the source code is still MIT.

> The installer isn't code-signed yet ([code signing policy](https://github.com/DablyaOfficial/to-picture/blob/main/CODE_SIGNING.md)): if Windows SmartScreen warns you, click **More info → Run anyway**.

---

### Новое

- **Вход из Firefox пробуется сам.** Если сайт просит войти или YouTube проверяет, что вы не робот, программа возьмёт вход из Firefox, если он там есть. Настраивать ничего не нужно.
- **Работа с клавиатуры и с программами чтения с экрана**: до элементов окна можно дойти клавишей Tab, у них есть названия. Текст стал контрастнее.
- **Ссылки, присланные из браузера во время загрузки**, ждут следующего запуска и не теряются.

### Исправлено

- Сбой во время перекодирования больше не оставляет испорченный файл, похожий на готовый.
- Программа не перезаписывает уже существующие файлы.
- yt-dlp и ffmpeg не остаются работать после закрытия программы.
- **Отмена** срабатывает и во время обновления yt-dlp.
- Вход из расширения работает на сайтах, которые хранят его в защищённых cookies.

### Конфиденциальность

- Расширение передаёт cookies только того сайта, на который ведёт ссылка.
- Пароль прокси скрыт в журнале.
- Появилась [политика конфиденциальности](https://github.com/DablyaOfficial/to-picture/blob/main/PRIVACY.md) (на английском).

Программа теперь собирается на GitHub из открытого исходного кода. Готовая программа распространяется по GPL-3.0, исходный код остаётся под MIT.

> Установщик пока не подписан: если Windows SmartScreen предупредит, нажмите **Подробнее → Выполнить в любом случае**.
