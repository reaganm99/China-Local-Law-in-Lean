import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二条（节选）　本条例适用于本市行政区域内农村垃圾的清扫、分类、投放、收集、运输、处置及监督管理等活动。
地域边界与适用事项比对
-/
def check_224267fe70b0_2 : Rule :=
  ⟨.area, "本市行政区域内", "农村垃圾的清扫、分类、投放、收集、运输、处置及监督管理等活动"⟩
theorem rule_224267fe70b0_2 (e : Evidence) :
    route check_224267fe70b0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_224267fe70b0_2 e = .yes ∧
      e.matter check_224267fe70b0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_224267fe70b0_2 e
example : tests check_224267fe70b0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
