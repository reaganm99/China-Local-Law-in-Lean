import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，适用本条例。
机关边界与适用事项比对
-/
def check_8cc1596624e5_2 : Rule :=
  ⟨.actor, "市人民代表大会及其常务委员会", "制定、修改、废止和解释地方性法规"⟩
theorem rule_8cc1596624e5_2 (e : Evidence) :
    route check_8cc1596624e5_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8cc1596624e5_2 e = .yes ∧
      e.matter check_8cc1596624e5_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8cc1596624e5_2 e
example : tests check_8cc1596624e5_2 =
    [.matches, .otherVersion, .matches, .boundaryFailed, .matches, .pending, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第二条（节选）　本条例适用于本市行政区域内的城乡网格化服务管理（以下简称“网格化服务管理”）及其相关活动。
地域边界与适用事项比对
-/
def check_2e5a840703cc_2 : Rule :=
  ⟨.area, "本市行政区域内的", "城乡网格化服务管理（以下简称“网格化服务管理”）及其相关活动"⟩
theorem rule_2e5a840703cc_2 (e : Evidence) :
    route check_2e5a840703cc_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2e5a840703cc_2 e = .yes ∧
      e.matter check_2e5a840703cc_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2e5a840703cc_2 e
example : tests check_2e5a840703cc_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
