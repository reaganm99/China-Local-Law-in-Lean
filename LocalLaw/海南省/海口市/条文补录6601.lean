import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十九条（节选）　交常务委员会审议的议案，由主任会议交有关专门委员会或者常务委员会有关工作机构审议、研究，
机关承办候选逐项核对
-/
def check_7088bbed4a44_29 : Rule :=
  ⟨"交常务委员会审议的议案，", "主任会议交有关专门委员会", "常务委员会有关工作机构", "审议、研究"⟩
theorem rule_7088bbed4a44_29 (e : Evidence) :
    review check_7088bbed4a44_29 e = .found ↔ (e check_7088bbed4a44_29).applicable = .yes ∧
      (documented check_7088bbed4a44_29 e check_7088bbed4a44_29.first ∨ documented check_7088bbed4a44_29 e check_7088bbed4a44_29.second) :=
  found_iff check_7088bbed4a44_29 e
example : tests check_7088bbed4a44_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
