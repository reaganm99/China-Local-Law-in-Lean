import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四十三条（节选）　列入市人民代表大会或者常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议或者暂不付表决的，由代表大会主席团或者常务委员会主任会议决定。
机关承办候选逐项核对
-/
def check_a7ab5fc4ae73_43 : Rule :=
  ⟨"列入市人民代表大会或者常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，需要搁置审议或者暂不付表决的，", "代表大会主席团", "常务委员会主任会议", "决定"⟩
theorem rule_a7ab5fc4ae73_43 (e : Evidence) :
    review check_a7ab5fc4ae73_43 e = .found ↔ (e check_a7ab5fc4ae73_43).applicable = .yes ∧
      (documented check_a7ab5fc4ae73_43 e check_a7ab5fc4ae73_43.first ∨ documented check_a7ab5fc4ae73_43 e check_a7ab5fc4ae73_43.second) :=
  found_iff check_a7ab5fc4ae73_43 e
example : tests check_a7ab5fc4ae73_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第十八条（节选）　首次业主大会工作经费由建设单位或者原产权单位承担。
机关承办候选逐项核对
-/
def check_376494846322_18 : Rule :=
  ⟨"首次业主大会工作经费", "建设单位", "原产权单位", "承担"⟩
theorem rule_376494846322_18 (e : Evidence) :
    review check_376494846322_18 e = .found ↔ (e check_376494846322_18).applicable = .yes ∧
      (documented check_376494846322_18 e check_376494846322_18.first ∨ documented check_376494846322_18 e check_376494846322_18.second) :=
  found_iff check_376494846322_18 e
example : tests check_376494846322_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
