import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二条（节选）　本条例适用于在本市行政区域内智能网联汽车以及功能型无人车的产业发展、基础设施建设、推广应用、安全保障等相关活动。
地域边界与适用事项比对
-/
def check_f34818534d4b_2 : Rule :=
  ⟨.area, "在本市行政区域内", "智能网联汽车以及功能型无人车的产业发展、基础设施建设、推广应用、安全保障等相关活动"⟩
theorem rule_f34818534d4b_2 (e : Evidence) :
    route check_f34818534d4b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f34818534d4b_2 e = .yes ∧
      e.matter check_f34818534d4b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f34818534d4b_2 e
example : tests check_f34818534d4b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
