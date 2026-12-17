import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《淮南市保护和发展花鼓灯艺术条例》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d730791627
本市行政区域内保护和发展花鼓灯艺术的活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127d730791627

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_保护和发展花鼓灯艺术的活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_保护和发展花鼓灯艺术的活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127d730791627

/- 《淮南市各级人民代表大会常务委员会讨论、决定重大事项的规定》 · 原文第 125 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1aeed20a0
其他机关不得擅自作出决定。

禁止。主体为其他机关。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e1aeed20a0

def checkRule
    («主体为其他机关» : Bool)
    («已确认适用» : Bool)
    («行为_擅自作出决定» : Option Bool) : Option Bool :=
  if «主体为其他机关» && «已确认适用» then
    «行为_擅自作出决定».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e1aeed20a0

/- 《淮南市财政监督条例》 · 原文第 37 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e82fda2768
财政部门应当定期向本级人民政府和上一级人民政府财政部门报告财政监督工作情况。

行为要求。主体为财政部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127e82fda2768

def checkRule
    («主体为财政部门» : Bool)
    («已确认适用» : Bool)
    («行为_定期向本级人民政府和上一级人民政府财政部门报告财政监督工作情况» : Option Bool) : Option Bool :=
  if «主体为财政部门» && «已确认适用» then
    «行为_定期向本级人民政府和上一级人民政府财政部门报告财政监督工作情况»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127e82fda2768

/- 《淮南市采煤塌陷地治理条例》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed01c6fb92cfa
本条例适用于在本市行政区域内从事煤炭开采、采煤塌陷地治理以及监督管理的活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816ecb2302016ed01c6fb92cfa

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_从事煤炭开采、采煤塌陷地治理以及监督管理的活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_从事煤炭开采、采煤塌陷地治理以及监督管理的活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816ecb2302016ed01c6fb92cfa

/- 《淮南市防御雷电灾害条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed03251742feb
本条例适用于本市行政区域内防御雷电灾害的活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8080816ecb2302016ed03251742feb

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_防御雷电灾害的活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_防御雷电灾害的活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8080816ecb2302016ed03251742feb
