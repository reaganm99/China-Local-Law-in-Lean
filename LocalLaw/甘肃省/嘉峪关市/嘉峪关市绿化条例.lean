import Std

/- 《嘉峪关市绿化条例》
嘉峪关市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市绿化条例»

/- 原文
第六条　鼓励和支持开展绿化科学研究，促进绿化科技成果的转化应用，采用先进节水技术，研究推广有害生物防治技术，提高本市绿化水平。
-/

/- 绿化科研与科技成果转化。绿化科学研究和绿化科技成果转化应用属于鼓励支持的事项。 -/
inductive GreeningActivity where
  | scientificResearch | researchApplication | unrelated
  deriving DecidableEq

def withinResearchAndApplication (activity : GreeningActivity) : Bool :=
  match activity with
  | .scientificResearch | .researchApplication => true
  | .unrelated => false

theorem research_and_application_encouraged (activity : GreeningActivity) :
    withinResearchAndApplication activity = true ↔
      activity = .scientificResearch ∨ activity = .researchApplication := by
  cases activity <;> decide

example : withinResearchAndApplication .researchApplication = true := by decide
example : withinResearchAndApplication .unrelated = false := by decide

/- 原文
第九条　任何单位和个人都有享受良好绿化环境的权利，有保护绿化成果的义务。
-/

/- 单位和个人的绿化环境权利与保护义务。单位和个人都享有良好绿化环境的权利，并负有保护绿化成果的义务。 -/
inductive GreeningSubject where
  | unit | individual | outsideScope
  deriving DecidableEq

def greeningRightAndDutyApply (subject : GreeningSubject) : Bool :=
  match subject with
  | .unit | .individual => true
  | .outsideScope => false

theorem right_and_duty_cover_units_and_individuals (subject : GreeningSubject) :
    greeningRightAndDutyApply subject = true ↔
      subject = .unit ∨ subject = .individual := by
  cases subject <;> decide

example : greeningRightAndDutyApply .individual = true := by decide
example : greeningRightAndDutyApply .outsideScope = false := by decide

/- 原文
第三十七条　因不可抗力致使树木倾斜危及管线安全时，管线管理单位可以先行扶正或者砍伐树木，但是，应当及时报告绿化行政主管部门和绿地管理单位。
-/

/- 管线管理单位先行处置后的报告。因不可抗力致使树木倾斜危及管线安全时，管线管理单位先行扶正或砍伐的，须及时报告绿化行政主管部门和绿地管理单位。 -/
def priorActionReportSatisfied
    (forceMajeureCausedTilt threatensPipeline priorAction reportedToAuthority
      reportedToManager : Bool) : Bool :=
  !(forceMajeureCausedTilt && threatensPipeline && priorAction) ||
    (reportedToAuthority && reportedToManager)

theorem both_reports_required_after_prior_action (authority manager : Bool) :
    priorActionReportSatisfied true true true authority manager = true ↔
      authority = true ∧ manager = true := by
  cases authority <;> cases manager <;> decide

example : priorActionReportSatisfied true true true true true = true := by decide
example : priorActionReportSatisfied true true true true false = false := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«嘉峪关市绿化条例»
