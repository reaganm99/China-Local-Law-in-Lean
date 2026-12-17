import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《江西省乡村振兴促进条例》 · 原文第 64 行起
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc79a1aec0629
村民委员会应当在乡镇人民政府的指导下，组织、动员村民参与乡村振兴工作。

行为要求。主体为村民委员会。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817dc68bb1017dc79a1aec0629

def checkRule
    («主体为村民委员会» : Bool)
    («已确认适用» : Bool)
    («行为_在乡镇人民政府的指导下，组织、动员村民参与乡村振兴工作» : Option Bool) : Option Bool :=
  if «主体为村民委员会» && «已确认适用» then
    «行为_在乡镇人民政府的指导下，组织、动员村民参与乡村振兴工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817dc68bb1017dc79a1aec0629

/- 《江西省促进革命老区振兴发展条例》 · 原文第 47 行起
https://flk.npc.gov.cn/detail?id=ff80818188321ae101888fb5bf940cd1
本条例适用于本省行政区域内促进革命老区振兴发展的有关活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818188321ae101888fb5bf940cd1

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_促进革命老区振兴发展的有关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_促进革命老区振兴发展的有关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818188321ae101888fb5bf940cd1

/- 《江西省养老服务条例》 · 原文第 51 行起
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d69c4afbd421e
本省行政区域内的养老服务以及相关扶持保障、监督管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817d5567ce017d69c4afbd421e

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_养老服务以及相关扶持保障、监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_养老服务以及相关扶持保障、监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817d5567ce017d69c4afbd421e

/- 《江西省地方金融监督管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac6f57192aa2
在本省行政区域内对地方金融组织及其活动的监督管理、金融风险防范与处置，以及地方金融服务与发展，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80808175265dd40176ac6f57192aa2

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_对地方金融组织及其活动的监督管理、金融风险防范与处置，以及地方金融服务与发展» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_对地方金融组织及其活动的监督管理、金融风险防范与处置，以及地方金融服务与发展»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80808175265dd40176ac6f57192aa2

/- 《江西省山茶油发展条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185041622fb764f
本省行政区域内的油茶培育种植、生产经营、产业发展和管理服务等相关活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181842c261c0185041622fb764f

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_油茶培育种植、生产经营、产业发展和管理服务等相关活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_油茶培育种植、生产经营、产业发展和管理服务等相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181842c261c0185041622fb764f

/- 《江西省工会劳动法律监督条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f59548b02599
本省行政区域内的工会劳动法律监督，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5b96214c5010162f59548b02599

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_工会劳动法律监督» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_工会劳动法律监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b96214c5010162f59548b02599

/- 《江西省矿山生态修复与利用条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff808181844232f701851f598f5a603c
本省行政区域内矿山生态修复与修复后资源利用及其监督管理等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181844232f701851f598f5a603c

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_矿山生态修复与修复后资源利用及其监督管理等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_矿山生态修复与修复后资源利用及其监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181844232f701851f598f5a603c

/- 《江西省社会信用条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa524ae3928
本省行政区域内社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业发展以及社会信用环境建设适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e00906b017e0fa524ae3928

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业发展以及社会信用环境建设» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、信用服务行业发展以及社会信用环境建设»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e00906b017e0fa524ae3928

/- 《江西省铁路安全管理条例》 · 原文第 44 行起
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f43984e1d17d4
本省行政区域内铁路安全管理活动适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817f3b2e8d017f43984e1d17d4

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_铁路安全管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_铁路安全管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817f3b2e8d017f43984e1d17d4

/- 《江西省革命文物保护条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fc2077d39b2
本条例适用于本省行政区域内革命文物的调查认定、保护管理、以革命文物为载体的红色资源传承运用以及相关工作。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e00906b017e0fc2077d39b2

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_革命文物的调查认定、保护管理、以革命文物为载体的红色资源传承运用以及相关工作» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_革命文物的调查认定、保护管理、以革命文物为载体的红色资源传承运用以及相关工作»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e00906b017e0fc2077d39b2
