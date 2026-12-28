local langs={"ru","en","de","fr","es","it","pt","zh"}
local words={
native={"Русский","English","Deutsch","Français","Español","Italiano","Português","简体中文"},
language={"Язык","Language","Sprache","Langue","Idioma","Lingua","Idioma","语言"},
city={"Город","City","Stadt","Ville","Ciudad","Città","Cidade","城市"},
weather={"Обновление погоды","Weather updates","Wetteraktualisierung","Mise à jour météo","Actualización del tiempo","Aggiornamento meteo","Atualização do tempo","天气更新"},
clock={"Обновление часов","Clock updates","Uhraktualisierung","Mise à jour de l’heure","Actualización del reloj","Aggiornamento orologio","Atualização do relógio","时钟更新"},
picture={"Изображение","Picture","Bild","Image","Imagen","Immagine","Imagem","图片"},
screen={"Экран блокировки","Lock screen","Sperrbildschirm","Écran de verrouillage","Pantalla de bloqueo","Schermata di blocco","Tela de bloqueio","锁屏"},
disable={"Отключить заставку","Disable lock screen","Sperrbild deaktivieren","Désactiver l’écran météo","Desactivar la pantalla del tiempo","Disattiva la schermata meteo","Desativar a tela do tempo","停用天气锁屏"},
enable={"Назначить заставкой","Set as lock screen","Als Sperrbild festlegen","Utiliser comme écran de verrouillage","Usar como pantalla de bloqueo","Usa come schermata di blocco","Usar como tela de bloqueio","设为锁屏"},
preview={"Просмотр","Preview","Vorschau","Aperçu","Vista previa","Anteprima","Prévia","预览"},
exit={"Выход","Exit","Beenden","Quitter","Salir","Esci","Sair","退出"},
refresh={"Обновить","Refresh","Aktualisieren","Actualiser","Actualizar","Aggiorna","Atualizar","刷新"},
back={"Назад","Back","Zurück","Retour","Volver","Indietro","Voltar","返回"},
manual={"Только вручную","Manual only","Nur manuell","Manuellement","Solo manual","Solo manuale","Só manualmente","仅手动"},
minutes={" мин"," min"," Min."," min"," min"," min"," min"," 分钟"},
hours={" ч"," h"," Std."," h"," h"," h"," h"," 小时"},
lockError={"Заставка недоступна","Lock screen unavailable","Sperrbild nicht verfügbar","Écran de verrouillage indisponible","Pantalla de bloqueo no disponible","Schermata di blocco non disponibile","Tela de bloqueio indisponível","锁屏不可用"},
cityName={"Название города","City name","Stadtname","Nom de la ville","Nombre de la ciudad","Nome della città","Nome da cidade","城市名称"},
length={"Введите от 2 до 64 букв","Enter 2 to 64 letters","2 bis 64 Zeichen eingeben","Saisir 2 à 64 caractères","Introduce de 2 a 64 caracteres","Inserisci da 2 a 64 caratteri","Digite de 2 a 64 caracteres","请输入 2 到 64 个字符"},
noCity={"Город не найден","No cities found","Keine Stadt gefunden","Aucune ville trouvée","No se encontró la ciudad","Nessuna città trovata","Nenhuma cidade encontrada","未找到城市"},
keyboard={"Клавиатура недоступна","Keyboard unavailable","Tastatur nicht verfügbar","Clavier indisponible","Teclado no disponible","Tastiera non disponibile","Teclado indisponível","键盘不可用"},
loading={"Загрузка…","Loading…","Laden…","Chargement…","Cargando…","Caricamento…","Carregando…","加载中…"},
noData={"Нет данных · обновите прогноз","No data · refresh weather","Keine Daten · Wetter aktualisieren","Aucune donnée · actualisez la météo","Sin datos · actualiza el pronóstico","Nessun dato · aggiorna il meteo","Sem dados · atualize a previsão","暂无数据，请刷新天气"},
updated={"Обновлено ","Updated ","Aktualisiert ","Mise à jour ","Actualizado ","Aggiornato ","Atualizado ","更新时间 "},
results={"Результаты","Results","Ergebnisse","Résultats","Resultados","Risultati","Resultados","搜索结果"},
selected={"Выбран город · ","Selected city · ","Gewählte Stadt · ","Ville choisie · ","Ciudad elegida · ","Città scelta · ","Cidade escolhida · ","当前城市 · "},
find={"Найти город","Find city","Stadt suchen","Chercher une ville","Buscar ciudad","Cerca città","Buscar cidade","搜索城市"},
wifi={"При доступном Wi-Fi","When Wi-Fi is available","Wenn WLAN verfügbar ist","Quand le Wi-Fi est disponible","Cuando haya wifi disponible","Quando il Wi-Fi è disponibile","Quando houver Wi-Fi","连接 Wi-Fi 时"},
timezone={"Часовой пояс выбранного города","Time zone of the selected city","Zeitzone der gewählten Stadt","Fuseau horaire de la ville choisie","Zona horaria de la ciudad elegida","Fuso orario della città scelta","Fuso horário da cidade escolhida","所选城市的时区"},
next1={"Прогноз появится на экране при","Weather appears on the next clock","Das Wetter erscheint bei der nächsten","La météo s’affichera à la prochaine","El pronóstico aparecerá en la siguiente","Il meteo apparirà al primo aggiornamento","A previsão aparecerá na próxima","达到设定的时间间隔后，"},
next2={"следующем обновлении часов.","update after the selected interval.","Uhraktualisierung nach Ablauf des Intervalls.","mise à jour après le délai choisi.","actualización del reloj tras el intervalo.","dell’orologio dopo l’intervallo scelto.","atualização do relógio após o intervalo.","下次刷新时钟时将显示天气。"},
chooseFile={"Выбрать файл","Choose file","Datei wählen","Choisir un fichier","Elegir archivo","Scegli file","Escolher arquivo","选择文件"},
layout={"Размещение","Layout","Darstellung","Affichage","Ajuste","Adattamento","Ajuste","显示方式"},
filenames={"Имена файлов · a–z, 0–9, точка, - и _","File names · a–z, 0–9, dot, - and _","Dateinamen · a–z, 0–9, Punkt, - und _","Noms de fichier · a–z, 0–9, point, - et _","Nombres · a–z, 0–9, punto, - y _","Nomi dei file · a–z, 0–9, punto, - e _","Nomes · a–z, 0–9, ponto, - e _","文件名 · a–z、0–9、点、- 和 _"},
limits={"До 192 КБ и 460 800 пикселей","Up to 192 KiB and 460,800 pixels","Bis zu 192 KiB und 460.800 Pixel","192 Kio et 460 800 pixels maximum","Hasta 192 KiB y 460 800 píxeles","Fino a 192 KiB e 460.800 pixel","Até 192 KiB e 460.800 pixels","最大 192 KiB，最多 460,800 像素"},
files={"Файлы","Files","Dateien","Fichiers","Archivos","File","Arquivos","文件"},
displayError={"Ошибка экрана","Display error","Anzeigefehler","Erreur d’affichage","Error de pantalla","Errore di visualizzazione","Erro de exibição","显示错误"},
mode1={"Масштабировать","Fit","Einpassen","Adapter","Ajustar","Adatta","Ajustar","等比缩放"},
mode2={"Растянуть","Stretch","Strecken","Étirer","Estirar","Allunga","Esticar","拉伸"},
mode3={"Без изменений","Original size","Originalgröße","Taille réelle","Tamaño original","Dimensioni originali","Tamanho original","原始大小"},
note1={"Сохранить пропорции","Keep aspect ratio","Seitenverhältnis beibehalten","Conserver les proportions","Mantener las proporciones","Mantieni le proporzioni","Manter proporções","保持原始比例"},
note2={"Заполнить всю область","Fill the entire area","Gesamte Fläche ausfüllen","Remplir toute la zone","Rellenar toda la zona","Riempi tutta l’area","Preencher toda a área","填满整个区域"},
note3={"Обрезать края по центру","Centre crop without scaling","Mittig ohne Skalierung zuschneiden","Recadrer au centre sans redimensionner","Recortar al centro sin cambiar el tamaño","Ritaglia al centro senza ridimensionare","Cortar no centro sem redimensionar","居中裁剪，不缩放"},
saveError={"Ошибка записи настроек","Could not save settings","Speichern fehlgeschlagen","Échec de l’enregistrement","Error al guardar los ajustes","Errore nel salvataggio delle impostazioni","Erro ao salvar configurações","无法保存设置"},
network={"Ошибка сети или ответа","Network or response error","Netzwerk- oder Antwortfehler","Erreur de réseau ou de réponse","Error de red o de respuesta","Errore di rete o di risposta","Erro de rede ou de resposta","网络或响应错误"},
dataError={"Ошибка данных","Data error","Datenfehler","Erreur de données","Error de datos","Errore nei dati","Erro nos dados","数据错误"},
checkTime={"Проверьте часы устройства","Check the device clock","Gerätezeit prüfen","Vérifiez l’heure de l’appareil","Revisa la hora del dispositivo","Controlla l’ora del dispositivo","Verifique a hora do dispositivo","请检查设备时间"},
noForecast={"Нет данных прогноза","Forecast unavailable","Keine Wetterdaten","Prévisions indisponibles","Pronóstico no disponible","Previsioni non disponibili","Previsão indisponível","暂无天气数据"},
notSaved={"Не удалось сохранить прогноз","Forecast not saved","Wetterdaten nicht gespeichert","Prévisions non enregistrées","No se guardó el pronóstico","Previsioni non salvate","Previsão não salva","未能保存天气预报"},
speed={" м/с"," m/s"," m/s"," m/s"," m/s"," m/s"," m/s"," 米/秒"},
temp={"Темп. ","Temp. ","Temp. ","Temp. ","Temp. ","Temp. ","Temp. ","气温 "},
now={"сейчас","now","jetzt","actuel","ahora","ora","agora","现在"},
locked={"Заблокировано","Locked","Gesperrt","Verrouillé","Bloqueado","Bloccato","Bloqueado","已锁定"},
w1={"Ясно","Clear","Klar","Dégagé","Despejado","Sereno","Céu limpo","晴"},
w2={"Малооблачно","Partly cloudy","Wolkig","Peu nuageux","Poco nuboso","Poco nuvoloso","Poucas nuvens","少云"},
w3={"Облачно","Cloudy","Bedeckt","Couvert","Nublado","Nuvoloso","Nublado","阴"},
w4={"Туман","Fog","Nebel","Brouillard","Niebla","Nebbia","Nevoeiro","雾"},
w5={"Морось","Drizzle","Nieselregen","Bruine","Llovizna","Pioviggine","Garoa","毛毛雨"},
w6={"Дождь","Rain","Regen","Pluie","Lluvia","Pioggia","Chuva","雨"},
w7={"Снег","Snow","Schnee","Neige","Nieve","Neve","Neve","雪"},
w8={"Гроза","Storm","Gewitter","Orage","Tormenta","Temporale","Trovoada","雷雨"},
w9={"Гололёд","Freezing rain","Eisregen","Pluie glacée","Lluvia helada","Gelicidio","Chuva gelada","冻雨"},
w10={"Ливень","Showers","Schauer","Averses","Chubascos","Rovesci","Pancadas","阵雨"},
w11={"Град","Hail","Hagel","Grêle","Granizo","Grandine","Granizo","冰雹"},
c1={"Москва","Moscow","Moskau","Moscou","Moscú","Mosca","Moscou","莫斯科"},
c2={"Санкт-Петербург","Saint Petersburg","Sankt Petersburg","Saint-Pétersbourg","San Petersburgo","San Pietroburgo","São Petersburgo","圣彼得堡"},
c3={"Казань","Kazan","Kasan","Kazan","Kazán","Kazan","Kazan","喀山"},
c4={"Нижний Новгород","Nizhny Novgorod","Nischni Nowgorod","Nijni Novgorod","Nizhni Nóvgorod","Nižnij Novgorod","Níjni Novgorod","下诺夫哥罗德"},
c5={"Калининград","Kaliningrad","Kaliningrad","Kaliningrad","Kaliningrado","Kaliningrad","Kaliningrado","加里宁格勒"},
c6={"Ростов-на-Дону","Rostov-on-Don","Rostow am Don","Rostov-sur-le-Don","Rostov del Don","Rostov sul Don","Rostov do Don","顿河畔罗斯托夫"},
c7={"Краснодар","Krasnodar","Krasnodar","Krasnodar","Krasnodar","Krasnodar","Krasnodar","克拉斯诺达尔"},
c8={"Сочи","Sochi","Sotschi","Sotchi","Sochi","Soči","Sochi","索契"},
c9={"Мурманск","Murmansk","Murmansk","Mourmansk","Múrmansk","Murmansk","Murmansk","摩尔曼斯克"},
c10={"Самара","Samara","Samara","Samara","Samara","Samara","Samara","萨马拉"},
c11={"Екатеринбург","Yekaterinburg","Jekaterinburg","Iekaterinbourg","Ekaterimburgo","Ekaterinburg","Ecaterimburgo","叶卡捷琳堡"},
c12={"Новосибирск","Novosibirsk","Nowosibirsk","Novossibirsk","Novosibirsk","Novosibirsk","Novosibirsk","新西伯利亚"},
c13={"Красноярск","Krasnoyarsk","Krasnojarsk","Krasnoïarsk","Krasnoyarsk","Krasnojarsk","Krasnoiarsk","克拉斯诺亚尔斯克"},
c14={"Иркутск","Irkutsk","Irkutsk","Irkoutsk","Irkutsk","Irkutsk","Irkutsk","伊尔库茨克"},
c15={"Владивосток","Vladivostok","Wladiwostok","Vladivostok","Vladivostok","Vladivostok","Vladivostok","符拉迪沃斯托克"},
c16={"Хабаровск","Khabarovsk","Chabarowsk","Khabarovsk","Jabárovsk","Chabarovsk","Khabarovsk","哈巴罗夫斯克"},
day1={"Пн","Mon","Mo","lun.","lun","lun","seg","周一"},
day2={"Вт","Tue","Di","mar.","mar","mar","ter","周二"},
day3={"Ср","Wed","Mi","mer.","mié","mer","qua","周三"},
day4={"Чт","Thu","Do","jeu.","jue","gio","qui","周四"},
day5={"Пт","Fri","Fr","ven.","vie","ven","sex","周五"},
day6={"Сб","Sat","Sa","sam.","sáb","sab","sáb","周六"},
day7={"Вс","Sun","So","dim.","dom","dom","dom","周日"},
noImage={"Нет","None","Kein Bild","Aucune","Ninguna","Nessuna","Nenhuma","无"},
fileError={"Не удалось открыть файл","Cannot open file","Datei nicht lesbar","Fichier illisible","No se puede abrir el archivo","File non leggibile","Erro ao abrir o arquivo","无法打开文件"},
offline={"Прогноз офлайн","Offline forecast","Offline-Vorhersage","Prévisions hors ligne","Pronóstico sin conexión","Previsioni offline","Previsão offline","离线预报"},
extra={"Дополнительные данные","Extra information","Weitere Angaben","Données supplémentaires","Datos adicionales","Dati aggiuntivi","Dados adicionais","附加信息"},
journal={"Журнал обновления","Update history","Updateverlauf","Historique météo","Historial del tiempo","Registro meteo","Histórico do tempo","更新记录"},
rangeQ={"На сколько дней загружать прогноз?","How many days should be saved?","Wie viele Tage sollen gespeichert werden?","Combien de jours faut-il enregistrer ?","¿Cuántos días se guardarán?","Quanti giorni salvare?","Quantos dias deseja salvar?","下载几天的天气预报？"},
days1={"1 день","1 day","1 Tag","1 jour","1 día","1 giorno","1 dia","1 天"},
days3={"3 дня","3 days","3 Tage","3 jours","3 días","3 giorni","3 dias","3 天"},
days5={"5 дней","5 days","5 Tage","5 jours","5 días","5 giorni","5 dias","5 天"},
days7={"7 дней","7 days","7 Tage","7 jours","7 días","7 giorni","7 dias","7 天"},
today={"Только сегодня","Today only","Nur heute","Aujourd’hui seulement","Solo hoy","Solo oggi","Só hoje","仅今天"},
incl={"На %s, включая сегодня","%s including today","%s ab heute","%s, aujourd’hui inclus","%s desde hoy","%s da oggi","%s a partir de hoje","%s（含今天）"},
eco={"Экономить заряд","Save battery","Akku schonen","Économiser la batterie","Ahorrar batería","Risparmio energetico","Economizar bateria","省电模式"},
firstRetry={"Первый повтор через 15 минут.","First retry after 15 minutes.","Erster Versuch nach 15 Minuten.","Nouvel essai après 15 minutes.","Primer reintento tras 15 minutos.","Primo tentativo dopo 15 minuti.","Nova tentativa após 15 minutos.","15 分钟后首次重试。"},
grow={"При новых сбоях пауза растёт до %s.","Further failures extend the wait to %s.","Bei Fehlern steigt die Pause auf %s.","En cas d’échec, délai jusqu’à %s.","Si falla, la espera aumenta hasta %s.","Dopo altri errori si attende fino a %s.","Em caso de falha, a pausa chega a %s.","若仍失败，间隔逐渐延长至 %s。"},
disabledEco={"Экономия заряда отключена.","Battery saving is off.","Energiesparen ist aus.","Économie de batterie désactivée.","Ahorro de batería desactivado.","Risparmio energetico disattivato.","Economia de bateria desativada.","省电模式已关闭。"},
constantRetry={"Повторные попытки каждые 15 минут.","Retry every 15 minutes.","Neuer Versuch alle 15 Minuten.","Nouvel essai toutes les 15 minutes.","Reintentar cada 15 minutos.","Riprova ogni 15 minuti.","Tentar novamente a cada 15 minutos.","每 15 分钟重试一次。"},
savedForecast={"Сохранённый прогноз","Saved forecast","Gespeicherte Vorhersage","Prévisions enregistrées","Pronóstico guardado","Previsioni salvate","Previsão salva","已保存的预报"},
untilTime={"до ","until ","bis ","jusqu’au ","hasta ","fino al ","até ","截至 "},
charge={"Заряд батареи","Battery level","Akkustand","Niveau de batterie","Nivel de batería","Livello batteria","Nível da bateria","电池电量"},
rightCharge={"Процент и значок справа","Percent and icon on the right","Prozent und Symbol rechts","Pourcentage et icône à droite","Porcentaje e icono a la derecha","Percentuale e icona a destra","Porcentagem e ícone à direita","右侧显示百分比和图标"},
centerCharge={"Процент рядом со статусом","Percent beside lock status","Prozent beim Sperrstatus","Pourcentage près du statut","Porcentaje junto al estado","Percentuale accanto allo stato","Porcentagem junto ao estado","状态旁显示百分比"},
hideCharge={"Не показывать","Hide battery","Ausblenden","Masquer","Ocultar","Nascondi","Ocultar","不显示"},
solar={"Восход и закат","Sunrise and sunset","Sonnenauf- und -untergang","Lever et coucher du soleil","Amanecer y atardecer","Alba e tramonto","Nascer e pôr do sol","日出和日落"},
lastUpdate={"Последнее обновление","Last update","Letztes Update","Dernière mise à jour","Última actualización","Ultimo aggiornamento","Última atualização","上次更新时间"},
autoSave={"Настройки сохраняются сразу.","Changes are saved immediately.","Änderungen werden sofort gespeichert.","Modifications enregistrées aussitôt.","Los cambios se guardan al instante.","Le modifiche si salvano subito.","Alterações salvas imediatamente.","更改将立即保存。"},
bRight={"Заряд справа","Battery right","Akku rechts","Batterie à droite","Batería derecha","Batteria a destra","Bateria à direita","右侧电量"},
bCenter={"Заряд в центре","Battery centered","Akku mittig","Batterie centrée","Batería centrada","Batteria al centro","Bateria no centro","居中电量"},
sShort={"Восход, закат","Sunrise, sunset","Sonne","Soleil","Sol","Sole","Sol","日出日落"},
uShort={"Обновление","Update","Update","Mise à jour","Actualización","Aggiornamento","Atualização","更新时间"},
nothing={"Ничего не выбрано","None selected","Nichts ausgewählt","Aucun choix","Sin selección","Nessuna selezione","Nada selecionado","未选择"},
count={"Записей","Entries","Einträge","Entrées","Registros","Voci","Registros","记录数"},
noHistory={"Журнал пока пуст","No updates yet","Noch keine Einträge","Historique vide","Sin actualizaciones","Nessun aggiornamento","Histórico vazio","暂无更新记录"},
scheduled={"По расписанию","Scheduled","Geplant","Planifiée","Programada","Pianificato","Programada","定时"},
retry={"Повторная попытка","Retry","Wiederholung","Nouvel essai","Reintento","Nuovo tentativo","Nova tentativa","重试"},
byHand={"Вручную","Manual","Manuell","Manuelle","Manual","Manuale","Manual","手动"},
logOK={"Обновлено","Updated","Aktualisiert","Météo à jour","Actualizado","Aggiornato","Atualizado","已更新"},
logNET={"Нет доступа к сети","Network unavailable","Kein Netz","Réseau indisponible","Red no disponible","Rete non disponibile","Sem rede","网络不可用"},
logTIME={"Сервер не ответил","Timed out","Zeitlimit erreicht","Délai dépassé","Tiempo agotado","Tempo scaduto","Tempo esgotado","请求超时"},
logDNS={"Ошибка DNS","DNS error","DNS-Fehler","Erreur DNS","Error DNS","Errore DNS","Erro de DNS","DNS 错误"},
logTLS={"Ошибка TLS","TLS error","TLS-Fehler","Erreur TLS","Error TLS","Errore TLS","Erro de TLS","TLS 错误"},
logLIMIT={"Лимит запросов","Too many requests","Zu viele Anfragen","Trop de requêtes","Muchas solicitudes","Troppe richieste","Muitas solicitações","请求过多"},
logSERVER={"Ошибка сервера","Server error","Serverfehler","Erreur du serveur","Error del servidor","Errore del server","Erro no servidor","服务器错误"},
logJSON={"Ошибка JSON","Invalid JSON","Ungültiges JSON","JSON invalide","JSON no válido","JSON non valido","JSON inválido","JSON 无效"},
logDATA={"Неверные данные","Invalid data","Ungültige Daten","Données invalides","Datos no válidos","Dati non validi","Dados inválidos","数据无效"},
logSAVE={"Ошибка записи","Save failed","Speicherfehler","Échec d’écriture","Error al guardar","Salvataggio fallito","Falha ao salvar","保存失败"},
logSTOP={"Прервано","Interrupted","Abgebrochen","Interrompu","Interrumpido","Interrotto","Interrompido","已中断"},
logUNKNOWN={"Причина неизвестна","Unknown cause","Ursache unbekannt","Cause inconnue","Causa desconocida","Causa ignota","Causa desconhecida","原因未知"},}
local LOCK=false
local C,S,cache,busy,notice,active,lastTry
local floor,min,max,fmt=math.floor,math.min,math.max,string.format
local function round(x) return floor(x+.5) end
local langIndex={}
for i,code in ipairs(langs) do langIndex[code]=i end
local function tr(key) return words[key][langIndex[S.lang] or 1] end
local function city(ru,en,lat,lon,off)
  return {ru=ru,en=en,lat=lat,lon=lon,offset=off and off*3600}
