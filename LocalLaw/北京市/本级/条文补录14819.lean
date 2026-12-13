import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二条（节选）　本市行政区域内生活垃圾的管理活动适用本条例。
地域边界与适用事项比对
-/
def check_1cbc7a1b3f49_2 : Rule :=
  ⟨.area, "本市行政区域内", "生活垃圾的管理活动"⟩
theorem rule_1cbc7a1b3f49_2 (e : Evidence) :
    route check_1cbc7a1b3f49_2 e = .matches ↔ e.sameVersion = true ∧ gate check_1cbc7a1b3f49_2 e = .yes ∧
      e.matter check_1cbc7a1b3f49_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_1cbc7a1b3f49_2 e
example : tests check_1cbc7a1b3f49_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
