import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规以及相关立法活动，适用本规定。
机关边界与适用事项比对
-/
def check_7e740532c39c_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止和解释地方性法规以及相关立法活动"⟩
theorem rule_7e740532c39c_2 (e : Evidence) :
    route check_7e740532c39c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7e740532c39c_2 e = .yes ∧
      e.matter check_7e740532c39c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7e740532c39c_2 e
example : tests check_7e740532c39c_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第二条（节选）　本市行政区域内市政设施的规划、建设、养护、维修、使用和管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_972e51a6eb71_2 : Rule :=
  ⟨.area, "本市行政区域内", "市政设施的规划、建设、养护、维修、使用和管理等活动"⟩
theorem rule_972e51a6eb71_2 (e : Evidence) :
    route check_972e51a6eb71_2 e = .matches ↔ e.sameVersion = true ∧ gate check_972e51a6eb71_2 e = .yes ∧
      e.matter check_972e51a6eb71_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_972e51a6eb71_2 e
example : tests check_972e51a6eb71_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
