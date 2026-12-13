import Std

/- 《攀枝花市森林草原防灭火条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市森林草原防灭火条例»

/- 原文
第二条　本条例适用于攀枝花市行政区域内的森林、林木、林地、草原火灾的预防、扑救和处置。但是，城市市区除外。
-/

/- 地域与对象。在本市行政区域内，对森林、林木、林地或草原火灾的预防、扑救、处置适用本条例，城市市区除外。 -/
def wildfireScope (inCity urban coveredSubject coveredWork : Bool) : Bool :=
  inCity && !urban && coveredSubject && coveredWork

theorem wildfireScopeRule (inCity coveredSubject coveredWork : Bool) :
    wildfireScope inCity true coveredSubject coveredWork = false := by
  simp [wildfireScope]

example : wildfireScope true false true true = true := by decide
example : wildfireScope true true true true = false := by decide

/- 原文
第三条　森林草原防灭火工作实行预防为主、防灭结合、安全第一、科学扑救的方针，坚持政府领导、部门协作、分级负责、属地管理、标本兼治、综合治理、社会参与的原则。
-/

/- 预防为主、防灭结合、安全第一、科学扑救。四项并列构成森林草原防灭火工作的方针。 -/
def wildfirePolicy (preventionFirst combinedPreventionAndControl safetyFirst scienceBasedResponse : Bool) : Bool :=
  preventionFirst && combinedPreventionAndControl && safetyFirst && scienceBasedResponse

theorem wildfirePolicyRule (preventionFirst combinedPreventionAndControl safetyFirst : Bool) :
    wildfirePolicy preventionFirst combinedPreventionAndControl safetyFirst false = false := by
  simp [wildfirePolicy, Bool.and_false]

example : wildfirePolicy true true true true = true := by decide
example : wildfirePolicy true true true false = false := by decide

/- 原文
第四条　森林草原防灭火工作实行市、县（区）、乡（镇）人民政府行政首长负责制和目标责任考核制度。政府主要负责人承担主要领导责任，分管负责人承担直接领导责任。
-/

/- 主要负责人负主要领导责任、分管负责人负直接领导责任。主要负责人和分管负责人分别承担主要领导责任与直接领导责任。 -/
def wildfireLeadership (principalTakesPrimaryResponsibility deputyTakesDirectResponsibility : Bool) : Bool :=
  principalTakesPrimaryResponsibility && deputyTakesDirectResponsibility

theorem wildfireLeadershipRule (principalTakesPrimaryResponsibility : Bool) :
    wildfireLeadership principalTakesPrimaryResponsibility false = false := by
  simp [wildfireLeadership, Bool.and_false]

example : wildfireLeadership true true = true := by decide
example : wildfireLeadership true false = false := by decide

/- 原文
第七条　森林草原防灭火工作涉及两个以上行政区域的，县（区）、乡（镇）人民政府、街道办事处应当建立森林草原防灭火联防机制，划定联防区域，明确联防职责，实行信息共享，制定联防制度和措施，共同做好联防区域内的森林草原防灭火工作。
-/

/- 跨行政区域的联防。森林草原防灭火工作涉及两个以上行政区域时，有关基层政府和街道办事处应建立联防机制；此处取划定联防区域、明确联防职责和信息共享三项。 -/
def jointPreventionSatisfied (crossRegion delimitsRegion assignsDuties sharesInformation : Bool) : Bool :=
  !crossRegion || (delimitsRegion && assignsDuties && sharesInformation)

theorem jointPreventionSatisfiedRule (delimitsRegion assignsDuties : Bool) :
    jointPreventionSatisfied true delimitsRegion assignsDuties false = false := by
  simp [jointPreventionSatisfied, Bool.and_false]

example : jointPreventionSatisfied true true true true = true := by decide
example : jointPreventionSatisfied true true true false = false := by decide

/- 原文
第十条　市、县（区）人民政府应当按照国家有关规定，对在森林草原防灭火工作中作出突出贡献的单位和个人给予表彰。
-/

/- 突出贡献表彰。市、县（区）人民政府按国家有关规定表彰在森林草原防灭火工作中作出突出贡献的单位或个人。 -/
def commendationRecipient (organization individual outstandingContribution : Bool) : Bool :=
  (organization || individual) && outstandingContribution

theorem commendationRecipientRule  :
    commendationRecipient true false true = true ∧ commendationRecipient false true true = true := by
  decide

example : commendationRecipient true false true = true := by decide
example : commendationRecipient false true false = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市森林草原防灭火条例»


/- 《攀枝花市森林草原防灭火条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市森林草原防灭火条例».Extra49

/- 原文
第四十九条　本条例规定的森林草原防灭火监督管理人员在执行公务中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。
-/

/- 执行公务中的监督责任。受条文调整的监督管理人员执行公务中滥权、失职或徇私舞弊时依法处理。 -/
def forestSupervisorDiscipline (coveredOfficer officialDuty abuse neglect favoritism : Bool) : Bool :=
  coveredOfficer && officialDuty && (abuse || neglect || favoritism)
theorem forestSupervisorDisciplineIff (coveredOfficer officialDuty abuse neglect favoritism : Bool) :
    forestSupervisorDiscipline coveredOfficer officialDuty abuse neglect favoritism = true ↔
    coveredOfficer = true ∧ officialDuty = true ∧ (abuse = true ∨ neglect = true ∨ favoritism = true) := by
  simp [forestSupervisorDiscipline, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]
example : forestSupervisorDiscipline true true false true false = true := by decide
example : forestSupervisorDiscipline true false false true false = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市森林草原防灭火条例».Extra49