end
local cities={
  city('Москва','Moscow',55.753,37.620,3),
  city('Санкт-Петербург','Saint Petersburg',59.939,30.315,3),
  city('Казань','Kazan',55.796,49.106,3),
  city('Нижний Новгород','Nizhny Novgorod',56.326,44.006,3),
  city('Калининград','Kaliningrad',54.710,20.511,2),
  city('Ростов-на-Дону','Rostov-on-Don',47.222,39.719,3),
  city('Краснодар','Krasnodar',45.035,38.975,3),
  city('Сочи','Sochi',43.599,39.726,3),
  city('Мурманск','Murmansk',68.969,33.075,3),
  city('Самара','Samara',53.195,50.101,4),
  city('Екатеринбург','Yekaterinburg',56.839,60.606,5),
  city('Новосибирск','Novosibirsk',55.030,82.920,7),
  city('Красноярск','Krasnoyarsk',56.010,92.853,7),
  city('Иркутск','Irkutsk',52.287,104.281,8),
  city('Владивосток','Vladivostok',43.116,131.882,10),
  city('Хабаровск','Khabarovsk',48.482,135.084,10)
}
local periods={15,30,60,180,360,720,0}
local steps={1,5,15,30,60}
local function one(x,a,b) for _,v in ipairs(a) do if v==x then return v end end return b end
local function num(x,a,b) return type(x)=='number' and x>=a and x<=b end
local function nameOK(n)
  return type(n)=='string' and #n<=64 and n:match('^[a-z0-9_%-][a-z0-9._%-]*$')
    and (n:match('%.jpg$') or n:match('%.jpeg$') or n:match('%.png$'))
