import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《梧州市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2bd9a874f7a
原文节选
第二条（节选）　本规定适用于本市市区范围内餐厨垃圾的产生、收集、运输、处置，以及相关的管理活动。
地域边界与适用事项比对
-/
def check_5656dd855527_2 : Rule :=
  ⟨.area, "本市市区范围内", "餐厨垃圾的产生、收集、运输、处置，以及相关的管理活动"⟩
theorem rule_5656dd855527_2 (e : Evidence) :
    route check_5656dd855527_2 e = .matches ↔ e.sameVersion = true ∧ gate check_5656dd855527_2 e = .yes ∧
      e.matter check_5656dd855527_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_5656dd855527_2 e
example : tests check_5656dd855527_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
