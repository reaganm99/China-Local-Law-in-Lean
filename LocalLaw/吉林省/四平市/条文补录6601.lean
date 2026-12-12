import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第十二条（节选）　物业保修期满后，需要立即使用住宅专项维修资金的，由业主委员会或者居民委员会提出应急使用方案，
机关承办候选逐项核对
-/
def check_b7b2a3de0bfb_12 : Rule :=
  ⟨"物业保修期满后，需要立即使用住宅专项维修资金的，", "业主委员会", "居民委员会", "提出应急使用方案"⟩
theorem rule_b7b2a3de0bfb_12 (e : Evidence) :
    review check_b7b2a3de0bfb_12 e = .found ↔ (e check_b7b2a3de0bfb_12).applicable = .yes ∧
      (documented check_b7b2a3de0bfb_12 e check_b7b2a3de0bfb_12.first ∨ documented check_b7b2a3de0bfb_12 e check_b7b2a3de0bfb_12.second) :=
  found_iff check_b7b2a3de0bfb_12 e
example : tests check_b7b2a3de0bfb_12 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
