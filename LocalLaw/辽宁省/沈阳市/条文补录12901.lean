import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第二条（节选）　本条例适用于在本市行政区域内对地上不可移动文物和地下文物的保护。
地域边界与适用事项比对
-/
def check_37542dca459f_2 : Rule :=
  ⟨.area, "在本市行政区域内", "对地上不可移动文物和地下文物的保护"⟩
theorem rule_37542dca459f_2 (e : Evidence) :
    route check_37542dca459f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_37542dca459f_2 e = .yes ∧
      e.matter check_37542dca459f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_37542dca459f_2 e
example : tests check_37542dca459f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第二条（节选）　凡在本市行政区域内从事市政基础设施工程（以下简称市政工程）的新建、扩建、改建等有关活动以及实施对市政工程质量监督管理的，适用本条例。
地域边界与适用事项比对
-/
def check_62c7126ac2c4_2 : Rule :=
  ⟨.area, "凡在本市行政区域内", "从事市政基础设施工程（以下简称市政工程）的新建、扩建、改建等有关活动以及实施对市政工程质量监督管理的"⟩
theorem rule_62c7126ac2c4_2 (e : Evidence) :
    route check_62c7126ac2c4_2 e = .matches ↔ e.sameVersion = true ∧ gate check_62c7126ac2c4_2 e = .yes ∧
      e.matter check_62c7126ac2c4_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_62c7126ac2c4_2 e
example : tests check_62c7126ac2c4_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