end
local function cityID(c) return fmt('%.4f,%.4f',c.lat,c.lon) end
local presetNames={}
for i,c in ipairs(cities) do presetNames[cityID(c)]='c'..i end
local function label(c)
  c=c or S.city
  local key=presetNames[cityID(c)]
  return key and tr(key) or (S.lang=='ru' and c.ru or c.en)
end
local function clock() return C.clock:now() end
local function epoch() return floor(tonumber(clock().epoch_sec) or 0) end
local function read(name)
  local ok,data=pcall(function() return C.json:decode((C.storage:read(name))) end)
  if ok and type(data)=='table' then return data end
  return {}
end
local function write(name,data)
  local ok,v=pcall(function()
    local s=C.json:encode(data)
    return type(s)=='string' and C.storage:write(name,s)~=false and C.storage:read(name)==s
  end)
  return ok and v
end
local function redraw() if active and not LOCK then C:invalidate() end end
local function save()
  if not write('settings.json',S) then notice=tr('saveError') return false end
  return true
end
local function validCity(c)
  return type(c)=='table' and type(c.ru)=='string' and type(c.en)=='string' and #c.ru>0 and #c.en>0
   and num(c.lat,-90,90) and num(c.lon,-180,180)
end
local pending,restoreAttempt,valid
local function init(ctx)
  pending=nil
  C=ctx;active=true;busy=nil;notice=nil;lastTry=nil
  S=read('settings.json')
  S.lang=one(S.lang,langs,'ru')
  S.period=one(S.period,periods,60)
  S.step=one(S.step,steps,1)
  S.days=one(S.days,{1,3,5,7},7)
  S.battery=one(S.battery,{1,2,3},1)
  S.solar=S.solar~=false
  S.updated=S.updated~=false
  S.eco=S.eco~=false
  S.fit=one(S.fit,{1,2,3},1)
  if not nameOK(S.file) then S.file='' end
  if not validCity(S.city) then S.city=cities[1] end
  cache=read('forecast.json')
  if cache.id~=cityID(S.city) or not num(cache.at,1,1e11) or not valid(cache.d) then cache=nil end
  restoreAttempt()
