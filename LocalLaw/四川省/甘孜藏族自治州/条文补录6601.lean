import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第十三条（节选）　自治州人民政府提出的法规案，由自治州人民政府有关部门或者人民团体负责起草。
机关承办候选逐项核对
-/
def check_a74a7de74706_13 : Rule :=
  ⟨"自治州人民政府提出的法规案，", "自治州人民政府有关部门", "人民团体", "负责起草"⟩
theorem rule_a74a7de74706_13 (e : Evidence) :
    review check_a74a7de74706_13 e = .found ↔ (e check_a74a7de74706_13).applicable = .yes ∧
      (documented check_a74a7de74706_13 e check_a74a7de74706_13.first ∨ documented check_a74a7de74706_13 e check_a74a7de74706_13.second) :=
  found_iff check_a74a7de74706_13 e
example : tests check_a74a7de74706_13 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
