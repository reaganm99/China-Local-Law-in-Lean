import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《中国（北京）自由贸易试验区条例》 · 原文第 76 行起
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501801b5c531c1120
市人民政府及其有关部门应当按照简政放权、高效便捷的原则，向片区所在区人民政府及其有关部门或者区域管理机构下放行政管理权限和公共服务职能。

行为要求。主体为市人民政府及其有关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff8081817fd9862501801b5c531c1120

def checkRule
    («主体为市人民政府及其有关部门» : Bool)
    («已确认适用» : Bool)
    («行为_按照简政放权、高效便捷的原则，向片区所在区人民政府及其有关部门或者区域管理机构下放行政管理权限和公共服务职能» : Option Bool) : Option Bool :=
  if «主体为市人民政府及其有关部门» && «已确认适用» then
    «行为_按照简政放权、高效便捷的原则，向片区所在区人民政府及其有关部门或者区域管理机构下放行政管理权限和公共服务职能»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff8081817fd9862501801b5c531c1120

/- 《关于议案的若干暂行规定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287672d4345e
一个代表团或者市人民代表大会代表10人以上联名，可以向北京市人民代表大会提出属于市人民代表大会职权范围内的议案，

代表联名提出议案的人数门槛。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161287672d4345e

def checkRule
    («联名代表人数» : Nat) : Bool :=
  decide («联名代表人数» ≥ 10)

theorem checks :
    checkRule 9 = false ∧
    checkRule 10 = true ∧
    checkRule 11 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161287672d4345e

/- 《北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定》 · 原文第 33 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cfd5c7026
本决定自2018年1月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282cfd5c7026

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20180101)

theorem checks :
    checkRule 20171231 = false ∧
    checkRule 20180101 = true ∧
    checkRule 20180102 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282cfd5c7026

/- 《北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定》 · 原文第 28 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998dd3d266823
北京市第十五届人民代表大会第二次会议于2019年1月18日召开。

第二次会议召开日期。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.V2c90e5ba692e7f82016998dd3d266823

def checkRule
    («日期年月日» : Nat) : Bool :=
  decide («日期年月日» = 20190118)

theorem checks :
    checkRule 20190117 = false ∧
    checkRule 20190118 = true ∧
    checkRule 20190119 = false := by decide

end LocalLaw.Excerpts.V2c90e5ba692e7f82016998dd3d266823

/- 《北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定》 · 原文第 35 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cf65c9d205499
本决定自2019年9月1日起施行。

原文所列起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016cf65c9d205499

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20190901)

theorem checks :
    checkRule 20190831 = false ∧
    checkRule 20190901 = true ∧
    checkRule 20190902 = true := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016cf65c9d205499

/- 《北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999d692a36933
一、现行地方性法规规定的行政机关职责和工作，《北京市机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb692e8155016999d692a36933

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

end LocalLaw.Excerpts.V2c90e5bb692e8155016999d692a36933

/- 《北京市反食品浪费规定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9f347f902e2
本规定适用于本市行政区域内反食品浪费及相关的宣传教育、监督管理等活动。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff80818179f5d2480179f9f347f902e2

def checkRule
    («属于本市行政区域内所指地域» : Bool)
    («属于所列对象或事项_反食品浪费及相关的宣传教育、监督管理等活动» : Bool) : Bool :=
  «属于本市行政区域内所指地域» && «属于所列对象或事项_反食品浪费及相关的宣传教育、监督管理等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff80818179f5d2480179f9f347f902e2
