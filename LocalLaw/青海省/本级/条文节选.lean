import Std

/- 本文件按归档版本和原文位置选译。每段只检验注明的条件，未列要素须另核。
原文省略空白和排版标记。布尔输入均由调用者按原文核实，日期输入为有效公历日期。
检查结果不判断整部法规的效力或个案法律后果。
-/

/- 《青海省人大及其常委会依法开展质询工作的实施意见(试行）》 · 原文第 85 行起
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016680036ab7055e
相关专门委员会和常委会工作委员会要认真分析研究质询案的社会影响和效果，并就质询案提出的问题、处理意见等情况，及时与提出质询案的代表或者常委会组成人员及受质询机关沟通协调。

工作要求。主体为相关专门委员会和常委会工作委员会。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V2c90e5ba65c68cf7016680036ab7055e

def checkRule
    («主体为相关专门委员会和常委会工作委员会» : Bool)
    («已确认适用» : Bool)
    («行为_认真分析研究质询案的社会影响和效果，并就质询案提出的问题、处理意见等情况，及时与提出质询案的代表或者常委会组成人员及受质询机关沟通协调» : Option Bool) : Option Bool :=
  if «主体为相关专门委员会和常委会工作委员会» && «已确认适用» then
    «行为_认真分析研究质询案的社会影响和效果，并就质询案提出的问题、处理意见等情况，及时与提出质询案的代表或者常委会组成人员及受质询机关沟通协调»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V2c90e5ba65c68cf7016680036ab7055e

/- 《青海省人民代表大会常务委员会关于全面加强人民法院执行工作的决定》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128255bfe67ba
各级人民政府要加大对人民法院执行工作的支持，改善执行工作环境和条件；

工作要求。主体为各级人民政府。仅核对“要”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.V4028abcc61277793016128255bfe67ba

def checkRule
    («主体为各级人民政府» : Bool)
    («已确认适用» : Bool)
    («行为_加大对人民法院执行工作的支持，改善执行工作环境和条件» : Option Bool) : Option Bool :=
  if «主体为各级人民政府» && «已确认适用» then
    «行为_加大对人民法院执行工作的支持，改善执行工作环境和条件»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.V4028abcc61277793016128255bfe67ba

/- 《青海省人民代表大会常务委员会关于省人民政府机构改革涉及省级地方性法规规定的行政机关职责调整问题的决定》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a43610c20016f
一、省级地方性法规规定的行政机关职责和工作，《青海省机构改革方案》确定由组建后的行政机关或者划入职责的行政机关承担的，在有关地方性法规规定尚未修改之前，调整适用有关地方性法规规定，由组建后的行政机关或者划入职责的行政机关承担；相关职责尚未调整到位之前，由原承担该职责和工作的行政机关继续承担。

原机关继续承担职责。只判断机构改革过渡期间原机关继续承担职责的分支。
-/
namespace LocalLaw.Excerpts.V2c90e5b96a292396016a43610c20016f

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

end LocalLaw.Excerpts.V2c90e5b96a292396016a43610c20016f

/- 《青海省供用电条例》 · 原文第 27 行起
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410522e3b5c3a
县级以上人民政府公安机关应当依法查处危害供用电安全、破坏盗窃电力设施和窃电的案件；

行为要求。主体为县级以上人民政府公安机关。仅核对“应当”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081736ba742017410522e3b5c3a

def checkRule
    («主体为县级以上人民政府公安机关» : Bool)
    («已确认适用» : Bool)
    («行为_依法查处危害供用电安全、破坏盗窃电力设施和窃电的案件» : Option Bool) : Option Bool :=
  if «主体为县级以上人民政府公安机关» && «已确认适用» then
    «行为_依法查处危害供用电安全、破坏盗窃电力设施和窃电的案件»
  else none

theorem checks :
    checkRule true true (some true) = some true ∧
    checkRule true true (some false) = some false ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081736ba742017410522e3b5c3a

/- 《青海省农村公路条例》 · 原文第 45 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df76298f422c
本省行政区域内农村公路的规划、建设、养护、运营和管理，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167df76298f422c

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_农村公路的规划、建设、养护、运营和管理» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_农村公路的规划、建设、养护、运营和管理»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167df76298f422c

/- 《青海省农民专业合作社条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584dbda65100f
本省行政区域内农民专业合作社的设立、运行、管理、扶持、服务等活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.Vff808181857bc62f018584dbda65100f

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_农民专业合作社的设立、运行、管理、扶持、服务等活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_农民专业合作社的设立、运行、管理、扶持、服务等活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.Vff808181857bc62f018584dbda65100f

/- 《青海省外国人登山管理条例》 · 原文第 25 行起
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174102cfd945e0b
没有资质的单位不得接待外国人进行登山活动。

禁止。主体为没有资质的单位。仅核对“不得”的方向。行为按整段输入。主体不符、适用性不明或缺少事实时返回 none。
-/
namespace LocalLaw.Excerpts.Vff808081736bb19d0174102cfd945e0b

def checkRule
    («主体为没有资质的单位» : Bool)
    («已确认适用» : Bool)
    («行为_接待外国人进行登山活动» : Option Bool) : Option Bool :=
  if «主体为没有资质的单位» && «已确认适用» then
    «行为_接待外国人进行登山活动».map Bool.not
  else none

theorem checks :
    checkRule true true (some true) = some false ∧
    checkRule true true (some false) = some true ∧
    checkRule true true none = none ∧
    checkRule false true (some true) = none ∧
    checkRule true false (some false) = none := by decide

end LocalLaw.Excerpts.Vff808081736bb19d0174102cfd945e0b

/- 《青海省征兵工作条例》 · 原文第 24 行起
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f3a9b1e6d
本条例适用于本省行政区域内的农村、牧区、城镇的基层群众组织和机关、团体、企业事业单位及公民。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V4028abcc612777930161285f3a9b1e6d

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_农村、牧区、城镇的基层群众组织和机关、团体、企业事业单位及公民» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_农村、牧区、城镇的基层群众组织和机关、团体、企业事业单位及公民»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V4028abcc612777930161285f3a9b1e6d

/- 《青海省燃气管理条例》 · 原文第 43 行起
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df6eb97a41b0
本省行政区域内燃气规划建设、经营服务与使用、设施保护、安全监督以及相关管理活动，适用本条例。

适用范围。只判断节选中的地域和事项或对象是否同时符合。
-/
namespace LocalLaw.Excerpts.V2c90e5bb65c68cfd0167df6eb97a41b0

def checkRule
    («属于本省行政区域内所指地域» : Bool)
    («属于所列对象或事项_燃气规划建设、经营服务与使用、设施保护、安全监督以及相关管理活动» : Bool) : Bool :=
  «属于本省行政区域内所指地域» && «属于所列对象或事项_燃气规划建设、经营服务与使用、设施保护、安全监督以及相关管理活动»

theorem checks :
    checkRule true true = true ∧
    checkRule false true = false ∧
    checkRule true false = false := by decide

end LocalLaw.Excerpts.V2c90e5bb65c68cfd0167df6eb97a41b0
