import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二条（节选）　本条例适用于自治州行政区域内农牧区人居环境治理及其有关活动。
地域边界与适用事项比对
-/
def check_03f029b654ac_2 : Rule :=
  ⟨.area, "自治州行政区域内", "农牧区人居环境治理及其有关活动"⟩
theorem rule_03f029b654ac_2 (e : Evidence) :
    route check_03f029b654ac_2 e = .matches ↔ e.sameVersion = true ∧ gate check_03f029b654ac_2 e = .yes ∧
      e.matter check_03f029b654ac_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_03f029b654ac_2 e
example : tests check_03f029b654ac_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二条（节选）　本条例适用于自治州行政区域内餐厨垃圾的产生、收集、运输、处置及监督管理相关活动。
地域边界与适用事项比对
-/
def check_bbb4d94bbf9f_2 : Rule :=
  ⟨.area, "自治州行政区域内", "餐厨垃圾的产生、收集、运输、处置及监督管理相关活动"⟩
theorem rule_bbb4d94bbf9f_2 (e : Evidence) :
    route check_bbb4d94bbf9f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bbb4d94bbf9f_2 e = .yes ∧
      e.matter check_bbb4d94bbf9f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bbb4d94bbf9f_2 e
example : tests check_bbb4d94bbf9f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
