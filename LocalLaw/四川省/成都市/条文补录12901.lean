import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二条（节选）　本条例适用于本市行政区域内养犬、犬只经营以及相关监督管理活动。
地域边界与适用事项比对
-/
def check_ee8c05b55d4d_2 : Rule :=
  ⟨.area, "本市行政区域内", "养犬、犬只经营以及相关监督管理活动"⟩
theorem rule_ee8c05b55d4d_2 (e : Evidence) :
    route check_ee8c05b55d4d_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ee8c05b55d4d_2 e = .yes ∧
      e.matter check_ee8c05b55d4d_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ee8c05b55d4d_2 e
example : tests check_ee8c05b55d4d_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第二条（节选）　本条例适用于本市行政区域内市政工程设施的规划、建设、养护、维修、使用和管理活动。
地域边界与适用事项比对
-/
def check_9d62371b0773_2 : Rule :=
  ⟨.area, "本市行政区域内", "市政工程设施的规划、建设、养护、维修、使用和管理活动"⟩
theorem rule_9d62371b0773_2 (e : Evidence) :
    route check_9d62371b0773_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9d62371b0773_2 e = .yes ∧
      e.matter check_9d62371b0773_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9d62371b0773_2 e
example : tests check_9d62371b0773_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
