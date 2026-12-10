local langs = {}
langs.ja_jp = {
    error = "§cエラー§r",
    error_detail = "§cエラーが発生しました。§r",
    command = {
        not_enough_args = "引数が足りません。",
        time = "現在の時間は\n%04d§7年 §r%02d§7月 §r%02d§7日 §r\n%02d§7時 §r%02d§7分 §r%02d§7.%03d秒 §rです。",
    },
}

langs.en_us = {
    error = "§cError§r",
    error_detail = "§cAn error occurred.§r",
    command = {
        not_enough_args = "Not enough arguments.",
        time =
        "The current time is \n%04d§7 year §r%02d§7 month §r%02d§7 day §r\n%02d§7 hour §r%02d§7 minute §r%02d§7.%03d second §r.",
    },
}

local i = {}
local def = nil
function i.get(lang)
    if lang == nil then
        return langs[def or client.getActiveLang()]
    end
    if lang ~= nil then
        return langs[lang]
    end
end

function i.setDefaultLang(lang)
    def = lang
end

return i
