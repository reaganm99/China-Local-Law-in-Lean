import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《上海市人民代表大会常务委员会关于促进和保障崇明世界级生态岛建设的决定》 · 原文第 31 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab17a6da0
市人民政府各相关部门应当根据各自职责，深化完善实施机制，积极推进崇明生态岛建设工作。

行为要求。主体为市人民政府各相关部门。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161282ab17a6da0

def checkRule
    («主体为市人民政府各相关部门» : Bool)
    («已确认适用» : Bool)
    («行为_根据各自职责，深化完善实施机制，积极推进崇明生态岛建设工作» : Option Bool) : Option Bool :=
  if «主体为市人民政府各相关部门» && «已确认适用» then
    «行为_根据各自职责，深化完善实施机制，积极推进崇明生态岛建设工作»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc612777930161282ab17a6da0

/- 《上海市人民代表大会常务委员会关于促进和保障浦东新区改革开放再出发实现新时代高质量发展的决定》 · 原文第 41 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6713c8e86041
市人民代表大会常务委员会有关工作机构应当就促进和保障浦东新区改革开放再出发，实现新时代高质量发展的法治保障需求，与全国人民代表大会常务委员会有关工作机构、浦东新区人民代表大会及其常务委员会有关工作机构，建立沟通联系机制。

行为要求。主体为市人民代表大会常务委员会有关工作机构。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba6a291d8f016d6713c8e86041

def checkRule
    («主体为市人民代表大会常务委员会有关工作机构» : Bool)
    («已确认适用» : Bool)
    («行为_就促进和保障浦东新区改革开放再出发，实现新时代高质量发展的法治保障需求，与全国人民代表大会常务委员会有关工作机构、浦东新区人民代表大会及其常务委员会有关工作机构，建立沟通联系机制» : Option Bool) : Option Bool :=
  if «主体为市人民代表大会常务委员会有关工作机构» && «已确认适用» then
    «行为_就促进和保障浦东新区改革开放再出发，实现新时代高质量发展的法治保障需求，与全国人民代表大会常务委员会有关工作机构、浦东新区人民代表大会及其常务委员会有关工作机构，建立沟通联系机制»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba6a291d8f016d6713c8e86041

/- 《上海市人民代表大会常务委员会关于加强新时代检察机关法律监督工作的决定》 · 原文第 30 行起
https://flk.npc.gov.cn/detail?id=ff808181927f0931019319defb3d31b0
检察机关应当依法纠正有案不立、违法立案等违法行为；

行为要求。主体为检察机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808181927f0931019319defb3d31b0

def checkRule
    («主体为检察机关» : Bool)
    («已确认适用» : Bool)
    («行为_依法纠正有案不立、违法立案等违法行为» : Option Bool) : Option Bool :=
  if «主体为检察机关» && «已确认适用» then
    «行为_依法纠正有案不立、违法立案等违法行为»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808181927f0931019319defb3d31b0

/- 《上海市人民代表大会常务委员会关于加强本市基础通信管线管理的决定》 · 原文第 42 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb1e61b01
七、本决定自2000年8月1日起施行。

决定的起始日期。仅比较原文所列日期。输入为有效公历日期 YYYYMMDD。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161285bb1e61b01

def checkRule
    («查询日期» : Nat) : Bool :=
  decide («查询日期» ≥ 20000801)

theorem checks :
    checkRule 20000731 = false ∧
    checkRule 20000801 = true ∧
    checkRule 20000802 = true := by decide

end LocalLaw.Excerpts.V4028abcc612777930161285bb1e61b01

/- 《上海市人民代表大会常务委员会关于市人民政府制定规章设定行政处罚罚款限额的规定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d784f2026152d
一、对违反行政管理秩序的行为设定罚款的限额为三十万元。

通常的罚款设定上限。仅核对此处的数值和单位，适用情形另核。
-/
namespace LocalLaw.Excerpts.Vff8081818d736dae018d784f2026152d

def checkRule
    («拟设罚款元» : Nat) : Bool :=
  decide («拟设罚款元» ≤ 300000)

theorem checks :
    checkRule 299999 = true ∧
    checkRule 300000 = true ∧
    checkRule 300001 = false := by decide

end LocalLaw.Excerpts.Vff8081818d736dae018d784f2026152d

/- 《上海市人民代表大会常务委员会关于支持和保障长三角地区更高质量一体化发展的决定》 · 原文第 53 行起
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190169039ce23014aa
市人民政府应当根据实际，将长三角地区一体化发展重点合作事项纳入年度工作重点和政府目标管理系统。

行为要求。主体为市人民政府。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5b9688824190169039ce23014aa

def checkRule
    («主体为市人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_根据实际，将长三角地区一体化发展重点合作事项纳入年度工作重点和政府目标管理系统» : Option Bool) : Option Bool :=
  if «主体为市人民政府» && «已确认适用» then
    «行为_根据实际，将长三角地区一体化发展重点合作事项纳入年度工作重点和政府目标管理系统»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5b9688824190169039ce23014aa

/- 《上海市人民代表大会常务委员会关于本市机构改革涉及地方性法规规定的行政机关职责调整问题的决定》 · 原文第 29 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb6888227301690397be2014d9
一、现行地方性法规规定的行政机关职责和工作，《上海市机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5bb6888227301690397be2014d9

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

end LocalLaw.Excerpts.V2c90e5bb6888227301690397be2014d9
