import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十八条（节选）　区域评估所需费用由功能区管理机构或者所属的人民政府承担，
机关承办候选逐项核对
-/
def check_d835a1b409e5_18 : Rule :=
  ⟨"区域评估所需费用", "功能区管理机构", "所属的人民政府", "承担"⟩
theorem rule_d835a1b409e5_18 (e : Evidence) :
    review check_d835a1b409e5_18 e = .found ↔ (e check_d835a1b409e5_18).applicable = .yes ∧
      (documented check_d835a1b409e5_18 e check_d835a1b409e5_18.first ∨ documented check_d835a1b409e5_18 e check_d835a1b409e5_18.second) :=
  found_iff check_d835a1b409e5_18 e
example : tests check_d835a1b409e5_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
