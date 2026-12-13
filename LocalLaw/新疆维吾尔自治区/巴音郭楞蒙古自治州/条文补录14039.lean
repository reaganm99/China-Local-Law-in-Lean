import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第二条（节选）　在自治州行政区域内从事文化旅游规划建设、服务保障、品牌培育、监督管理等活动，适用本条例。
地域边界与适用事项比对
-/
def check_8d5572ddccb9_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "从事文化旅游规划建设、服务保障、品牌培育、监督管理等活动"⟩
theorem rule_8d5572ddccb9_2 (e : Evidence) :
    route check_8d5572ddccb9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8d5572ddccb9_2 e = .yes ∧
      e.matter check_8d5572ddccb9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8d5572ddccb9_2 e
example : tests check_8d5572ddccb9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二条（节选）　本办法适用于自治州行政区域内物业的管理、使用、维护、服务及监督管理活动。
地域边界与适用事项比对
-/
def check_7544b42e8e33_2 : Rule :=
  ⟨.area, "自治州行政区域内", "物业的管理、使用、维护、服务及监督管理活动"⟩
theorem rule_7544b42e8e33_2 (e : Evidence) :
    route check_7544b42e8e33_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7544b42e8e33_2 e = .yes ∧
      e.matter check_7544b42e8e33_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7544b42e8e33_2 e
example : tests check_7544b42e8e33_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第二条（节选）　在自治州行政区域内从事红枣种植、加工、经营以及为其提供相关服务活动，适用本条例。
地域边界与适用事项比对
-/
def check_81d2a4ff27d0_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "从事红枣种植、加工、经营以及为其提供相关服务活动"⟩
theorem rule_81d2a4ff27d0_2 (e : Evidence) :
    route check_81d2a4ff27d0_2 e = .matches ↔ e.sameVersion = true ∧ gate check_81d2a4ff27d0_2 e = .yes ∧
      e.matter check_81d2a4ff27d0_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_81d2a4ff27d0_2 e
example : tests check_81d2a4ff27d0_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第二条（节选）　市城区范围内犬只的饲养、经营及相关管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_abde26052107_2 : Rule :=
  ⟨.area, "市城区范围内", "犬只的饲养、经营及相关管理活动"⟩
theorem rule_abde26052107_2 (e : Evidence) :
    route check_abde26052107_2 e = .matches ↔ e.sameVersion = true ∧ gate check_abde26052107_2 e = .yes ∧
      e.matter check_abde26052107_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_abde26052107_2 e
example : tests check_abde26052107_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
