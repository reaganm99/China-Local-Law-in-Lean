import Std

/- 《重庆市森林防火条例》
重庆市人民代表大会常务委员会 · 索引公布日 2018-07-26，施行日 2018-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
-/

namespace LocalLaw.«重庆市».«本级».«重庆市森林防火条例»

/- 原文
第三条　森林防火工作实行预防为主、科学扑救、积极消灭的方针。
-/

/- 工作方针。本条方针包括预防为主、科学扑救和积极消灭。 -/
def forestFirePolicy (preventionFirst scienceBasedResponse activeSuppression : Bool) : Bool :=
  preventionFirst && scienceBasedResponse && activeSuppression

theorem forestFirePolicyIff (preventionFirst scienceBasedResponse activeSuppression : Bool) :
    forestFirePolicy preventionFirst scienceBasedResponse activeSuppression = true ↔ preventionFirst = true ∧ scienceBasedResponse = true ∧ activeSuppression = true := by
  simp [forestFirePolicy, Bool.and_eq_true, and_assoc]

example : forestFirePolicy true true true = true := by decide
example : forestFirePolicy false true true = false := by decide
example : forestFirePolicy true false true = false := by decide
example : forestFirePolicy true true false = false := by decide

/- 原文
第四条　森林防火工作实行各级人民政府行政首长负责制。
-/

/- 行政首长负责制。森林防火工作要求各级人民政府实行行政首长负责制。 -/
def forestFireResponsibilityAllocation (governmentAtEachLevelCovered administrativeHeadResponsible : Bool) : Bool :=
  governmentAtEachLevelCovered && administrativeHeadResponsible

theorem forestFireResponsibilityAllocationIff (governmentAtEachLevelCovered administrativeHeadResponsible : Bool) :
    forestFireResponsibilityAllocation governmentAtEachLevelCovered administrativeHeadResponsible = true ↔ governmentAtEachLevelCovered = true ∧ administrativeHeadResponsible = true := by
  simp [forestFireResponsibilityAllocation, Bool.and_eq_true]

example : forestFireResponsibilityAllocation true true = true := by decide
example : forestFireResponsibilityAllocation false true = false := by decide
example : forestFireResponsibilityAllocation true false = false := by decide

/- 原文
第十四条　森林防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林防火联防机制，划定联防区域，明确联防职责，制定联防制度和措施，共同做好联防区域内的森林防火工作。
市、区县（自治县）人民政府或其森林防火指挥机构，应当与驻军、武装警察部队建立森林防火军民联防制度。
-/

/- 两段联防规则。森林防火涉及两个以上行政区域时须成立联防机制、划定区域、明确职责、制定制度及措施并共同做好防火。另列市、区县人民政府或其指挥机构与驻军和武警部队建立军民联防制度的行政安排。 -/
def crossRegionFirePrevention (regions : Nat) (mechanism area duties rules measures jointWork : Bool) : Prop :=
  2 ≤ regions → mechanism = true ∧ area = true ∧ duties = true ∧ rules = true ∧
    measures = true ∧ jointWork = true

theorem crossRegionRequirements (regions : Nat) (h : 2 ≤ regions)
    (mechanism area duties rules measures jointWork : Bool)
    (compliant : crossRegionFirePrevention regions mechanism area duties rules measures jointWork) :
    mechanism = true ∧ area = true ∧ duties = true ∧ rules = true ∧
      measures = true ∧ jointWork = true := compliant h

def civilMilitaryCoordinationEstablished (withGarrison withArmedPolice : Bool) : Bool :=
  withGarrison && withArmedPolice

theorem civilMilitaryCoordinationRequiresBoth (g p : Bool) :
    civilMilitaryCoordinationEstablished g p = true ↔ g = true ∧ p = true := by
  simp [civilMilitaryCoordinationEstablished, Bool.and_eq_true]

example : crossRegionFirePrevention 1 false false false false false false := by
  unfold crossRegionFirePrevention
  decide
example : ¬ crossRegionFirePrevention 2 true true true true false true := by
  unfold crossRegionFirePrevention
  decide
example : civilMilitaryCoordinationEstablished true true = true := by decide
example : civilMilitaryCoordinationEstablished true false = false := by decide

