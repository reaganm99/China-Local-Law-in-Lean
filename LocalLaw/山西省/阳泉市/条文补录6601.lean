import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第四十二条（节选）　需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，由分组会议或者全体会议进行审议。
会议承办候选逐项核对
-/
def check_88a1a68cbcbc_42 : Rule :=
  ⟨"需要经常务委员会会议第三次审议的法规案，常务委员会会议第三次审议时，在全体会议上听取法制委员会审议结果的报告后，", "分组会议", "全体会议", "进行审议"⟩
theorem rule_88a1a68cbcbc_42 (e : Evidence) :
    review check_88a1a68cbcbc_42 e = .found ↔ (e check_88a1a68cbcbc_42).applicable = .yes ∧
      (documented check_88a1a68cbcbc_42 e check_88a1a68cbcbc_42.first ∨ documented check_88a1a68cbcbc_42 e check_88a1a68cbcbc_42.second) :=
  found_iff check_88a1a68cbcbc_42 e
example : tests check_88a1a68cbcbc_42 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
