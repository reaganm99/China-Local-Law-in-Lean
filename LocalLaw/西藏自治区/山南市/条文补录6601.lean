import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十一条（节选）　立法规划和年度立法计划在执行过程中需要作适当调整的，由有关机关或部门提出报告，
机关承办候选逐项核对
-/
def check_c9885e79679d_11 : Rule :=
  ⟨"立法规划和年度立法计划在执行过程中需要作适当调整的，", "有关机关", "部门", "提出报告"⟩
theorem rule_c9885e79679d_11 (e : Evidence) :
    review check_c9885e79679d_11 e = .found ↔ (e check_c9885e79679d_11).applicable = .yes ∧
      (documented check_c9885e79679d_11 e check_c9885e79679d_11.first ∨ documented check_c9885e79679d_11 e check_c9885e79679d_11.second) :=
  found_iff check_c9885e79679d_11 e
example : tests check_c9885e79679d_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
