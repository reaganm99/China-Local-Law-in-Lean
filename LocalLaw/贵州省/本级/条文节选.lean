import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《贵州省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c55e9fdc2f6b
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167c55e9fdc2f6b

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167c55e9fdc2f6b

/- 《贵州省人民代表大会常务委员会关于省人民政府机构改革涉及省地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169a2fdc3126a8d
一、省现行有效地方性法规规定的行政机关职责和工作，《贵州省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关法规尚未修改之前，调整适用有关法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb692e81550169a2fdc3126a8d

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

end LocalLaw.Excerpts.V2c90e5bb692e81550169a2fdc3126a8d

/- 《贵州省人民代表大会常务委员会关于贵州省政府规章设定罚款限额的规定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c641bc2c6738
非经营活动中的违法行为设定罚款不得超过1000元

非经营活动罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff8081818364da140183c641bc2c6738

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 1000)

theorem checks :
    checkRule 999 = true ∧
    checkRule 1000 = true ∧
    checkRule 1001 = false := by decide

end LocalLaw.Excerpts.Vff8081818364da140183c641bc2c6738

/- 《贵州省人民代表大会常务委员会关于贵州省耕地占用税适用税额的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d140e1e79581c
我省适用税额的平均水平不得低于每平方米20元

全省适用税额平均水平下限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016d140e1e79581c

def checkRule
    («每平方米平均税额分» : Nat) : Bool :=
  decide («每平方米平均税额分» ≥ 2000)

theorem checks :
    checkRule 1999 = false ∧
    checkRule 2000 = true ∧
    checkRule 2001 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016d140e1e79581c

/- 《贵州省劳动保障监察条例》 · 原文第 194 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c2830899
人力资源和社会保障行政部门应当逐步推行劳动用工网络备案方式。

行为要求。主体为人力资源和社会保障行政部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016127c7c2830899

def checkRule
    («主体为人力资源和社会保障行政部门» : Bool)
    («已确认适用» : Bool)
    («行为_逐步推行劳动用工网络备案方式» : Option Bool) : Option Bool :=
  if «主体为人力资源和社会保障行政部门» && «已确认适用» then
    «行为_逐步推行劳动用工网络备案方式»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016127c7c2830899

/- 《贵州省地方金融监督管理条例》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee4b64677ecb
本省行政区域内地方金融组织及其经营活动、监督管理、地方金融风险防范处置工作,适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817e9b2546017eee4b64677ecb

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_地方金融组织及其经营活动、监督管理、地方金融风险防范处置工作,» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_地方金融组织及其经营活动、监督管理、地方金融风险防范处置工作,»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817e9b2546017eee4b64677ecb

/- 《贵州省铁路安全管理条例》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f07940a4101a9
本省行政区域内与铁路安全管理相关的活动,适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff8081817f072383017f07940a4101a9

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_与铁路安全管理相关的活动,» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_与铁路安全管理相关的活动,»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff8081817f072383017f07940a4101a9
