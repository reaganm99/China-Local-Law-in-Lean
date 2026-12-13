import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第二条（节选）　本条例适用于自治区行政区域内养老服务及其监督管理等活动。
地域边界与适用事项比对
-/
def check_91f81fe3da07_2 : Rule :=
  ⟨.area, "自治区行政区域内", "养老服务及其监督管理等活动"⟩
theorem rule_91f81fe3da07_2 (e : Evidence) :
    route check_91f81fe3da07_2 e = .matches ↔ e.sameVersion = true ∧ gate check_91f81fe3da07_2 e = .yes ∧
      e.matter check_91f81fe3da07_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_91f81fe3da07_2 e
example : tests check_91f81fe3da07_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第二条（节选）　自治区行政区域内开展爱国卫生工作以及相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_4cac192cc90b_2 : Rule :=
  ⟨.area, "自治区行政区域内", "开展爱国卫生工作以及相关监督管理活动"⟩
theorem rule_4cac192cc90b_2 (e : Evidence) :
    route check_4cac192cc90b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_4cac192cc90b_2 e = .yes ∧
      e.matter check_4cac192cc90b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_4cac192cc90b_2 e
example : tests check_4cac192cc90b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第三条（节选）　在自治区行政区域内发生的见义勇为行为适用本条例。
地域边界与适用事项比对
-/
def check_3e34661575be_3 : Rule :=
  ⟨.area, "在自治区行政区域内", "发生的见义勇为行为"⟩
theorem rule_3e34661575be_3 (e : Evidence) :
    route check_3e34661575be_3 e = .matches ↔ e.sameVersion = true ∧ gate check_3e34661575be_3 e = .yes ∧
      e.matter check_3e34661575be_3.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_3e34661575be_3 e
example : tests check_3e34661575be_3 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
