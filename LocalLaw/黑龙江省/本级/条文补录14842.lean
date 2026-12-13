import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十九条（节选）　违反本条例规定，拖欠教师工资，由上一级人民政府或企业事业单位所在地人民政府责令限期改正。
机关承办候选逐项核对
-/
def check_34ed1c097421_29 : Rule :=
  ⟨"违反本条例规定，拖欠教师工资，", "上一级人民政府", "企业事业单位所在地人民政府", "责令限期改正"⟩
theorem rule_34ed1c097421_29 (e : Evidence) :
    review check_34ed1c097421_29 e = .found ↔ (e check_34ed1c097421_29).applicable = .yes ∧
      (documented check_34ed1c097421_29 e check_34ed1c097421_29.first ∨ documented check_34ed1c097421_29 e check_34ed1c097421_29.second) :=
  found_iff check_34ed1c097421_29 e
example : tests check_34ed1c097421_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