end
-- Convert seconds from the Unix epoch to local civil time without os.date.
local function civil(t,off)
  local n=floor(t+off)
  local a=n//86400+719468
  local era=a//146097
  local d=a%146097
  local yy=(d-d//1460+d//36524-d//146096)//365
  local day=d-(365*yy+yy//4-yy//100)
  local mp=(5*day+2)//153
  local m=mp<10 and mp+3 or mp-9
  local y=yy+era*400+(m<=2 and 1 or 0)
  return y,m,day-(153*mp+2)//5+1,n//3600%24,n//60%60
end
local function offset()
  local off=cache and cache.d.utc_offset_seconds or S.city.offset
  return num(off,-43200,50400) and off or (tonumber(clock().offset_minutes) or 0)*60
end
local function date(t)
  local y,m,d,h,mi=civil(t,offset())
  return fmt('%02d%02d',h,mi),fmt('%02d/%02d/%04d',d,m,y),fmt('%04d-%02d-%02d',y,m,d),h
end
local fields='temperature_2m,weather_code,wind_speed_10m,wind_direction_10m,is_day'
valid=function(d)
  if type(d)~='table' or not num(d.utc_offset_seconds,-43200,50400) then return false end
  local h,r,a=d.hourly,d.current,d.daily
  if type(h)~='table' or type(r)~='table' or type(a)~='table' or type(r.time)~='string' then return false end
  if type(h.time)~='table' or #h.time<23 or type(a.time)~='table' or #a.time<1 then return false end
  for k in fields:gmatch('[^,]+') do
    if type(r[k])~='number' or type(h[k])~='table' or #h[k]~=#h.time then return false end
  end
  return type(a.temperature_2m_max)=='table' and type(a.temperature_2m_min)=='table'
    and num(r.temperature_2m,-100,100) and num(r.weather_code,0,99)
    and type(h.time[1])=='string' and type(a.time[1])=='string'
end
local function ask(url,fn,weatherRequest)
  local token={}
  busy=token;redraw()
  local function finish(_,res)
    if not active or busy~=token then return end
    busy=nil
    local ok=pcall(function()
      local d
      if res and res.status==200 and res.ok~=false and not res.err and type(res.body)=='string' then
        local good,value=pcall(function() return C.json:decode(res.body) end)
        if good and type(value)=='table' then d=value end
      end
      if not d then notice=tr('network') end
      fn(d,res or {})
    end)
    if not ok then notice=tr('dataError') end
    if pending then
      local todo=pending;pending=nil;notice=nil;todo();redraw();return
    end
    redraw()
    if LOCK then pcall(function() C.lock:done() end) end
  end
  local good,r,err=pcall(function()
    return C.net:request({url=url,method='GET',timeout_ms=weatherRequest and 30000 or 22000,headers={Accept='application/json'}},finish)
  end)
  if not good or not r then finish(nil,{err=good and err or r}) end
end
-- Most recent local schedule boundary, expressed as a UTC epoch.
local function boundary(t,off)
  if S.period==0 then return nil end
  return t-(t+off)%(S.period*60)
end
local function find(a,v) for i,x in ipairs(a) do if x==v then return i end end end
local function forecast(t,iso,hour)
  if not cache or not valid(cache.d) or t<cache.at-300 then return end
  local d=cache.d
  local h,a,r=d.hourly,d.daily,d.current
  local i=find(h.time,iso..fmt('T%02d:00',hour))
  local j=find(a.time,iso)
  if not i or not j then return end
  local fresh=t-cache.at<3600 and r.time:sub(1,13)==h.time[i]:sub(1,13)
  local function value(k) if fresh then return r[k] end return h[k][i] end
  local function event(arr)
    local v=type(arr)=='table' and arr[j]
    if type(v)=='string' and v:sub(1,10)==iso and v:match('^%d%d%d%d%-%d%d%-%d%dT[012]%d:[0-5]%d$') and tonumber(v:sub(12,13)) and tonumber(v:sub(12,13))<24 then
      return v:sub(12,16)
    end
    return '—'
  end
  local w={rise=event(a.sunrise),set=event(a.sunset),temp=value('temperature_2m'),code=value('weather_code'),day=value('is_day'),
    speed=value('wind_speed_10m'),direction=value('wind_direction_10m'),
    hi=a.temperature_2m_max[j],lo=a.temperature_2m_min[j],rows={}}
  if w.rise=='00:00' and (w.set=='00:00' or w.set=='23:59') then w.rise='—';w.set='—' end
  if not num(w.temp,-100,100) or not num(w.code,0,99) then return end
  w.rows[1]={temp=w.temp,code=w.code,day=w.day}
  for k=1,5 do
    local n=i+2*k
    if type(h.time[n])=='string' and num(h.temperature_2m[n],-100,100) and num(h.weather_code[n],0,99) then
      w.rows[k+1]={hour=h.time[n]:sub(12,13),temp=h.temperature_2m[n],code=h.weather_code[n],day=h.is_day[n]}
    end
  end
  return w
end

local function battery()
  local ok,p=pcall(function() return C.device:battery().percent end)
  if ok and num(p,0,100) then return round(p) end
end
local function millis()
  local ok,n=pcall(function() return C.clock:millis() end)
  if ok and type(n)=='number' then return n end
end
local pauses={[1]={15,30,60,60,60},[3]={15,30,60,120,180},[5]={15,30,60,180,360},[7]={15,30,60,180,360}}
local function waitSeconds(n)
  return 60*(S.eco and pauses[S.days][min(5,max(1,n))] or 15)
end
local function zone(off)
  local v=math.abs(off)
  return (off<0 and '-' or '+')..fmt('%02d:%02d',v//3600,v//60%60)
end
local function stamp(t,off)
  if not t then return end
  local y,m,d,h,mi=civil(t,off)
  return {unix=t,iso=fmt('%04d-%02d-%02dT%02d:%02d:%02d',y,m,d,h,mi,t%60)..zone(off)}
end
local function history()
  local list={}
  for _,v in ipairs(read('history.json')) do
    if type(v)=='table' and type(v.started)=='table' and num(v.started.unix,1,1e11)
      and num(v.offset,-43200,50400) and type(v.id)=='string' then
      list[#list+1]=v
      if #list==30 then break end
    end
  end
  return list
end
-- Explicit JSON nulls survive codecs which return nil on decoding null.
local nullFields={'planned','finished','delaySec','durationMs','lastSuccess','next','battery',
  'http','bytes','error','parsed','cacheSaved','timezone','code'}
local function record(entry)
  return pcall(function()
    local rows=history()
    for i,r in ipairs(rows) do
      if r.id==entry.id and r.started.unix==entry.started.unix and r.source==entry.source and r.state=='pending' then
        table.remove(rows,i);break
      end
    end
    local copy={}
    for key,v in pairs(entry) do copy[key]=v end
    table.insert(rows,1,copy)
    rows[31]=nil
    for _,r in ipairs(rows) do
      for _,k in ipairs(nullFields) do
        if r[k]==nil then r[k]='__IW_NULL__' end
      end
    end
    local encoded=C.json:encode(rows):gsub(':%s*"__IW_NULL__"',':null')
    return C.storage:write('history.json',encoded)
  end)
end
local function mark(e)
  lastTry={id=e.id,at=e.started.unix,n=e.number,pending=e.state=='pending'}
  write('attempt.json',lastTry)
end
-- A network wake can coincide with a clock refresh without changing the saved clock setting.
local function setWake()
  if not LOCK or not C.lock then return end
  local m=S.step
  if S.period>0 then
    m=min(m,S.period)
    if lastTry then m=min(m,15) end
    -- Device wakes are on its own local boundaries. Allow for fractional-hour zones.
    local diff=(offset()//60-(tonumber(clock().offset_minutes) or 0))%m
    if diff~=0 then m=min(m,15) end
  end
  pcall(function() C.lock:set_interval(m*60) end)
end
local function finishAttempt(e,code,started)
  local t=epoch()
  local endMS=millis()
  e.code=code;e.state=code=='OK' and 'success' or 'failed'
  if code~='INTERRUPTED' then
    e.finished=stamp(t,e.offset)
    e.durationMs=started and endMS and endMS>=started and endMS-started or max(0,t-e.started.unix)*1000
  end
  if code=='OK' then
    e.lastSuccess=stamp(cache.at,e.offset)
    if S.period>0 then e.next=stamp(boundary(t,e.offset)+S.period*60,e.offset) end
    lastTry=nil
    write('attempt.json',{n=0})
  elseif cityID(S.city)==e.id then
    if S.period>0 then e.next=stamp(e.started.unix+waitSeconds(e.number),e.offset) end
    mark(e)
  else
    lastTry=nil
    write('attempt.json',{n=0})
  end
  record(e);setWake()
end
restoreAttempt=function()
  local a=read('attempt.json')
  if not num(a.at,1,epoch()) or not num(a.n,1,10000000) then return end
  if a.pending then
    local row=history()[1]
    if row and row.state=='pending' and row.started.unix==a.at and row.id==a.id then
      if cache and cache.at>=a.at and cache.id==a.id and cache.started==a.at then
        row.cacheSaved=true;row.parsed=true;finishAttempt(row,'OK')
      else finishAttempt(row,'INTERRUPTED') end
      return
    end
  end
  if a.id==cityID(S.city) and (not cache or cache.at<=a.at) then lastTry=a end
end
local function resultCode(r,d)
  local s=tonumber(r.status)
  if s==429 then return 'HTTP_429' end
  if s and s>=500 and s<=599 then return 'HTTP_5XX' end
  local err=tostring(r.err or ''):lower()
  if err:find('timeout') or err:find('timed out') then return 'TIMEOUT' end
  if err:find('dns') or err:find('resolve host') or err:find('getaddrinfo') then return 'DNS_ERROR' end
  if err:find('tls') or err:find('ssl') or err:find('certificate') then return 'TLS_ERROR' end
  if err:find('no_network') or err:find('network unavailable') then return 'NET_UNAVAILABLE' end
  if s~=200 or r.ok==false or r.err then return 'UNKNOWN' end
  if not d then return 'INVALID_JSON' end
  return 'OK'
end
local function completeData(d,days)
  if not valid(d) or #d.daily.time<days or #d.hourly.time<days*24-1 then return false end
  for i=1,days do
    if type(d.daily.time[i])~='string' or not num(d.daily.temperature_2m_max[i],-100,100)
       or not num(d.daily.temperature_2m_min[i],-100,100) then return false end
  end
  local h=d.hourly
  for i=1,#h.time do
    if type(h.time[i])~='string' or not h.time[i]:match('^%d%d%d%d%-%d%d%-%d%dT%d%d:00$')
      or not num(h.temperature_2m[i],-100,100) or not num(h.weather_code[i],0,99)
      or not num(h.is_day[i],0,1) or not num(h.wind_speed_10m[i],0,200)
      or not num(h.wind_direction_10m[i],0,360) then return false end
  end
  return true
end
local function refresh(force)
  if busy or not active or (not force and S.period==0) then return end
  local t=epoch()
  if t<1577836800 or clock().valid==false then notice=tr('checkTime');return end
  local off=offset()
  local key=cityID(S.city)
  if lastTry and (lastTry.id~=key or lastTry.at>t) then lastTry=nil end
  local plan,kind=boundary(t,off),'scheduled'
  if force then plan=nil;kind='manual'
  elseif lastTry then
    plan=lastTry.at+waitSeconds(lastTry.n);kind='retry'
    if t<plan then return end
  elseif cache and cache.at<=t and cache.at>=plan then return end
  local allowed=not not (C.net and not (LOCK and C.lock and C.lock.net==false))
  local e={version='1.1.1',city=label(),id=key,offset=off,timezone=cache and cache.d.timezone,
    periodMin=S.period,clockMin=S.step,days=S.days,eco=S.eco,battery=battery(),planned=stamp(plan,off),
    started=stamp(t,off),delaySec=plan and t-plan,lastSuccess=cache and stamp(cache.at,off),
    source=LOCK and 'lock' or 'app',kind=kind,number=(lastTry and lastTry.n or 0)+1,
    netAllowed=allowed,host='api.open-meteo.com',state='pending'}
  local start=millis()
  notice=nil
  mark(e);record(e)
  if not allowed then
    notice=tr('network');finishAttempt(e,'NET_UNAVAILABLE',start);redraw();return
  end
  local url=fmt('https://api.open-meteo.com/v1/forecast?latitude=%.4f&longitude=%.4f',S.city.lat,S.city.lon)
    ..'&timezone=auto&wind_speed_unit=ms&forecast_days='..S.days..'&current='..fields..'&hourly='..fields
    ..'&daily=temperature_2m_max,temperature_2m_min,sunrise,sunset'
  ask(url,function(d,r)
    e.http=tonumber(r.status)
    if r.err then
      local msg=tostring(r.err)
      e.error=msg:sub(1,(utf8.offset(msg,121) or (#msg+1))-1)
    end
    if num(r.bytes,0,1e9) then e.bytes=r.bytes elseif type(r.body)=='string' then e.bytes=#r.body end
    local code=resultCode(r,d)
    if e.http==200 and e.bytes and not r.err and r.ok~=false then e.parsed=d~=nil end
    if key~=cityID(S.city) then code='INTERRUPTED'
    elseif code=='OK' and not completeData(d,e.days) then code='INVALID_DATA';notice=tr('noForecast')
    elseif code=='OK' then
      local received=epoch()
      e.offset=d.utc_offset_seconds;e.timezone=d.timezone
      e.started=stamp(t,e.offset);e.planned=stamp(plan,e.offset)
      local newCache={d=d,at=received,id=key,started=t,slot=boundary(received,e.offset)}
      e.cacheSaved=write('forecast.json',newCache)
      if e.cacheSaved then cache=newCache
      else
        if cache then write('forecast.json',cache) end
        notice=tr('notSaved');code='CACHE_WRITE_ERROR'
      end
    end
    finishAttempt(e,code,start)
  end,true)
end

local paths={n0={{0,0,5,0,9,1,12,2,15,3,18,5,21,7,23,10,24,13,25,17,26,21,26,25,26,44,26,48,25,52,24,56,23,59,21,62,18,64,15,66,12,67,9,68,5,69,0,69,-5,69,-9,68,-12,67,-15,66,-18,64,-21,62,-23,59,-24,56,-25,52,-26,48,-26,44,-26,25,-26,21,-25,17,-24,13,-23,10,-21,7,-18,5,-15,3,-12,2,-9,1,-5,0,0,0,0,0},{0,10,-4,10,-7,11,-10,12,-12,15,-14,17,-15,21,-15,25,-15,44,-15,48,-14,52,-12,54,-10,57,-7,58,-4,59,0,60,4,59,7,58,10,57,12,54,14,52,15,48,15,44,15,25,15,21,14,17,12,15,10,12,7,11,4,10,0,10,0,10}},
n1={{-18,29,-6,1,15,1,15,68,4,68,4,10,1,10,-7,29,-18,29}},
n2={{-24,22,-24,18,-23,14,-21,11,-19,7,-16,5,-13,3,-9,1,-5,0,0,0,5,0,10,1,14,3,18,6,20,8,22,12,24,16,24,20,24,25,23,29,21,32,19,35,16,38,13,41,9,44,-10,58,25,58,25,68,-24,68,-24,59,-23,56,-21,52,-18,49,-13,45,1,34,5,31,9,28,11,25,13,22,13,20,12,16,11,14,8,12,5,10,0,10,-5,10,-8,12,-11,14,-12,18,-13,22,-24,22}},
n3={{-24,19,-23,15,-22,11,-20,8,-18,6,-16,4,-12,2,-9,1,-5,0,0,0,5,0,10,1,14,3,17,5,20,7,22,11,23,14,23,18,23,22,22,26,20,29,17,31,14,33,18,35,21,37,23,41,25,45,25,49,25,53,24,57,22,60,20,63,17,65,13,67,9,68,5,69,0,69,-5,69,-9,68,-12,67,-16,66,-18,64,-21,61,-22,59,-24,56,-25,52,-25,48,-14,48,-13,52,-11,55,-8,57,-5,59,0,59,5,59,9,57,12,55,13,53,14,49,13,45,12,42,9,40,5,38,0,38,-8,38,-8,29,0,29,4,29,8,27,10,25,12,23,12,19,12,16,10,13,8,11,4,10,0,10,-4,10,-8,11,-10,13,-12,16,-13,19,-24,19}},
n4={{4,1,18,1,18,43,26,43,26,53,18,53,18,68,7,68,7,53,-27,53,-27,44,4,1},{7,14,-14,43,7,43,7,14}},
n5={{-21,1,22,1,22,11,-11,11,-13,29,-10,27,-6,25,-2,24,2,24,7,24,11,25,15,27,18,30,21,33,23,37,25,41,25,46,25,51,23,55,22,59,19,62,16,64,13,66,9,68,5,69,0,69,-5,69,-9,68,-13,67,-16,65,-19,63,-21,61,-23,58,-24,54,-25,50,-14,50,-13,53,-11,56,-8,58,-4,59,0,59,4,59,8,58,10,56,12,53,14,50,14,46,14,42,12,39,10,36,8,34,4,33,0,33,-4,33,-8,34,-11,36,-13,39,-24,39,-21,1}},
n6={{24,19,13,19,12,16,10,13,7,11,4,10,0,10,-5,10,-8,12,-11,14,-13,17,-15,20,-15,25,-15,32,-12,29,-9,28,-6,26,-2,25,3,25,8,25,12,26,16,27,19,29,21,31,23,34,25,38,26,42,26,46,26,50,25,54,24,58,22,61,20,63,17,65,13,67,9,68,5,69,0,69,-5,69,-9,68,-12,67,-15,66,-18,64,-21,62,-23,59,-24,56,-25,52,-26,48,-26,44,-26,25,-26,21,-25,17,-24,13,-23,10,-21,7,-18,5,-15,3,-12,2,-9,1,-5,0,0,0,4,0,8,1,12,2,15,4,18,6,20,8,22,11,23,15,24,19,24,19},{0,34,-5,34,-8,35,-11,37,-13,39,-15,42,-15,46,-15,50,-13,53,-11,56,-8,58,-5,59,0,59,5,59,8,58,11,56,13,53,15,50,15,46,15,42,13,39,11,37,8,35,5,34,0,34,0,34}},
n7={{-24,1,25,1,25,10,-5,68,-17,68,13,11,-24,11,-24,1}},
n8={{0,0,5,0,10,1,14,3,18,5,20,7,22,11,24,14,24,18,24,22,22,25,21,28,18,31,14,33,18,35,22,38,24,41,26,45,26,49,26,53,24,57,23,60,20,63,17,65,13,67,9,68,5,69,0,69,-5,69,-9,68,-13,67,-17,65,-20,63,-23,60,-24,57,-26,53,-26,49,-26,45,-24,41,-22,38,-18,35,-14,33,-18,31,-21,28,-22,25,-24,22,-24,18,-24,14,-22,11,-20,7,-18,5,-14,3,-10,1,-5,0,0,0,0,0},{0,9,-4,9,-8,11,-11,13,-12,16,-13,19,-12,22,-11,25,-8,27,-4,28,0,28,4,28,8,27,11,25,12,22,13,19,12,16,11,13,8,11,4,9,0,9,0,9},{0,38,-5,38,-10,40,-13,42,-14,45,-15,49,-14,53,-12,56,-9,58,-5,60,0,60,5,60,9,58,12,56,14,53,15,49,14,45,13,42,10,40,5,38,0,38,0,38}},
n9={{0,0,5,0,9,1,13,2,17,4,20,6,22,9,24,12,26,16,27,20,27,24,27,44,27,49,26,53,24,56,22,60,20,62,17,65,14,67,10,68,6,69,1,69,-4,69,-9,68,-13,66,-16,64,-20,61,-22,58,-24,54,-25,49,-14,49,-12,53,-10,56,-7,57,-3,59,2,59,6,59,10,57,12,55,14,53,16,49,16,45,16,37,12,40,8,42,3,43,-2,43,-7,43,-12,41,-16,40,-20,37,-22,34,-24,30,-26,26,-26,22,-26,18,-25,14,-23,11,-20,7,-17,5,-14,3,-10,1,-5,0,0,0,0,0},{0,9,-5,10,-9,11,-12,14,-14,18,-15,22,-14,26,-12,30,-9,32,-5,34,0,34,6,33,10,32,13,29,15,26,16,22,16,18,14,15,12,12,9,11,5,9,0,9,0,9}}}
local currentIcons={
"]+'1>8'$|8'$>9(${9($>:)$z:)$>;*$y;*$?<*$x<*$@=*$w=*$A>*$Y>/$v>*$B?*$U?7$u?*$C@)$S@;$u@)$DA($QA?$uA($EB'$PB/$bB/$uB'$NC-$fC-$MD+$iD+$LE*$kE*$KF*$lF*$JG)$nG)$IH)$oH)$II($pI($HJ($qJ($GK)$qK)$GL($rL($FM(%sM(%EO(&tO(&ER'$uR'$DS(&uS(&DV')vV')1W1'\127W1'D\092(&u\092(&E_'$u_'$E`(&t`(&Fc(%sc(%Ge($re($Gf)$qf)$Hg($pg)$Ih($ph($Ii)$oi)$Jj)$mj*$Kk*$lk*$Ll*$kl*$Mm+$im+$Nn-$fn-$Eo'$Po/$bo/$uo'$Dp($Qp?$up($Cq)$Sq;$uq)$Br*$Ur7$ur*$As*$Ys/$vs*$@t*$wt*$?u*$xu*$>v*$yv*$>w)$zw)$>x(${x($>y'$]y'1|y'$",
"H#'.0-&$a-&$/.($`.($//)$_/)$/0*$^0*$01*$D1/$]1*$12*$A25$\0922*$23)$?39$\0923)$34($=4=$\0924($45'$<5.$M5.$\0925'$;6+$Q6+$:7*$S7*$98)$U8)$89)$V9)$7:)$W:)$6;)$X;)$6<($Y<($5=(%Z=(%4?(%[?(%4A'$\092A'$3B(&\092B(&3E')[E0$%F.'WF;$UG=$SH?$RI/$dI0$PJ-$iJ,$3K(&OK+$kK,$NL*$mL+$MM*$]M)$oM*$4N'$LN)$ZN,$pN*$4O(%KO)$XO.$qO)$JP)$VP0$rP)$5Q(%JQ($UQ.$sQ)$IR)$TR+$tR($6S($IS($RS+$uS($6T)$HT(%QT*$uT)$7U)$QU)$vU($8V)$GV(%QV($wV(&9W)$QW'$:X*$GX'$9Y5$xY/$4Z:$xZ2$3[:$y[3$2\092;$y\0924$1].$A],$y]6$0^+$\133^+$/_*$\135_*$/`)$\136`*$/a($\137a)$.b(%\138b)$\139c)$-d(%\140d($\141e(%-f'$,g(+\142g'$\142h(%\143j'&\143m(&-o'$-p(%\143p'%.r(%\142r(%/t($\141t($/u)$\140u)$0v)$\139v)$1w*$\137w+$2x,$\134x-$3y\127$4z|$6{y$9|s$",
"H20$E35$C49$B5<$@6-$R6-$?7+$U7,$>8*$W8+$=9*$Y9*$<:)$Z:)$<;($[;)$;<($\092<)$:=)$]=($:>($^>(%9?(%_@(%9A'$qA/$4B,$`B(&oB3$0C0$mC7$.D1$kD;$-E2$aE'%kE,$zE-$,F3$kF)$}F+$+G*$kG'$\127G*$*H)$\129H)$*I($YI/$\130I)$)J(&VJ6$\131J($SK;$\132K($QL?$\132L)$)M'(PM0$bM0$\133M($NN-$gN-$\134N+$MO+$iO,$\134O.$LP*$kP+$\134P0$KQ*$YQ)$mQ*$\135Q1$)R(%JR)$VR,$nR*$\135R2$IS)$US-$pS)$\143S+$*T($IT($ST/$qT)$\145T)$*U)$HU($RU-$rU($\146U)$+V)$GV)$QV+$rV)$\147V($+W+$GW($PW*$sW)$\148W(%,X-$FX(%OX)$tX($-Y,$OY($uY(%\149Y''/Z*$EZ(%OZ'%1[($v[(%E\092'$8]4$w]'$\148](%6^6$w^.$3_8$w_2$\147_($2`9$x`3$\146`)$1a-$?a,$xa5$\144a*$0b+$xb6$\144b)$/c*$\132c+$\144c($.d)$\134d*$\144d'$-e)$\135e*$-f($\137f($,g(%\137g)$\138h($,i'$\139i(%+j(,\140k'$\140l(,,s'$,t(%\140u'$-v($\139v(%-w)$.x)$\138x($/y)$\137y)$/z*$\136z)$0{+$\134{*$1|-$\131|,$2}|$4~y$6\127u$8\128p$",
"V*/$R+8$O,=$M-B$K.F$J/.$d/.$H0,$g0-$G1+$j1+$F2*$k2+$E3*$m3*$D4)$n4*$C5)$p5)$B6)$q6($A7)$q7)$A8($r8)$@9)$s9($@:($t:(%?;($6<1$u</$2=4$u=4$0>6$u>6$.?7$v?7$-@8$v@8$-A*$\131A,$,B)$\134B)$+C)$\136C(%*D)$*E($\137E(%)F(%\138G'*(H(&(K'$(L(%)N($\137N(%)O)$*P*$\137P'&*Q-$,R.$-S-$/T+$2U($1]o'Ckn'/yc'",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Ez%$^z%$wz%$C{)%\092{)%u{)%B}+%[}+%t}+%C\127)%\092\127)%u\127)%E\129%$^\129%$w\129%$",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Gs'%_s'%ws'%Fu(%^u(%vu(%Ew(%]w(%uw(%Dy(%\092y(%ty(%C{(%[{(%s{(%B}(%Z}(%r}(%A\127(%Y\127(%q\127(%@\129(%X\129(%p\129(%@\131'%X\131'%p\131'%",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$@r%$Hr%$tr%$|r%$?s'$Gs'$ss'${s'$?t(%Ft(%st(%zt(%@v-%tv-%Ax+$ux+$<y5$py5$;z7%oz7%Z{%$b{%$<|5$Y|'$a|'$p|5$A}+$Y}(%`}(%u}+$@~-%t~-%Z\127-%?\128(%F\128(%s\128(%z\128(%[\129+$?\130'$G\130'$V\1305$s\130'${\130'$@\131%$H\131%$U\1317%t\131%$|\131%$V\1335$[\134+$Z\135-%Y\137(%`\137(%Y\139'$a\139'$Z\140%$b\140%$",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$_o-$^p/$]q/$\092r/$[s0$Zt0$Yu1$Xv1$Ww1$Vx2$Uy>$Tz?$S{?$R|?$Q}?$P~>$Q\127<$[\1280$[\129/$[\130.$Z\131-$Z\132,$Y\133+$Y\134*$X\135*$X\136($W\137($W\138&$V\139&$W\140$$",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$As%$Is%$ss%${s%$@t'$Ht'$rt'$zt'$@u(%Gu(%`u'%ru(%yu(%Aw-%_w(%sw-%By+$^y(%ty+$=z5$oz5$<{7%]{(%n{7%=}5$\092}(&o}5$B~+$t~+$A\127-%s\127-%[\128(%@\129(%G\129(%r\129(%y\129(%Z\130(%@\131'$H\131'$r\131'$z\131'$A\132%$I\132%$Y\132(%s\132%${\132%$Y\134'%",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Ap'%Tp'%gp'%zp'%@r(%Sr(%fr(%yr(%?t($Rt($et($xt($>u)$Qu)$du)$wu)$>v($Qv($dv($wv($=w)$Pw)$cw)$vw)$=x($Px($cx($vx($<y(%Oy(%by(%uy(%<{'%O{'%b{'%u{'%=\128'%P\128'%c\128'%v\128'%<\130(%O\130(%b\130(%u\130(%;\132(%N\132(%a\132(%t\132(%:\134(%M\134(%`\134(%s\134(%9\136(%L\136(%_\136(%r\136(%9\138'%L\138'%_\138'%r\138'%",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Cr)$ur)$As-$ss-$@t/$rt/$?u1%qu1%>w)$Hw)$pw)$zw)$>x('Ix('px('{x('>|)$H|)$\092|)$p|)$z|)$?}1%Z}-$q}1%Y~/$@\127/$X\1271%r\127/$A\128-$s\128-$C\129)$W\129)$a\129)$u\129)$W\130('b\130('W\134)$a\134)$X\1351%Y\137/$Z\138-$\092\139)$",
"W1($T2+$Q3.$O40$M51$K63$J7,$V7'$I8+$U8(%G9+$F:+$U:'%E;*$D<*$T<(&C=*$B>)$A?)$T?''@@)$@A($?B)$>C)$SC(&>D($=E)$=F($TF''<G(%;I(%TJ(&;K'$:L(%UM'$:N'%UN(%9P(&VP'$VQ(%9S',WS(%XU($XV)$YW($ZX($ZY)$[Z)$\092[*$9\092(&]\092*$^]*$_^+$\130^'$:_'%`_-$\127_*$b`.${`.$:a(%caF$ebD$;c'$hc@$;d(%kd5$\128d($pe+$\127e(%<f(%~g(%=h($=i)$}i($>j($|j)$?k($|k($?l)${l($@m)$zm)$An)$yn)$Bo)$xo)$Bp*$wp)$Cq*$vq)$Dr*$ur)$Es+$ss*$Ft+$qt+$Hu+$pu+$Iv,$mv-$Jw.$kw-$Lx/$gx0$NyG$PzC$R{>$U|8$[}-$",
",g$+-d$1.b$5/`$90E$%0_$;1?$21^$+1p$+2<$82]$*2r$*3:$<3\092$)3t$)48$@4[$)4u$)56$.5K$.5[$(5v$(65$,6O$,6Z%(6w%(73$,7Q$+82$+8S$.8x$'91$*9T$-9x%(:0$*:V$+;0$);W$*;yn'</$)<X$(=.$)=Y''>-$)?-$(@,%(AY)(B+%(D*%(E1$1F*$;G)$>GV$+H)$@HT$-I)$-I<$/IR$/J)$*J@$,JP$.K)$'KB$+KO$,LD$*LN$+MF$)MM$*NG$/OH$,PI$*QI$)QT$'RI$(RS%(SH$)TH$(TR$)UG%(UQ$)VP$)WF&(WP$(XO%(ZF$'ZN%([E&(\092N$']M&(^E)'`M&'dE'(hF$'iF%(kG%(mH%(oI$(pI$)qJ$)rK$)sK$*tL$*uM$+vN$+wP$,xQ$-yS$.zT$-{V$+|Y+(\132Z$'\133Z%(\134x&(\135[$(\136[$)\137\092$)\137w%(\138]$)\139]$*\139v$)\140^$*\140u$)\141_$+\141t$)\142`$-\142r$+\143b$:\144c$8\145e$4\146h$/\147m$&"
}
local hourlyIcons={
"<%%*.+&$I+&$.,'$H,'$.-($G-($/.'$:.)$G.'$0/&$8/-$G/&$601$51($@1($42'$B2'$33'$C3'$34&$D4&$25&%E5&%17&)F7&)(9*%K9*%2=&%E=&%3?&$D?&$3@'$C@'$4A'$BA'$5B($@B($6C1$0D&$8D-$GD&$/E'$:E)$GE'$.F($GF($.G'$HG'$.H&$<H%*IH&$",
"3$%(((&$=(&$()'$<)'$(*($;*($)+'$0++$;+'$*,&$.,/$;,&$--)$5-)$,.'$8.'$,/&$9/&$+0&&:0&$:1+$820$$3(%+3%%633$54($C4'$+5&&45'$D5'$46&$F6&$37&%<7'$F7'$,8&$:8)$G8&$,9($29&$99($H9&%,:,$8:'$*;-$9;$$H;+$)<($1<&$I<+$(='$N='$(>&$O>'$'?&&P?&$Q@&)'B%$'C&&(F&$PF&$(G'$OG'$)HL$*IJ$-JE$",
"0*,$/+/$.,($7,($--&$9-'$,.&$:.&$F.'$)/)$;/&%C/,$'0*$C0-$&1*$C1%$J1'$%2'$92,$L2&$%3&$730$M3&$$4&%54)$?4*$M4+$45'$B5($N5+$%6%$36'$D6'$S6&$%7&$37&$E7&$T7&%%8($28&$:8($F8&%&9'$.9*$99)$T9%$+:,$8:&$G:)$S:&$);.$8;%$G;+$R;'$)<'$H<+$R<%$(=&$M='$(>%$N>'$'?&&O?&'(B&$(C'$NC'$)D($LD($*EI$+FG$",
"7$-$5%1$3&*$=&*$2'($A'($1('$C('$0)'$D)&$0*&$E*&$-+($E+'$),,$F,,$(-,$G--$'.'$G..$'/&$O/&$&0&$P0&(%1&'%5'$P5%%&6($'7($(8'$)<C&0CD&(J?&",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$/F%$<F%$IF%$.G'%;G'%HG'%/I%$<I%$II%$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$2D%$>D%$JD%$1E&%=E&%IE&%0G&$<G&$HG&$/H'$;H'$GH'$/I&$;I&$GI&$.J&%:J&%FJ&%.L%$:L%$FL%$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$,D%$1D%$GD%$LD%$-E%$0E%$HE%$KE%$.F&$IF&$+G,$FG,$.H&$:H%$?H%$IH&$-I%$0I%$;I%$>I%$HI%$KI%$,J%$1J%$<J&$GJ%$LJ%$9K,$<L&$;M%$>M%$:N%$?N%$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$;C*$:D*$9E*$8F*$7G/$6H/$5I/$;J'$:K'$:L&$9M%$9N$$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$>D&%,E%$1E%$GE%$LE%$-F%$0F%$=F&%HF%$KF%$.G&$IG&$+H,$<H&$FH,$.I&$;I'$II&$-J%$0J%$;J&$HJ%$KJ%$,K%$1K%$:K&%GK%$LK%$:M%$",
"$.$%%,$*&+$,'*$''1$&'9$&(*$&(2%%(7$*))&&)5$-*5$&*<$'+4%&+=$'+L$&,($',>%&,K$'-'$'-4$%-J$'.&$'.3'&.?A%.E$&.J$&/%$&/D$'0$&&0C$'1C$&22$'3$'%30$)4/$(4L$&5.$'5K$'6.$&6J$'7$%&7-$&7E$&7J$&8-$%84$%8D$'9%$&9,%&93$&9C$':%$':2$&:C$&;&$(;,'%;2'%<'$'=)$%=L$&>K$'?,&&?J$'@E$&@J$&AD$'B-%&BC$'C)%&CC$&D.$&E)$%E.$'F('&F/$(FL$&G0$)GK$'H2$(HJ$'I4'&IE$&IJ$&J)%&JD$'KC$'L*$&L>%&LC$&M+$'M5$&N,$'N5$'N=$'O-$&O6$-P.&%P7$+Q8$)R5$%S.$&S4$&T.$+U/$*V1$%",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$/C%$IC%$-D)$GD)$,E+$FE+$,F%&2F%&FF%&LF%&;G'$:H)$,I+$9I&$>I&$FI+$-J)$9J%%?J%%GJ)$/K%$IK%$9L&$>L&$:M)$;N'$",
"*7$)+3$1,1$5-0$)->$)..$(.A$(/-$'/C$'0,$'0D$'1+$'1E$'2+$&2F$&3*$&3G$&4)%&4G$'5H$&6(%&6I$%7-$+7I%&8($39'$69J%%:'$(:6$(;($$;8$';J(&<9$'=;$&><%&@=%&@J$%AI&&B>-&DH%&FG$&GF$'HF$&IE$&JC$'KB$'L=$+M=$*N=$(O=$&",
"1$&$/%($-&*$,'*$*(($0(&+*)&$)*&$(+&%'-&%'/%$&0&(10&%:1+$22&$820$237$34*$C4'$'5%$45'$D5'$'6&%46&$F6&$37&%<7'$F7'$(8&%:8)$G8&$29&$99($H9&%):/$8:'$);.$9;$$H;+$)<($1<&$I<+$(='$N='$(>&$O>'$'?&&P?&$Q@&)'B%$'C&&(F&$PF&$(G'$OG'$)HL$*IJ$-JE$"
}
local function font(i) return i==1 and C.fonts.small or i==3 and C.fonts.large or C.fonts.medium end
local function width(s,i) return font(i):measure(s) or 9999 end
local function fit(s,i,w)
  if width(s,i)<=w-2 then return s end
  local lo,hi=0,(utf8.len(s) or 1)-1
  local r='…'
  while lo<=hi do
    local mid=(lo+hi)//2
    local v=s:sub(1,utf8.offset(s,mid+1)-1)..'…'
    if width(v,i)<=w-2 then r=v;lo=mid+1 else hi=mid-1 end
  end
  return r
end
local function txt(g,x,y,s,i,w,bold,align,color)
  g:text(x,y,fit(tostring(s),i,w),{font=font(i),color=color or 15,align=align or 'center',valign='middle',bold=bold or false})
end
local function box(g,x,y,w,h,fill,col,r,lw)
  g:rect(x,y,w,h,{fill=fill,color=col or 15,radius=r or 0,line_width=lw or 1})
end
local function shape(g,name,x,y,sx,sy)
  for n,line in ipairs(paths[name]) do
    local pts={}
    for j=1,#line,2 do
      pts[j]=round(x+line[j]*sx);pts[j+1]=round(y+line[j+1]*sy)
    end
    g:polygon(pts,{fill=true,color=n==1 and 15 or 0})
  end
end
local function digits(g,s,x,y,sx,sy,step)
  for i=1,#s do shape(g,'n'..s:sub(i,i),x+(i-1)*step,y,sx,sy) end
end
local function disk(g,x,y,r,w,color)
  g:circle(round(x),round(y),max(1,round(r)),{fill=not w,line_width=w or 1,color=color or 15})
end
local function kind(k)
  if k==0 then return 0 elseif k<=2 then return 1 elseif k==3 then return 2
  elseif k<=48 then return 3 elseif k<=55 then return 4 elseif k<=57 or k==66 or k==67 then return 8
  elseif k<=65 then return 5 elseif k<=77 or k==85 or k==86 then return 6
  elseif k<=82 then return 9 elseif k==95 then return 7 else return 10 end
end
-- All rectangles are relative to the upper left of a native-size bitmap.
local ink={fill=true,color=15,radius=0,line_width=1}
local function icon(g,k,day,x,y,small)
  local id=(day==0 and k<=1) and (12+k) or (1+k)
  local data=(small and hourlyIcons or currentIcons)[id]
  for i=1,#data,4 do
    local a,b,w,h=data:byte(i,i+3)
    g:rect(x+a-35,y+b-35,w-35,h-35,ink)
  end
end
local function arrow(g,deg)
  local a=math.rad(deg+180)
  local c,s=math.cos(a),math.sin(a)
  local p={-2,10,2,10,2,-1,7,-1,0,-11,-7,-1,-2,-1}
  for i=1,#p,2 do
    local x,y=p[i],p[i+1]
    p[i],p[i+1]=round(166+x*c-y*s),round(405+x*s+y*c)
  end
  g:polygon(p,{color=15,fill=true})
end
local function temperature(g,t)
  local a=tostring(math.abs(round(t)))
  local neg=round(t)<0
  local x=round(310-(34*#a+(neg and 31 or 0)+15)/2)
  if neg then box(g,x,324,21,6,true);x=x+31 end
  digits(g,a,x+17,295,.62,.739,34)
  disk(g,x+34*#a+9,296,7,3)
end
local function degrees(t) return num(t,-100,100) and (round(t)..'°') or '—' end
-- Native 6 x 8 oval with two-pixel sides and a two-pixel gap.
-- No dependency on the firmware's small-radius circle outline.
local function minuteZero(g,x)
  g:rect(x+2,442,2,1,ink)
  g:rect(x+1,443,4,1,ink)
  g:rect(x,444,2,4,ink)
  g:rect(x+4,444,2,4,ink)
  g:rect(x+1,448,4,1,ink)
  g:rect(x+2,449,2,1,ink)
end
local function weather(g,w,h)
  local k=w.code and kind(w.code)
  if k then
    icon(g,k,w.day,124,271,false)
    temperature(g,w.temp)
  else
    box(g,293,323,34,5,true)
  end
  txt(g,77,405,k and tr('w'..(k+1)) or '—',1,144,true)
  if num(w.direction,0,360) and w.speed~=0 then arrow(g,w.direction) end
  txt(g,227,405,num(w.speed,0,200) and fmt('%.1f',w.speed)..tr('speed') or '—',1,99)
  local range=k and (degrees(w.hi)..'…'..degrees(w.lo)) or '—'
  local full=k and (tr('temp')..range) or range
  txt(g,375,405,width(full,1)>183 and range or full,1,186)
  g:line(18,430,462,430,{color=15})
  for i=1,6 do
    local x=49+(i-1)*76
    local r=w.rows[i]
    if i==1 then txt(g,x,452,tr('now'),1,75,true)
    else
      txt(g,x-7,452,r and r.hour or fmt('%02d',(h+2*(i-1))%24),1,33)
      minuteZero(g,x+5);minuteZero(g,x+13)
      g:line(x+5,452,x+18,452,{color=15})
    end
    if r then
      icon(g,kind(r.code),r.day,x-26,472,true)
      txt(g,x,534,degrees(r.temp),2,72,true)
    else txt(g,x,504,'—',2,70) end
  end
end
local function dimensions(b)
  if b:sub(1,8)=='\137PNG\r\n\26\n' and #b>=24 then
    local function be32(i) local a,c,d,e=b:byte(i,i+3); return ((a*256+c)*256+d)*256+e end
    return be32(17),be32(21)
  end
  if b:sub(1,2)~='\255\216' then return end
  local p=3
  while p+8<=#b do
    if b:byte(p)~=255 then return end
    while b:byte(p)==255 do p=p+1 end
    local m=b:byte(p); p=p+1
    if not m or m==0xd9 or m==0xda then return end
    if m~=0x01 and not (m>=0xd0 and m<=0xd7) then
      local a,c=b:byte(p,p+1); if not c then return end
      local n=a*256+c; if n<2 or p+n-1>#b then return end
      if (m>=0xc0 and m<=0xc3) or (m>=0xc5 and m<=0xc7) or (m>=0xc9 and m<=0xcb) or (m>=0xcd and m<=0xcf) then
        if n<7 then return end
        local h1,h2,w1,w2=b:byte(p+3,p+6); return w1*256+w2,h1*256+h2
      end
      p=p+n
    end
  end
end
local image,loaded,imageError
local function release()
  if image then pcall(function() image:release() end) end
  image=nil;loaded=nil;imageError=nil
end
local function decode(file)
  local bytes
  if nameOK(file) then
    local n=C.storage:size(file)
    if not n or n>196608 then return end
    bytes=C.storage:read(file)
  end
  if type(bytes)~='string' then return end
  local w,h=dimensions(bytes)
  if not w or w<1 or h<1 or w>1440 or h>1440 or w*h>460800 then return end
  return C.image:decode(bytes,{max_w=w,max_h=h})
end
local function art(g,y)
  if loaded~=S.file then
    release();loaded=S.file
    if S.file=='' then return end
    local ok,v=pcall(decode,S.file)
    if not ok or not v then
      imageError=true
      return
    end
    if ok then image=v end
  end
  if not image then return end
  local w,h=image.width,image.height
  local opt={}
  if S.fit==3 then
    local a,b=min(w,480),min(h,240)
    opt.src={x=(w-a)//2,y=(h-b)//2,w=a,h=b};w,h=a,b
  elseif S.fit==2 then w,h=480,240
  else local f=min(480/w,240/h);w,h=max(1,round(w*f)),max(1,round(h*f)) end
  opt.w=w;opt.h=h
  g:image(image,(480-w)//2,y+(240-h)//2,opt)
end
local function statusRow(g,y,mode,pct)
  local caption=tr('locked')
  if pct and mode==2 then caption=caption..' · '..pct..'%' end
  txt(g,240,y,caption,1,mode==1 and 204 or 430,true)
  if pct and mode==1 then
    txt(g,413,y,pct..'%',1,68,true,'right')
    box(g,423,y-8,33,16,false,15,3,2)
    box(g,458,y-3,3,6,true,15,1)
    if pct>0 then box(g,427,y-4,max(1,round(25*pct/100)),8,true) end
  end
end
local function details(g,w,iso)
  if not S.updated and not S.solar then return end
  local stampText='—'
  if S.updated and cache then
    local hm,dt,previous=date(cache.at)
    stampText=previous==iso and (hm:sub(1,2)..':'..hm:sub(3)) or dt:sub(1,5):gsub('/','.')
  end
  -- Keep full HH:MM and DD.MM strings. Real device digits can exceed the old 53px limit.
  local widest=S.updated and width(stampText,1) or 0
  if S.solar then widest=max(widest,width(w.rise or '—',1),width(w.set or '—',1)) end
  local right=max(454,min(462,398+widest))
  local function value(y,text)
    g:text(right,y,text,{font=font(1),align='right',valign='middle',color=15,bold=false})
  end
  local bottom=340
  local pen={color=15,line_width=2}
  local function line(pts)
    for i=1,#pts,2 do pts[i]=pts[i]-12 end
    g:polyline(pts,pen)
  end
  local function sun(y,up,time)
    value(y,time or '—')
    line({386,y+6,406,y+6})
    line({390,y+6,391,y+3,393,y+1,396,y,399,y+1,401,y+3,402,y+6})
    line({389,y-1,387,y-3});line({403,y-1,405,y-3})
    line({396,y-10,396,y-3})
    line(up and {393,y-7,396,y-10,399,y-7} or {393,y-6,396,y-3,399,y-6})
  end
  if S.updated then
    value(bottom,stampText)
    line({402,337,400,334,397,333,394,333,391,335,390,338,390,341,392,344,395,345,398,345,401,344,402,342})
    line({397,337,402,337,402,332})
    bottom=bottom-22
  end
  if S.solar then
    sun(bottom-22,true,w.rise);sun(bottom,false,w.set)
  end
end
local function face(g)
  g:clear(0)
  local t=epoch()
  local hm,dt,iso,h=date(t)
  local w=forecast(t,iso,h)
  statusRow(g,38,S.battery,battery())
  digits(g,hm:sub(1,2),131,103,1,1,57)
  digits(g,hm:sub(3),289,103,1,1,57)
  disk(g,240,124,6);disk(g,240,160,6)
  -- 1970-01-01 was Thursday. Count local days from Monday.
  local day=(floor(t+offset())//86400+3)%7+1
  dt=dt:gsub('/','.')..' '..tr('day'..day)
  local title=label()..', '..dt
  local size=width(title,2)>414 and 1 or 2
  title=fit(label(),size,410-width(', '..dt,size))..', '..dt
  local px=240-width(title,size)//2-14
  disk(g,px,242,8)
  g:polygon({px-7,245,px,255,px+7,245},{fill=true,color=15})
  disk(g,px,242,3,nil,0)
  txt(g,253,244,title,size,418,true)
  w=w or {rows={}}
  weather(g,w,h)
  details(g,w,iso)
  pcall(art,g,560)
end

local page,focus,buttons,results,files,part,lastMinute,lastKey,lastMS
local perPage=8
local cityPages=(#cities+perPage-1)//perPage
local startX,startY,previewParent
local logPages=1
local function listPage() return page=='cities' or page=='files' end
local function pageCount()
  if page=='files' then return (#files+perPage-1)//perPage end
  if page=='journal' then return logPages end
  return cityPages
end
local function indicators(g)
  local count=pageCount()
  if count<=1 then return end
  local step=min(28,548//(count-1))
  local r=max(2,min(7,(step-3)//2))
  for i=1,count do
    local cy=404+(2*i-count-1)*step//2
    if part==i then disk(g,444,cy,r) else disk(g,444,cy,r,r<5 and 1 or 2) end
  end
end
local function chosenIndex()
  local key=cityID(S.city)
  for i,c in ipairs(cities) do if cityID(c)==key then return i end end
end
local function go(dest)
  if dest=='preview' then previewParent=page end
  if dest=='cities' then
    if page~='results' then part=((chosenIndex() or 1)-1)//perPage+1 end
  elseif dest~='results' then part=1 end
  startX=nil;startY=nil
  page=dest;focus=0;buttons={};notice=nil;redraw()
end
local function flipPage(dir)
  local target=part+dir
  if target<1 or target>pageCount() then return end
  part=target;focus=0;buttons={};redraw()
end
local function back()
  if page=='main' then C:quit()
  elseif page=='preview' then go(previewParent or 'main')
  elseif page=='results' then go('cities')
  elseif page=='files' or page=='fit' then go('art')
  else go('main') end
end
local function button(g,x,y,w,h,fn)
  buttons[#buttons+1]={x=x,y=y,w=w,h=h,fn=fn}
  if focus==#buttons then box(g,x+1,y+1,w-2,h-2,false,15,9,3) end
end
local function action(g,x,y,w,s,fn)
  box(g,x,y,w,56,false,15,11,2)
  txt(g,x+w//2,y+28,s,1,w-8,true,'center',15)
  button(g,x-5,y-5,w+10,66,fn)
end
local function rule(g,y,right) g:line(20,y,right or 460,y,{color=15,line_width=1}) end
local function heading(g,s,detail)
  txt(g,22,38,s,3,436,true,'left')
  if detail then txt(g,22,80,detail,1,438,false,'left') end
  rule(g,detail and 108 or 74)
end
local function row(g,y,h,s,v,fn,selected)
  if selected~=nil then
    disk(g,42,y+h//2,11,2)
    if selected then disk(g,42,y+h//2,6) end
  else
    local mid=y+h//2
    g:polyline({439,mid-7,446,mid,439,mid+7},{line_width=3,color=15})
  end
  local x=selected~=nil and 71 or 26
  -- Keep the page markers outside row hitboxes and focus outlines.
  local besideDots=(page=='cities' and (y==330 or y==404)) or (page=='files' and pageCount()>1)
  local wid=besideDots and 351 or (selected~=nil and 383 or 397)
  txt(g,x,y+h//2-(v and (h==61 and 10 or 13) or 0),s,2,wid,true,'left')
  if v then txt(g,x,y+h//2+(h==61 and 14 or 15),v,1,wid,false,'left') end
  rule(g,y+h,besideDots and (page=='files' or y+h==404) and 422 or nil)
  button(g,14,y,besideDots and 408 or 452,h,fn)
end
local function span(m)
  if m==0 then return tr('manual') end
  if m<60 then return m..tr('minutes') end
  return (m//60)..tr('hours')
end
local function picture() return S.file=='' and tr('noImage') or S.file end
local function mode(i)
  return tr('mode'..i)
end
local function isDefault()
  local ok,yes=pcall(function() return C.lockscreen:is_default() end)
  return ok and yes==true
end
local function setLock()
  local ok,r,why=pcall(function()
    if isDefault() then return C.lockscreen:clear_default() end
    return C.lockscreen:set_default()
  end)
  if not ok or r==false or why then notice=tr('lockError') end
  redraw()
  pcall(function() C:after(1200,function() if active then redraw() end end) end)
end
local function choose(c)
  if cityID(S.city)==cityID(c) and cache then go('main');return end
  if cityID(S.city)~=cityID(c) then cache=nil;lastTry=nil end
  S.city=c;go('main')
  pending=nil
  if save() and S.period~=0 then
    if busy then pending=function() if S.period~=0 then refresh(true) end end
    else refresh(true) end
  end
end
local function search()
  local ctx=C
  local ok,r,why=pcall(function()
    return C.input:text({title=tr('cityName'),text=''},function(_,s)
      if not active or ctx~=C or type(s)~='string' then return end
      local q=s:match('^%s*(.-)%s*$')
      if (utf8.len(q) or 0)<2 or utf8.len(q)>64 or #q>128 then notice=tr('length');redraw();return end
      local enc=q:gsub('[^%w_.%-]',function(v) return fmt('%%%02X',v:byte()) end)
      notice=nil
      local function lookup()
        if page~='cities' then return end
        ask('https://geocoding-api.open-meteo.com/v1/search?count=7&format=json&language='..S.lang..'&name='..enc,function(d)
        if page~='cities' or not d then return end
        results={}
        for _,v in ipairs(d.results or {}) do
          local c=city(v.name,v.name,v.latitude,v.longitude)
          if validCity(c) then
            local region=type(v.admin1)=='string' and (v.admin1..' · ') or ''
            c.detail=region..(v.country_code or '')..fmt('   %.3f, %.3f',c.lat,c.lon)
            results[#results+1]=c
          end
        end
        if #results>0 then go('results') else notice=tr('noCity') end
      end)
      end
      if busy then pending=lookup else lookup() end
    end)
  end)
  if not ok or r==false or why then notice=tr('keyboard');redraw() end
end
local function gallery()
  files={''}
  local ok,list=pcall(function() return C.storage:list() end)
  if ok and type(list)=='table' then
    for _,v in ipairs(list) do
      local n=type(v)=='table' and v.name or v
      if nameOK(n) then files[#files+1]=n end
    end
  end
  table.sort(files)
  go('files')
  part=((find(files,S.file) or 1)-1)//perPage+1
end
local function info()
  if busy then return tr('loading') end
  if notice then
    if cache then
      local hm=date(cache.at)
      return notice..' · '..hm:sub(1,2)..':'..hm:sub(3)
    end
    return notice
  end
  if not cache then return tr('noData') end
  local hm,dt=date(cache.at)
  return tr('updated')..hm:sub(1,2)..':'..hm:sub(3)..' · '..dt:gsub('/','.')
end
local function extraText()
  local s={}
  if S.battery~=3 then s[#s+1]=S.battery==1 and tr('bRight') or tr('bCenter') end
  if S.solar then s[#s+1]=tr('sShort') end
  if S.updated then s[#s+1]=tr('uShort') end
  return #s==0 and tr('nothing') or table.concat(s,' · ')
end
local function toggle(g,y,key,title,top,height)
  local on=S[key]
  txt(g,26,y,title,2,364,true,'left')
  box(g,400,y-14,54,28,on,15,14,2)
  disk(g,on and 440 or 414,y,10,nil,on and 0 or 15)
  button(g,14,top,452,height,function() S[key]=not S[key];save();redraw() end)
end
local function extras(g)
  txt(g,22,40,tr('extra'),3,436,true,'left')
  txt(g,22,99,tr('charge'),2,436,true,'left');rule(g,126)
  local pct=battery() or 72
  for i,s in ipairs({tr('rightCharge'),tr('centerCharge'),tr('hideCharge')}) do
    local y=126+(i-1)*102
    disk(g,42,y+30,11,2)
    if S.battery==i then disk(g,42,y+30,6) end
    txt(g,69,y+30,s,2,385,true,'left')
    statusRow(g,y+70,i,pct);rule(g,y+102)
    button(g,14,y,452,102,function() S.battery=i;save();redraw() end)
  end
  toggle(g,479,'solar',tr('solar'),432,94);rule(g,526)
  toggle(g,574,'updated',tr('lastUpdate'),526,96);rule(g,622)
  txt(g,22,654,notice or tr('autoSave'),1,436,false,'left')
  action(g,220,722,238,tr('preview'),function() go('preview') end)
end
local months={'января','февраля','марта','апреля','мая','июня','июля','августа','сентября','октября','ноября','декабря'}
local function shortDate(d,m)
  if S.lang=='ru' then return d..' '..months[m] end
  if S.lang=='zh' then return m..'月'..d..'日' end
  return fmt('%02d.%02d',d,m)
end
local function interval(n,t)
  local _,m,d=civil(t,offset())
  local _,em,ed=civil(t+(n-1)*86400,offset())
  if n==1 then return tr('today')..', '..shortDate(d,m) end
  if m==em and S.lang=='ru' then return d..'–'..shortDate(ed,em) end
  return shortDate(d,m)..' – '..shortDate(ed,em)
end
local function offline(g)
  heading(g,tr('offline'),tr('rangeQ'))
  local t=epoch()
  for i,n in ipairs({1,3,5,7}) do
    row(g,108+78*(i-1),78,tr('days'..n),interval(n,t),function()
      S.days=n;save();redraw()
    end,S.days==n)
  end
  toggle(g,452,'eco',tr('eco'),420,138)
  local limit=pauses[S.days][5]//60
  local spanText=S.lang=='ru' and limit..(limit==1 and ' часа' or ' часов') or span(limit*60)
  txt(g,26,495,S.eco and tr('firstRetry') or tr('disabledEco'),1,434,false,'left')
  txt(g,26,523,S.eco and fmt(tr('grow'),spanText) or tr('constantRetry'),1,434,false,'left')
  rule(g,558)
  txt(g,26,600,tr('savedForecast'),2,434,true,'left')
  if cache then
    local a=cache.d.hourly.time
    local tail=a[#a]
    if type(tail)=='string' then
      local m,d,hm=tail:match('^%d+%-(%d%d)%-(%d%d)T(%d%d:%d%d)')
      if m then
        local v=' · '..tr('untilTime')..shortDate(tonumber(d),tonumber(m))..', '..hm
        txt(g,26,633,fit(label(),1,430-width(v,1))..v,1,434,false,'left')
      end
    end
  end
  txt(g,26,660,info(),1,434,false,'left')
end
local function journal(g)
  local items=history()
  logPages=max(1,(#items+5)//6)
  part=min(part,logPages)
  txt(g,22,38,tr('journal'),3,340,true,'left')
  txt(g,458,38,part..' / '..logPages,1,92,false,'right')
  local tz=zone(offset()):gsub('^([+-])0','%1'):gsub(':00$','')
  local suffix=' · UTC'..tz
  txt(g,22,80,fit(label(),1,290-width(suffix,1))..suffix,1,294,false,'left')
  local count=tr('count')..' '..#items
  if S.lang=='ru' then
    local n=#items
    local ending=n>=11 and n<=14 and 'записей' or n%10==1 and 'запись' or
      n%10>=2 and n%10<=4 and 'записи' or 'записей'
    count=n..' '..ending
  end
  txt(g,458,80,count,1,140,false,'right')
  rule(g,108)
  local resultsByCode={OK=tr('logOK'),NET_UNAVAILABLE=tr('logNET'),TIMEOUT=tr('logTIME'),DNS_ERROR=tr('logDNS'),
    TLS_ERROR=tr('logTLS'),HTTP_429=tr('logLIMIT'),HTTP_5XX=tr('logSERVER'),INVALID_JSON=tr('logJSON'),
    INVALID_DATA=tr('logDATA'),CACHE_WRITE_ERROR=tr('logSAVE'),INTERRUPTED=tr('logSTOP')}
  if #items==0 then txt(g,240,385,tr('noHistory'),2,420) end
  for i=1,6 do
    local e=items[(part-1)*6+i]
    if not e then break end
    local y=157+(i-1)*98
    local yy,m,d,h,mi=civil(e.started.unix,e.offset)
    txt(g,26,y-14,fmt('%02d:%02d',h,mi),2,115,true,'left')
    txt(g,26,y+15,fmt('%02d.%02d.%04d',d,m,yy),1,115,false,'left')
    local state=e.state=='pending' and tr('loading') or resultsByCode[e.code] or tr('logUNKNOWN')
    if e.code=='OK' then
      disk(g,158,y,14,2)
      g:polyline({151,y,156,y+5,165,y-6},{color=15,line_width=3})
    elseif e.state=='pending' then disk(g,158,y,14,2)
    else
      disk(g,158,y,14);box(g,157,y-8,3,10,true,0);disk(g,158,y+6,2,nil,0)
    end
    local what=e.kind=='manual' and tr('byHand') or e.kind=='retry' and tr('retry') or tr('scheduled')
    if e.id~=cityID(S.city) and type(e.city)=='string' then what=what..' · '..e.city end
    txt(g,188,y-14,state,width(state,2)>218 and 1 or 2,239,true,'left')
    txt(g,188,y+15,what,1,238,false,'left')
    rule(g,y+49,logPages>1 and 423 or nil)
  end
  if logPages>1 then
    for i=1,logPages do
      local y=402+(2*i-logPages-1)*14
      if part==i then disk(g,444,y,7) else disk(g,444,y,7,2) end
    end
  end
end


local function menu(g)
  local function dest(s) return function() go(s) end end
  if page=='preview' then face(g);return end
  g:clear(0)
  if page=='main' then
    icon(g,2,1,23,21,true)
    txt(g,90,44,'Ink Weather',3,232,true,'left')
    rule(g,89)
    row(g,89,61,tr('city'),label(),dest('cities'))
    row(g,150,61,tr('clock'),S.lang=='ru' and S.step==1 and 'Каждую минуту' or span(S.step),dest('step'))
    row(g,211,61,tr('weather'),'Open-Meteo · '..span(S.period),dest('period'))
    row(g,272,61,tr('offline'),S.days==1 and tr('today') or fmt(tr('incl'),tr('days'..S.days)),dest('offline'))
    row(g,333,61,tr('extra'),extraText(),dest('extras'))
    row(g,394,61,tr('picture'),S.file=='' and picture() or picture()..' · '..mode(S.fit),dest('art'))
    row(g,455,61,tr('screen'),isDefault() and tr('disable') or tr('enable'),setLock)
    row(g,516,61,tr('language'),tr('native'),dest('languages'))
    row(g,577,61,tr('journal'),info(),dest('journal'))
    txt(g,240,663,'Open-Meteo · GeoNames · CC BY 4.0',1,456)
    txt(g,240,690,'open-meteo.com   /   v1.1.1',1,450)
    action(g,11,722,146,tr('exit'),back)
    action(g,167,722,146,tr('preview'),dest('preview'))
    action(g,323,722,146,tr('refresh'),function() refresh(true);redraw() end)
    return
  elseif page=='extras' then extras(g)
  elseif page=='offline' then offline(g)
  elseif page=='journal' then journal(g)
  elseif page=='languages' then
    heading(g,tr('language'))
    for i,code in ipairs(langs) do
      row(g,74+(i-1)*78,78,words.native[i],nil,function()
        S.lang=code;go('main');save()
      end,code==S.lang)
    end
  elseif page=='cities' then
    txt(g,22,38,tr('city'),3,340,true,'left')
    txt(g,458,38,part..' / '..cityPages,1,92,false,'right')
    txt(g,22,80,notice or (busy and tr('loading')) or tr('selected')..label(),1,438,false,'left')
    rule(g,108)
    local first=(part-1)*perPage
    for i=1,perPage do
      local c=cities[first+i]
      if not c then break end
      row(g,108+(i-1)*74,74,label(c),'UTC+'..(c.offset//3600),
          function() choose(c) end,cityID(S.city)==cityID(c))
    end
    indicators(g)
    action(g,220,722,238,tr('find'),search)
  elseif page=='results' then
    heading(g,tr('results'),notice or (busy and tr('loading')) or tr('selected')..label())
    for i,c in ipairs(results) do
      row(g,108+(i-1)*83,83,label(c),c.detail,function() choose(c) end,cityID(S.city)==cityID(c))
    end
  elseif page=='period' or page=='step' then
    local met=page=='period'
    heading(g,met and tr('weather') or tr('clock'),
      met and tr('wifi') or tr('timezone'))
    for i,n in ipairs(met and periods or steps) do
      row(g,108+82*(i-1),82,span(n),nil,function()
        if met then S.period=n
        else S.step=n end
        go('main');if save() then refresh(false) end
      end,n==(met and S.period or S.step))
    end
    if not met then
      txt(g,22,575,tr('next1') ,1,444,false,'left')
      txt(g,22,605,tr('next2'),1,444,false,'left')
    end
  elseif page=='art' then
    heading(g,tr('picture'),'480 × 240 px   ·   JPEG / PNG')
    art(g,118)
    if S.file=='' then txt(g,240,235,tr('noImage'),2,420) end
    rule(g,368)
    row(g,368,84,tr('chooseFile'),picture(),gallery)
    row(g,452,84,tr('layout'),mode(S.fit),dest('fit'))
    txt(g,22,574,'XTApps/inkweather/files/',2,440,true,'left')
    txt(g,22,613,tr('filenames'),1,440,false,'left')
    txt(g,22,647,tr('limits'),1,440,false,'left')
    if imageError then txt(g,240,685,tr('fileError'),1,450,true) end
  elseif page=='fit' then
    heading(g,tr('layout'),'480 × 240 px')
    for i=1,3 do
      row(g,108+96*(i-1),96,mode(i),tr('note'..i),function() S.fit=i;go('art');save() end,S.fit==i)
    end
    art(g,420)
  elseif page=='files' then
    txt(g,22,38,tr('files'),3,340,true,'left')
    txt(g,458,38,part..' / '..pageCount(),1,92,false,'right')
    txt(g,22,80,'XTApps/inkweather/files/',1,438,false,'left')
    rule(g,108)
    for i=1,perPage do
      local n=files[(part-1)*perPage+i];if not n then break end
      row(g,108+(i-1)*74,74,n=='' and tr('noImage') or n,nil,function()
        S.file=n;release();go('art');save()
      end,n==S.file)
    end
    indicators(g)
  end
  action(g,22,722,174,tr('back'),back)
end
function on_load(c)
  init(c)
  lastKey=nil;lastMS=nil;lastMinute=epoch()//60
  go('main')
  pcall(function() C:set_tick(5000) end)
  refresh(false)
end
function on_resume(c)
  if not active then on_load(c);return end
  if not busy then init(c);release();refresh(false) end
  redraw()
end
function on_tick(c)
  if not active then return end
  local m=epoch()//60
  if lastMinute~=m then
    lastMinute=m
    refresh(false)
    if page=='preview' or page=='offline' then redraw() end
  end
end
function on_draw(c,g)
  buttons={}
  if not active then return end
  local ok,err=pcall(menu,g)
  if not ok then
    buttons={};g:clear(0)
    txt(g,240,360,tr('displayError'),2,450,true)
    txt(g,240,410,tostring(err),1,450)
    action(g,20,700,440,tr('back'),function() go('main') end)
  end
end
function on_input(c,e)
  if not active then return true end
  if e.type=='key' then
    local k=e.key or e.name
    local phase=e.phase or e.action or e.state
    if phase=='up' or phase=='release' or phase=='released' or e.pressed==false then return true end
    local now=e.time_ms or c.clock:millis()
    if k==lastKey and now>=lastMS and now-lastMS<230 then return true end
    lastKey=k;lastMS=now
    if k=='back' or page=='preview' then back()
    elseif page=='journal' and (k=='left' or k=='right' or k=='up' or k=='down') then
      flipPage((k=='up' or k=='left') and -1 or 1)
    elseif page=='journal' and (k=='ok' or k=='confirm') then back()
    elseif listPage() and (k=='ok' or k=='confirm') then
      if focus==0 then
        local index
        if page=='files' then index=find(files,S.file) else index=chosenIndex() end
        local selected=(index or 0)-(part-1)*perPage
        focus=(selected>=1 and selected<=perPage) and selected or 1
        redraw()
      elseif buttons[focus] then buttons[focus].fn() end
    elseif listPage() and (k=='left' or k=='right' or k=='up' or k=='down') then
      local dir=(k=='up' or k=='left') and -1 or 1
      if focus==0 or k=='left' or k=='right' then flipPage(dir)
      elseif #buttons>0 then focus=(focus-1+dir)%#buttons+1;redraw() end
    elseif k=='ok' and buttons[focus] then buttons[focus].fn()
    elseif #buttons>0 then
      local dir=(k=='up' or k=='left') and -1 or 1
      focus=focus==0 and 1 or ((focus-1+dir)%#buttons+1);redraw()
    end
  elseif e.type=='pointer' or e.type=='touch' then
    if e.phase=='down' then startX=e.x;startY=e.y;return true end
    if e.phase=='cancel' then startX=nil;startY=nil;return true end
    if e.phase and e.phase~='up' then return true end
    local dx=startX and e.x and e.x-startX or 0
    local dy=startY and e.y and e.y-startY or 0
    startX=nil;startY=nil
    if listPage() or page=='journal' then
      if e.gesture=='swipe_up' then flipPage(1);return true end
      if e.gesture=='swipe_down' then flipPage(-1);return true end
      if not e.gesture or e.gesture=='tap' then
        if math.abs(dy)>=48 and math.abs(dy)>math.abs(dx) then
          flipPage(dy<0 and 1 or -1);return true
        end
        if math.abs(dx)>=35 or math.abs(dy)>=35 then return true end
      end
    end
    focus=0
    if e.gesture=='swipe_right' then back()
    elseif e.gesture==nil or e.gesture=='tap' then
      if page=='preview' then back()
      elseif e.x and e.y then
        for _,b in ipairs(buttons) do
          if e.x>=b.x and e.y>=b.y and e.x<b.x+b.w and e.y<b.y+b.h then b.fn();break end
        end
      end
    end
  end
  return true
end
function on_leave() active=false;busy=nil;buttons={};release() end

