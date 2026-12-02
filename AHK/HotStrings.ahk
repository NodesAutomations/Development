#Requires AutoHotkey v2.0
#SingleInstance Force

;Company
:o:nds::Nodes Automations

;Git
:o:gct::git clone https://github.com/NodesAutomations/Template_
:o:gcvba::git clone https://github.com/NodesAutomations/Template_VBA

;Bookmarks
:o:yurl::https://www.youtube.com/NodesAutomations
:o:nurl::https://www.nodesautomations.com

;Emails
:o:neml::vivek@nodesautomations.com
:o:heml::vkp.unique@hotmail.com
:o:oeml::vivek_patel@outlook.com
:o:geml::vkp.unique@gmail.com

;Symbols
:o:$ru::{U+20B9}
:o:$deg::{U+00B0}
:o:$2sup::{U+00B2}
:o:$3sup::{U+00B3}

;Emojis
:o:esmile::🙂
:o:esad::😢
:o:ecry::😭
:o:elol::😂
:o:ethink::🤔
:o:eparty::🥳
:o:ewink::😉
:o:elove::❤️
:o:efire::🔥
:o:ethumbs::👍
:o:ethumbsup::👍
:o:ethumbsdown::👎
:o:eshrug::🤷‍♂️

;Date
:o:ddmmyy::{
    SendInput FormatTime(, "dd-MM-yy")
}

;Date
:o:yyyymmdd::{
    SendInput FormatTime(, "yyyy-MM-dd")
}
