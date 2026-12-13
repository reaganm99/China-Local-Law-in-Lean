import Std

/- 《宿迁市农村公路条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2022-12-31
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市农村公路条例»

/- 原文
第二十六条　县道的日常养护应当采用专业化养护方式。
乡道、村道的日常养护应当采用专业化与群众性相结合方式养护。路面灌缝、浅坑填补、路肩覆土、设施修补等轻微损坏的恢复，可以采取群众性养护方式进行。
-/

/- 日常养护方式。县道须采用专业化日常养护。乡村道一般须结合专业和群众养护，轻微损坏恢复可由群众养护。 -/
inductive Art26Road where
  | county | township | village

inductive Art26Mode where
  | professional | combined | publicOnly

def art26DailyMode (road : Art26Road) (minorRepair : Bool) (mode : Art26Mode) : Bool :=
  match road, mode with
  | .county, .professional => true
  | .county, _ => false
  | _, .combined => true
  | _, .publicOnly => minorRepair
  | _, .professional => false

theorem art26_publicOnly_iff (road : Art26Road) (minorRepair : Bool) :
    art26DailyMode road minorRepair .publicOnly = true ↔
      (road = .township ∨ road = .village) ∧ minorRepair = true := by
  cases road <;> cases minorRepair <;> simp [art26DailyMode]

example : art26DailyMode .township true .publicOnly = true := rfl
example : art26DailyMode .village false .publicOnly = false := rfl
example : art26DailyMode .county true .publicOnly = false := rfl

/- 原文
第三十条　为满足群众生产、生活需要，确需在县道、乡道上增设或者改造平面交叉道口的，应当依法办理审批手续；在村道上增设或者改造平面交叉道口的，应当符合国土空间规划和公路工程技术标准，保障公路安全，建设单位应当征求村民委员会意见，并与乡镇人民政府签订协议。
-/

/- 村道平面交叉道口。村道道口增设或改造须符合国土空间规划和公路工程技术标准、保障公路安全、征求村民委员会意见，并与乡镇人民政府签订协议。 -/
def art30VillageCrossing (plan standard roadSafety villageConsultation townAgreement : Bool) : Bool :=
  plan && standard && roadSafety && villageConsultation && townAgreement

theorem art30_villageCrossing_iff (p s r v t : Bool) :
    art30VillageCrossing p s r v t = true ↔
      p = true ∧ s = true ∧ r = true ∧ v = true ∧ t = true := by
  simp [art30VillageCrossing, Bool.and_eq_true, and_assoc]

example : art30VillageCrossing true true true true true = true := rfl
example : art30VillageCrossing true true true true false = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市农村公路条例»


/- 《宿迁市农村公路条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2022-12-31
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市农村公路条例».Extra24

/- 原文
第二十四条　农村公路养护按照养护作业性质分为日常养护和养护工程，其中日常养护包括日常巡查、日常保养和小修，养护工程包括预防养护、修复养护和应急养护工程。
-/

/- 农村公路养护性质分类。日常养护包括巡查保养和小修，养护工程包括预防修复及应急工程 -/
def ruralRoadMaintenanceClassification (ruralRoad routineClass inspection servicing minorRepair projectClass preventiveProject restorationProject emergencyProject : Bool) : Bool :=
  ruralRoad && ((routineClass && (inspection || servicing || minorRepair)) || (projectClass && (preventiveProject || restorationProject || emergencyProject)))

theorem ruralRoadMaintenanceClassificationBoundary :
    ruralRoadMaintenanceClassification true true true true true true true true true = true ∧ ruralRoadMaintenanceClassification false true true true true true true true true = false := by decide

example : ruralRoadMaintenanceClassification true true true true true true true true true = true := by decide
example : ruralRoadMaintenanceClassification false true true true true true true true true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市农村公路条例».Extra24