/- 原文
第十五条　村民委员会（村民小组）、居民委员会以及其他有关单位配备的专职或者兼职护林员，应当承担以下森林防火职责：
（一）宣传森林防火工作的法律、法规；
（二）巡山护林，制止违反规定的野外用火行为，消除火灾隐患；
（三）及时报告火情，参加森林火灾扑救，协助调查森林火灾案件。
-/

/- 护林员职责。有关单位配备的专兼职护林员负责宣传法规、巡山护林、制止违规野外用火、消除隐患、及时报告火情、参加扑救和协助调查。 -/
def forestRangerDuties (promotesRules patrolsAndProtects stopsUnlawfulOutdoorFires removesHazards reportsPromptly participatesInResponse assistsInvestigations : Bool) : Bool :=
  promotesRules && patrolsAndProtects && stopsUnlawfulOutdoorFires && removesHazards && reportsPromptly && participatesInResponse && assistsInvestigations

theorem forestRangerDutiesIff (promotesRules patrolsAndProtects stopsUnlawfulOutdoorFires removesHazards reportsPromptly participatesInResponse assistsInvestigations : Bool) :
    forestRangerDuties promotesRules patrolsAndProtects stopsUnlawfulOutdoorFires removesHazards reportsPromptly participatesInResponse assistsInvestigations = true ↔ promotesRules = true ∧ patrolsAndProtects = true ∧ stopsUnlawfulOutdoorFires = true ∧ removesHazards = true ∧ reportsPromptly = true ∧ participatesInResponse = true ∧ assistsInvestigations = true := by
  simp [forestRangerDuties, Bool.and_eq_true, and_assoc]

example : forestRangerDuties true true true true true true true = true := by decide
example : forestRangerDuties false true true true true true true = false := by decide
example : forestRangerDuties true false true true true true true = false := by decide
example : forestRangerDuties true true false true true true true = false := by decide
example : forestRangerDuties true true true false true true true = false := by decide
example : forestRangerDuties true true true true false true true = false := by decide
example : forestRangerDuties true true true true true false true = false := by decide
example : forestRangerDuties true true true true true true false = false := by decide

/- 原文
第二十条　森林防火专用车辆、电台、电子监控等器材设备，应当保持良好状态，定期进行检查，保证防火灭火需要。
-/

/- 专用设备。防火专用设备须保持良好状态、定期检查并满足防火灭火需要。 -/
def forestFireEquipment (goodCondition regularChecks meetsFirePreventionAndSuppressionNeeds : Bool) : Bool :=
  goodCondition && regularChecks && meetsFirePreventionAndSuppressionNeeds

theorem forestFireEquipmentIff (goodCondition regularChecks meetsFirePreventionAndSuppressionNeeds : Bool) :
    forestFireEquipment goodCondition regularChecks meetsFirePreventionAndSuppressionNeeds = true ↔ goodCondition = true ∧ regularChecks = true ∧ meetsFirePreventionAndSuppressionNeeds = true := by
  simp [forestFireEquipment, Bool.and_eq_true, and_assoc]

example : forestFireEquipment true true true = true := by decide
example : forestFireEquipment false true true = false := by decide
example : forestFireEquipment true false true = false := by decide
example : forestFireEquipment true true false = false := by decide

/- 原文
第三十五条　全市设置统一的"12119"森林火灾报警电话，并与"110"、"119"报警电话实行联动。
-/

/- 报警电话。全市统一使用12119作为森林火灾报警电话，并与110和119联动。 -/
def hotlineArrangement (number : Nat) (linked110 linked119 : Bool) : Bool :=
  (number == 12119) && linked110 && linked119
theorem hotlineArrangementIff (number : Nat) (linked110 linked119 : Bool) :
    hotlineArrangement number linked110 linked119 = true ↔
    number = 12119 ∧ linked110 = true ∧ linked119 = true := by
  simp [hotlineArrangement, Bool.and_eq_true, and_assoc]
example : hotlineArrangement 12119 true true = true := by decide
example : hotlineArrangement 12119 true false = false := by decide
example : hotlineArrangement 119 true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市森林防火条例»
