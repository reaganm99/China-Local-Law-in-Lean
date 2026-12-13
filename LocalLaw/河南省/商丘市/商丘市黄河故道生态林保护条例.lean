import Std

/- 《商丘市黄河故道生态林保护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市黄河故道生态林保护条例»

/- 原文
第二条　本市行政区域内黄河故道生态林的规划、建设、保护、管理和合理利用等活动，适用本条例。
本条例所称黄河故道生态林，是指位于本市行政区域内黄河故道沿线，以发挥生态防护、防风固沙、水源涵养、生物多样性保护等功能为主的森林、林木和林地，主要包括国有商丘市民权林场、国有商丘梁园林场和国有虞城林场等国有林场及其他生态林。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 第一款条例适用范围。本市行政区域内黄河故道生态林的规划、建设、保护、管理和合理利用等活动适用条例 -/
def forestRegulationScope (coveredForestActivity inCity : Bool) : Bool :=
  coveredForestActivity && inCity
theorem forestRegulationScopeRequiresSecond (coveredForestActivity inCity : Bool)
    (h : forestRegulationScope coveredForestActivity inCity = true) : inCity = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestRegulationScope true true = true := by decide
example : forestRegulationScope true false = false := by decide

/- 原文
第七条　黄河故道生态林建设坚持适地适树，以高大乔木、乡土树种为主，提高混交林占比，提升森林质量。
-/

/- 生态林建设中的适地适树和混交林比例。生态林建设坚持适地适树并提高混交林占比 -/
def forestConstructionPrinciples (siteTreeMatch mixedForestShareImproved : Bool) : Bool :=
  siteTreeMatch && mixedForestShareImproved
theorem forestConstructionPrinciplesRequiresSecond (siteTreeMatch mixedForestShareImproved : Bool)
    (h : forestConstructionPrinciples siteTreeMatch mixedForestShareImproved = true) : mixedForestShareImproved = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestConstructionPrinciples true true = true := by decide
example : forestConstructionPrinciples true false = false := by decide

/- 原文
第八条　市、县、区人民政府应当加强黄河故道生态林动植物资源的保护，营造有利于植物正常生长和野生动物生息繁衍的生态环境。
引进外来物种以及研发利用生物技术，应当依法进行风险评估，并采取严格的隔离、监控等安全管控措施，防止外来生物入侵。
-/

/- 第一款政府保护职责。市县区政府应加强动植物资源保护并营造有利于植物生长和野生动物生息繁衍的生态环境 -/
def governmentForestProtection (resourceProtection supportiveHabitat : Bool) : Bool :=
  resourceProtection && supportiveHabitat
theorem governmentForestProtectionRequiresSecond (resourceProtection supportiveHabitat : Bool)
    (h : governmentForestProtection resourceProtection supportiveHabitat = true) : supportiveHabitat = true :=
  (Bool.and_eq_true_iff.mp h).2
example : governmentForestProtection true true = true := by decide
example : governmentForestProtection true false = false := by decide

/- 原文
第十二条　市、县、区人民政府林业主管部门应当对因自然灾害、林业有害生物、土壤退化和工程建设等导致森林生态系统退化、生态功能受损的区域及宜林荒地荒滩，及时编制修复方案并组织实施。
-/

/- 林业主管部门修复程序。及时编制修复方案并组织实施 -/
def forestRestorationProcedure (planPreparedPromptly implementationOrganized : Bool) : Bool :=
  planPreparedPromptly && implementationOrganized
theorem forestRestorationProcedureRequiresSecond (planPreparedPromptly implementationOrganized : Bool)
    (h : forestRestorationProcedure planPreparedPromptly implementationOrganized = true) : implementationOrganized = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestRestorationProcedure true true = true := by decide
example : forestRestorationProcedure true false = false := by decide

/- 原文
第十三条　国有林场应当在经营管理的黄河故道生态林保护范围内履行以下职责：
（一）设置界桩或者其他界线标识；
（二）负责巡查管护、防灭火和林业有害生物防治等工作；
（三）编制并组织实施黄河故道生态林经营方案，优化林分结构，提升森林质量和生态功能；
（四）制止破坏黄河故道生态林的违法行为，及时向有关部门报告；
（五）应用先进适用技术，强化乡土树种种质资源普查、收集、保护及繁育；
（六）配合相关部门做好资源调查、监测和档案管理等工作；
（七）法律、法规规定的其他职责。
-/

/- 第四项国有林场职责。制止破坏生态林的违法行为并及时向有关部门报告 -/
def forestViolationResponse (violationStopped reportedPromptly : Bool) : Bool :=
  violationStopped && reportedPromptly
theorem forestViolationResponseRequiresSecond (violationStopped reportedPromptly : Bool)
    (h : forestViolationResponse violationStopped reportedPromptly = true) : reportedPromptly = true :=
  (Bool.and_eq_true_iff.mp h).2
example : forestViolationResponse true true = true := by decide
example : forestViolationResponse true false = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市黄河故道生态林保护条例»
