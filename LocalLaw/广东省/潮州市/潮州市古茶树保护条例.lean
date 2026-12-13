import Std

/- 《潮州市古茶树保护条例》
潮州市人民代表大会常务委员会 · 索引公布日 2023-08-29，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市古茶树保护条例»

/- 原文
第十二条　市、县（区）人民政府林业主管部门按分级保护的要求，定期组织实施古茶树资源调查、登记，建立古茶树图文档案、电子信息数据库，并对古茶树资源进行动态管理，每十年组织开展一次古茶树资源普查。
-/

/- 古茶树资源普查。林业主管部门每十年组织开展一次普查。以距上次普查的完整年数表示期限。 -/
def surveyDue (elapsedYears : Nat) : Bool := decide (10 ≤ elapsedYears)

theorem survey_tenth_year_boundary :
    surveyDue 9 = false ∧ surveyDue 10 = true := by decide

example : surveyDue 10 = true := by decide
example : surveyDue 9 = false := by decide

/- 原文
第十五条　古茶树所有权人、实际经营权人不得对古茶树进行整株更新，在不破坏古茶树生长环境和正常生长的前提下，可以依照经营习惯或者技术规程从事下列活动：
（一）对古茶树进行养护，采用农业防治、生物防治、物理机械防治等措施科学防治古茶树病虫害；
（二）种植有利于古茶树生长的植物，优先施用有机肥；
（三）对古茶树进行利用，实行因地、因树、因时制宜保护性采摘，合理采摘叶、花、果、枝；
（四）其他有利于古茶树保护的活动。
-/

/- 古茶树保护性采摘的条件。古茶树所有权人或实际经营权人须同时避免破坏生长环境和正常生长，并依经营习惯或者技术规程进行保护性采摘。 -/
def protectivePickingAllowed
    (environmentIntact normalGrowth followsPractice followsProtocol : Bool) : Bool :=
  environmentIntact && normalGrowth && (followsPractice || followsProtocol)

theorem growth_damage_blocks_picking (environmentIntact followsPractice followsProtocol : Bool) :
    protectivePickingAllowed environmentIntact false followsPractice followsProtocol = false := by
  cases environmentIntact <;> rfl

example : protectivePickingAllowed true true false true = true := by decide
example : protectivePickingAllowed true false true true = false := by decide

/- 原文
第二十五条　人民检察院在履行职责中发现破坏古茶树生长环境、古茶树资源等行为损害国家利益或者社会公共利益的，依法提出检察建议、支持起诉或者提起公益诉讼。
-/

/- 检察机关依法采取措施的触发条件。检察机关履职发现破坏行为，且国家利益或社会公共利益受损时触发本条规定的措施。 -/
def prosecutorialTrigger (discoveredOnDuty harmsState harmsPublic : Bool) : Bool :=
  discoveredOnDuty && (harmsState || harmsPublic)

theorem no_duty_discovery_no_trigger (harmsState harmsPublic : Bool) :
    prosecutorialTrigger false harmsState harmsPublic = false := by rfl

example : prosecutorialTrigger true false true = true := by decide
example : prosecutorialTrigger true false false = false := by decide

end LocalLaw.«广东省».«潮州市».«潮州市古茶树保护条例»
