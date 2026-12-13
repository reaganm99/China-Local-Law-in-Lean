import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第二条（节选）　本条例适用于本市行政区域内的爱国卫生工作及其监督管理。
地域边界与适用事项比对
-/
def check_433548f44201_2 : Rule :=
  ⟨.area, "本市行政区域内的", "爱国卫生工作及其监督管理"⟩
theorem rule_433548f44201_2 (e : Evidence) :
    route check_433548f44201_2 e = .matches ↔ e.sameVersion = true ∧ gate check_433548f44201_2 e = .yes ∧
      e.matter check_433548f44201_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_433548f44201_2 e
example : tests check_433548f44201_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规等相关立法活动，适用本条例。
机关边界与适用事项比对
-/
def check_f74f5f7998ea_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止、解释地方性法规等相关立法活动"⟩
theorem rule_f74f5f7998ea_2 (e : Evidence) :
    route check_f74f5f7998ea_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f74f5f7998ea_2 e = .yes ∧
      e.matter check_f74f5f7998ea_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f74f5f7998ea_2 e
example : tests check_f74f5f7998ea_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
