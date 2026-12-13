import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第二条（节选）　本市行政区域内的养犬行为及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_9646b249413f_2 : Rule :=
  ⟨.area, "本市行政区域内的", "养犬行为及其监督管理"⟩
theorem rule_9646b249413f_2 (e : Evidence) :
    route check_9646b249413f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9646b249413f_2 e = .yes ∧
      e.matter check_9646b249413f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9646b249413f_2 e
example : tests check_9646b249413f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
