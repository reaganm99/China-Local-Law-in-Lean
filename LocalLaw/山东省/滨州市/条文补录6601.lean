import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第十一条（节选）　村庄规划由村庄所在地乡（镇）人民政府或者街道办事处组织编制，
机关承办候选逐项核对
-/
def check_0c9ba6bfcf7f_11 : Rule :=
  ⟨"村庄规划", "村庄所在地乡（镇）人民政府", "街道办事处", "组织编制"⟩
theorem rule_0c9ba6bfcf7f_11 (e : Evidence) :
    review check_0c9ba6bfcf7f_11 e = .found ↔ (e check_0c9ba6bfcf7f_11).applicable = .yes ∧
      (documented check_0c9ba6bfcf7f_11 e check_0c9ba6bfcf7f_11.first ∨ documented check_0c9ba6bfcf7f_11 e check_0c9ba6bfcf7f_11.second) :=
  found_iff check_0c9ba6bfcf7f_11 e
example : tests check_0c9ba6bfcf7f_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
