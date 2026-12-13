import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第二条（节选）　在本省行政区域内从事地震安全性评价及其管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_7fb85d647a08_2 : Rule :=
  ⟨.area, "在本省行政区域内", "从事地震安全性评价及其管理活动"⟩
theorem rule_7fb85d647a08_2 (e : Evidence) :
    route check_7fb85d647a08_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7fb85d647a08_2 e = .yes ∧
      e.matter check_7fb85d647a08_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7fb85d647a08_2 e
example : tests check_7fb85d647a08_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第二条（节选）　在本省行政区域内从事草原规划、保护、建设、利用和管理活动，适用本办法。
地域边界与适用事项比对
-/
def check_d4ff5d87c899_2 : Rule :=
  ⟨.area, "在本省行政区域内", "从事草原规划、保护、建设、利用和管理活动"⟩
theorem rule_d4ff5d87c899_2 (e : Evidence) :
    route check_d4ff5d87c899_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d4ff5d87c899_2 e = .yes ∧
      e.matter check_d4ff5d87c899_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d4ff5d87c899_2 e
example : tests check_d4ff5d87c899_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
