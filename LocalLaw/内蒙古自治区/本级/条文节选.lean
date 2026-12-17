import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《内蒙古自治区人民代表大会常务委员会关于加强检察公益诉讼工作的决定》 · 原文第 79 行起
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee98ef1477a54
自治区人民政府财政部门应当保障公益诉讼工作经费。

行为要求。主体为自治区人民政府财政部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8080816ecb2302016ee98ef1477a54

def checkRule
    («主体为自治区人民政府财政部门» : Bool)
    («已确认适用» : Bool)
    («行为_保障公益诉讼工作经费» : Option Bool) : Option Bool :=
  if «主体为自治区人民政府财政部门» && «已确认适用» then
    «行为_保障公益诉讼工作经费»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8080816ecb2302016ee98ef1477a54

/- 《内蒙古自治区人民代表大会常务委员会关于自治区人民政府机构改革涉及自治区地方性法规规定的行政机关职责调整问题的决定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168e4f434bc0da9
一、现行地方性法规规定的行政机关职责和工作，《内蒙古自治区机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5b9688824190168e4f434bc0da9

def checkRule
    («属于方案调整的职责» : Bool)
    («相关法规尚未修改» : Bool)
    («职责尚未调整到位» : Bool) : Bool :=
  «属于方案调整的职责» && «相关法规尚未修改» && «职责尚未调整到位»

theorem checks :
    checkRule true true true = true ∧
    checkRule false true true = false ∧
    checkRule true false true = false ∧
    checkRule true true false = false := by decide

end LocalLaw.Excerpts.V2c90e5b9688824190168e4f434bc0da9
