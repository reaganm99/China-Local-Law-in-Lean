import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二条（节选）　本条例适用于本市行政区域内城镇排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，内涝防治及其监督管理等活动。
地域边界与适用事项比对
-/
def check_90f6773ccffc_2 : Rule :=
  ⟨.area, "本市行政区域内", "城镇排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，内涝防治及其监督管理等活动"⟩
theorem rule_90f6773ccffc_2 (e : Evidence) :
    route check_90f6773ccffc_2 e = .matches ↔ e.sameVersion = true ∧ gate check_90f6773ccffc_2 e = .yes ∧
      e.matter check_90f6773ccffc_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_90f6773ccffc_2 e
example : tests check_90f6773ccffc_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
