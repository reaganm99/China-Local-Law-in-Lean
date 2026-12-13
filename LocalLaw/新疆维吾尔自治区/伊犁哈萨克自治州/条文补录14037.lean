import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第二条（节选）　本条例适用于自治州行政区域内各民族交往交流交融促进工作及相关活动。
地域边界与适用事项比对
-/
def check_276688aa370e_2 : Rule :=
  ⟨.area, "自治州行政区域内", "各民族交往交流交融促进工作及相关活动"⟩
theorem rule_276688aa370e_2 (e : Evidence) :
    route check_276688aa370e_2 e = .matches ↔ e.sameVersion = true ∧ gate check_276688aa370e_2 e = .yes ∧
      e.matter check_276688aa370e_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_276688aa370e_2 e
example : tests check_276688aa370e_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第二条（节选）　本条例适用于自治州行政区域内（含塔城、阿勒泰地区）城乡绿化的规划、建设、保护和管理及其相关活动。
地域边界与适用事项比对
-/
def check_8b92641bdabe_2 : Rule :=
  ⟨.area, "自治州行政区域内", "（含塔城、阿勒泰地区）城乡绿化的规划、建设、保护和管理及其相关活动"⟩
theorem rule_8b92641bdabe_2 (e : Evidence) :
    route check_8b92641bdabe_2 e = .matches ↔ e.sameVersion = true ∧ gate check_8b92641bdabe_2 e = .yes ∧
      e.matter check_8b92641bdabe_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_8b92641bdabe_2 e
example : tests check_8b92641bdabe_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第二条（节选）　本条例适用于自治州行政区域内饮用水水源的保护、监督和管理等相关活动。
地域边界与适用事项比对
-/
def check_89277aa35227_2 : Rule :=
  ⟨.area, "自治州行政区域内", "饮用水水源的保护、监督和管理等相关活动"⟩
theorem rule_89277aa35227_2 (e : Evidence) :
    route check_89277aa35227_2 e = .matches ↔ e.sameVersion = true ∧ gate check_89277aa35227_2 e = .yes ∧
      e.matter check_89277aa35227_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_89277aa35227_2 e
example : tests check_89277aa35227_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
