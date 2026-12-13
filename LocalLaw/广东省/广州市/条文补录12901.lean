import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第二条（节选）　本市行政区域内用人单位通过人才市场招聘专业技术人员、管理人员，专业技术人员、管理人员通过人才市场求职，人才中介机构从事中介服务活动，以及有关的管理适用本条例。
地域边界与适用事项比对
-/
def check_ae28ce52073e_2 : Rule :=
  ⟨.area, "本市行政区域内", "用人单位通过人才市场招聘专业技术人员、管理人员，专业技术人员、管理人员通过人才市场求职，人才中介机构从事中介服务活动，以及有关的管理"⟩
theorem rule_ae28ce52073e_2 (e : Evidence) :
    route check_ae28ce52073e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_ae28ce52073e_2 e = .yes ∧
      e.matter check_ae28ce52073e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_ae28ce52073e_2 e
example : tests check_ae28ce52073e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第二条（节选）　本条例适用于本市行政区域内排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，内涝防治及其监督管理等活动。
地域边界与适用事项比对
-/
def check_a15888d3b283_2 : Rule :=
  ⟨.area, "本市行政区域内", "排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，内涝防治及其监督管理等活动"⟩
theorem rule_a15888d3b283_2 (e : Evidence) :
    route check_a15888d3b283_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a15888d3b283_2 e = .yes ∧
      e.matter check_a15888d3b283_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a15888d3b283_2 e
example : tests check_a15888d3b283_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二条（节选）　在本行政区域内本市所属的各级各类学校和其他教育机构教育经费的投入与管理，适用本条例。
地域边界与适用事项比对
-/
def check_82e2f0530a7e_2 : Rule :=
  ⟨.area, "在本行政区域内", "本市所属的各级各类学校和其他教育机构教育经费的投入与管理"⟩
theorem rule_82e2f0530a7e_2 (e : Evidence) :
    route check_82e2f0530a7e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_82e2f0530a7e_2 e = .yes ∧
      e.matter check_82e2f0530a7e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_82e2f0530a7e_2 e
example : tests check_82e2f0530a7e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
