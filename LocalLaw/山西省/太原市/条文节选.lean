import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《太原市城市更新条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c38ea9973fe9
本市行政区域内的城市更新活动及其监督管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181a1440bbc01a1c38ea9973fe9

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_城市更新活动及其监督管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_城市更新活动及其监督管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181a1440bbc01a1c38ea9973fe9

/- 《太原市旅游条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc14d0f266643
本市行政区域内旅游规划与建设、旅游资源保护与开发利用、旅游促进与发展、旅游宣传、经营与服务、旅游安全与监督管理以及其他相关活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817d99878a017dc14d0f266643

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_旅游规划与建设、旅游资源保护与开发利用、旅游促进与发展、旅游宣传、经营与服务、旅游安全与监督管理以及其他相关活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_旅游规划与建设、旅游资源保护与开发利用、旅游促进与发展、旅游宣传、经营与服务、旅游安全与监督管理以及其他相关活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817d99878a017dc14d0f266643

/- 《太原市生态环境保护条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a258ef1565
在本市行政区域内从事生态环境保护及其监督管理活动适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181a1440bbc01a180a258ef1565

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事生态环境保护及其监督管理活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_从事生态环境保护及其监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181a1440bbc01a180a258ef1565

/- 《太原市餐厨废弃物管理条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809a976615dd
本市建成区范围内餐厨废弃物的产生、收集、运输、处理、利用以及相关监督管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181a1440cda01a1809a976615dd

def checkRule
    («属于本市建成区范围内所指地域» : Bool)
    («属于所列对象或事项_餐厨废弃物的产生、收集、运输、处理、利用以及相关监督管理活动» : Bool) : Bool :=
  «属于本市建成区范围内所指地域» && «属于所列对象或事项_餐厨废弃物的产生、收集、运输、处理、利用以及相关监督管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181a1440cda01a1809a976615dd
