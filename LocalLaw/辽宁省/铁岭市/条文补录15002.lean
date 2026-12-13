import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第二条（节选）　本市行政区域内城市建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域，停车设施的规划、建设、使用、管理和机动车停车行为的管理，适用本条例。
地域边界与适用事项比对
-/
def check_b2fa615ae99b_2 : Rule :=
  ⟨.area, "本市行政区域内", "城市建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域，停车设施的规划、建设、使用、管理和机动车停车行为的管理"⟩
theorem rule_b2fa615ae99b_2 (e : Evidence) :
    route check_b2fa615ae99b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_b2fa615ae99b_2 e = .yes ∧
      e.matter check_b2fa615ae99b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_b2fa615ae99b_2 e
example : tests check_b2fa615ae99b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
