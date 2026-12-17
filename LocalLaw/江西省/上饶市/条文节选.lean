import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《上饶市农村居民住房建设管理条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a10984c0983
本市行政区域内集体所有土地上农村居民新建、改建、扩建住房及其管理和监督，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5bb64fa831301657a10984c0983

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_集体所有土地上农村居民新建、改建、扩建住房及其管理和监督» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_集体所有土地上农村居民新建、改建、扩建住房及其管理和监督»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb64fa831301657a10984c0983

/- 《上饶市大坳水库饮用水水源保护条例》 · 原文第 93 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016879f5761a1668
任何单位和个人不得擅自移动、占用、损毁地理界标、警示标志、隔离防护和视频监控设施以及饮用水水源保护宣传牌。

禁止。主体为任何单位和个人。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba681ce0d4016879f5761a1668

def checkRule
    («主体为任何单位和个人» : Bool)
    («已确认适用» : Bool)
    («行为_擅自移动、占用、损毁地理界标、警示标志、隔离防护和视频监控设施以及饮用水水源保护宣传牌» : Option Bool) : Option Bool :=
  if «主体为任何单位和个人» && «已确认适用» then
    «行为_擅自移动、占用、损毁地理界标、警示标志、隔离防护和视频监控设施以及饮用水水源保护宣传牌».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba681ce0d4016879f5761a1668
