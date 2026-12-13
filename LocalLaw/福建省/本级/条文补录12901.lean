import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第二条（节选）　本办法适用于在本省行政区域内《教师法》所规定的各级各类学校和少年宫、少年之家、电化教育机构、教研室专门从事教育教学工作的教师，以及教育督导室中具有教师职务的人员。
地域边界与适用事项比对
-/
def check_cff8c7c62e58_2 : Rule :=
  ⟨.area, "在本省行政区域内", "《教师法》所规定的各级各类学校和少年宫、少年之家、电化教育机构、教研室专门从事教育教学工作的教师，以及教育督导室中具有教师职务的人员"⟩
theorem rule_cff8c7c62e58_2 (e : Evidence) :
    route check_cff8c7c62e58_2 e = .matches ↔ e.sameVersion = true ∧ gate check_cff8c7c62e58_2 e = .yes ∧
      e.matter check_cff8c7c62e58_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_cff8c7c62e58_2 e
example : tests check_cff8c7c62e58_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
