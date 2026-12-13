import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二条（节选）　自治州行政区域内天然林的保护、管理和利用，适用本条例。
地域边界与适用事项比对
-/
def check_10e42e71b973_2 : Rule :=
  ⟨.area, "自治州行政区域内", "天然林的保护、管理和利用"⟩
theorem rule_10e42e71b973_2 (e : Evidence) :
    route check_10e42e71b973_2 e = .matches ↔ e.sameVersion = true ∧ gate check_10e42e71b973_2 e = .yes ∧
      e.matter check_10e42e71b973_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_10e42e71b973_2 e
example : tests check_10e42e71b973_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二条（节选）　自治州行政区域内幼儿园的规划建设，适用本条例。
地域边界与适用事项比对
-/
def check_25a9e8f2d5c8_2 : Rule :=
  ⟨.area, "自治州行政区域内", "幼儿园的规划建设"⟩
theorem rule_25a9e8f2d5c8_2 (e : Evidence) :
    route check_25a9e8f2d5c8_2 e = .matches ↔ e.sameVersion = true ∧ gate check_25a9e8f2d5c8_2 e = .yes ∧
      e.matter check_25a9e8f2d5c8_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_25a9e8f2d5c8_2 e
example : tests check_25a9e8f2d5c8_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第二条（节选）　在自治州行政区域内从事学生校外托管服务以及相关活动的管理，适用本条例。
地域边界与适用事项比对
-/
def check_058ec2872ee9_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "从事学生校外托管服务以及相关活动的管理"⟩
theorem rule_058ec2872ee9_2 (e : Evidence) :
    route check_058ec2872ee9_2 e = .matches ↔ e.sameVersion = true ∧ gate check_058ec2872ee9_2 e = .yes ∧
      e.matter check_058ec2872ee9_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_058ec2872ee9_2 e
example : tests check_058ec2872ee9_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
