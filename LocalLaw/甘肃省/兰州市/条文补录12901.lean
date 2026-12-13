import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，适用本条例。
机关边界与适用事项比对
-/
def check_e40e3e9871ba_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止和解释地方性法规"⟩
theorem rule_e40e3e9871ba_2 (e : Evidence) :
    route check_e40e3e9871ba_2 e = .matches ↔ e.sameVersion = true ∧ gate check_e40e3e9871ba_2 e = .yes ∧
      e.matter check_e40e3e9871ba_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_e40e3e9871ba_2 e
example : tests check_e40e3e9871ba_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二条（节选）　本市行政区域内市政设施的规划、建设、养护、维修、使用和管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_2d08586e9de8_2 : Rule :=
  ⟨.area, "本市行政区域内", "市政设施的规划、建设、养护、维修、使用和管理等活动"⟩
theorem rule_2d08586e9de8_2 (e : Evidence) :
    route check_2d08586e9de8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2d08586e9de8_2 e = .yes ∧
      e.matter check_2d08586e9de8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2d08586e9de8_2 e
example : tests check_2d08586e9de8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
