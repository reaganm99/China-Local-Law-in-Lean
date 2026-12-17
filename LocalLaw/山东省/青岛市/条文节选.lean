import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《青岛市森林公园管理条例》 · 原文第 49 行起
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfd4162a5d19
本市行政区域内森林公园的登记命名、规划与建设、资源保护、利用与管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816eb1afb8016ebfd4162a5d19

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_森林公园的登记命名、规划与建设、资源保护、利用与管理» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_森林公园的登记命名、规划与建设、资源保护、利用与管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816eb1afb8016ebfd4162a5d19

/- 《青岛市海上交通安全条例》 · 原文第 316 行起
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848dd7807e0
海上搜救指挥机构应当制定海上搜救、防污染等应急预案，报市人民政府批准后实施。

行为要求。主体为海上搜救指挥机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc6127779301612848dd7807e0

def checkRule
    («主体为海上搜救指挥机构» : Bool)
    («已确认适用» : Bool)
    («行为_制定海上搜救、防污染等应急预案，报市人民政府批准后实施» : Option Bool) : Option Bool :=
  if «主体为海上搜救指挥机构» && «已确认适用» then
    «行为_制定海上搜救、防污染等应急预案，报市人民政府批准后实施»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc6127779301612848dd7807e0
