import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第二条（节选）　本条例适用于本市行政区域内城镇居民二次供水设施的规划、建设、运行以及水质管理活动。
地域边界与适用事项比对
-/
def check_2d399d8d95c9_2 : Rule :=
  ⟨.area, "本市行政区域内", "城镇居民二次供水设施的规划、建设、运行以及水质管理活动"⟩
theorem rule_2d399d8d95c9_2 (e : Evidence) :
    route check_2d399d8d95c9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2d399d8d95c9_2 e = .yes ∧
      e.matter check_2d399d8d95c9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2d399d8d95c9_2 e
example : tests check_2d399d8d95c9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
