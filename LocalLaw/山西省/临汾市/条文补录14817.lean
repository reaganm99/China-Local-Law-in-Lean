import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第二条（节选）　本市行政区域内郭庄泉、霍泉、龙子祠泉、古堆泉等岩溶泉域保护范围内从事开发、利用、保护和管理岩溶泉域水资源的活动，适用本条例。
地域边界与适用事项比对
-/
def check_d0f08edf5771_2 : Rule :=
  ⟨.area, "本市行政区域内", "郭庄泉、霍泉、龙子祠泉、古堆泉等岩溶泉域保护范围内从事开发、利用、保护和管理岩溶泉域水资源的活动"⟩
theorem rule_d0f08edf5771_2 (e : Evidence) :
    route check_d0f08edf5771_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d0f08edf5771_2 e = .yes ∧
      e.matter check_d0f08edf5771_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d0f08edf5771_2 e
example : tests check_d0f08edf5771_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第二条（节选）　本条例适用于本市行政区域内海绵城市规划、建设、运营、维护及监督管理活动。
地域边界与适用事项比对
-/
def check_8fd637efd0d6_2 : Rule :=
  ⟨.area, "本市行政区域内", "海绵城市规划、建设、运营、维护及监督管理活动"⟩
theorem rule_8fd637efd0d6_2 (e : Evidence) :
    route check_8fd637efd0d6_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8fd637efd0d6_2 e = .yes ∧
      e.matter check_8fd637efd0d6_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8fd637efd0d6_2 e
example : tests check_8fd637efd0d6_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
