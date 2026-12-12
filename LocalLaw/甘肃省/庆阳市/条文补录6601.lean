import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第十四条（节选）　首次业主大会会议经费由建设单位或者原产权单位承担。
机关承办候选逐项核对
-/
def check_e39cb1f0f207_14 : Rule :=
  ⟨"首次业主大会会议经费", "建设单位", "原产权单位", "承担"⟩
theorem rule_e39cb1f0f207_14 (e : Evidence) :
    review check_e39cb1f0f207_14 e = .found ↔ (e check_e39cb1f0f207_14).applicable = .yes ∧
      (documented check_e39cb1f0f207_14 e check_e39cb1f0f207_14.first ∨ documented check_e39cb1f0f207_14 e check_e39cb1f0f207_14.second) :=
  found_iff check_e39cb1f0f207_14 e
example : tests check_e39cb1f0f207_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十一条（节选）　尚未成立业主大会和业主委员会的物业管理区域，由街道办事处或者乡（镇）人民政府负责组建物业管理委员会。
机关承办候选逐项核对
-/
def check_e39cb1f0f207_31 : Rule :=
  ⟨"尚未成立业主大会和业主委员会的物业管理区域，", "街道办事处", "乡（镇）人民政府", "负责组建物业管理委员会"⟩
theorem rule_e39cb1f0f207_31 (e : Evidence) :
    review check_e39cb1f0f207_31 e = .found ↔ (e check_e39cb1f0f207_31).applicable = .yes ∧
      (documented check_e39cb1f0f207_31 e check_e39cb1f0f207_31.first ∨ documented check_e39cb1f0f207_31 e check_e39cb1f0f207_31.second) :=
  found_iff check_e39cb1f0f207_31 e
example : tests check_e39cb1f0f207_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
