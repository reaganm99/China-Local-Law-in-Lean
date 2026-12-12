import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十八条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_e0cec71978f7_48 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_e0cec71978f7_48 (e : Evidence) :
    review check_e0cec71978f7_48 e = .found ↔ (e check_e0cec71978f7_48).applicable = .yes ∧
      (documented check_e0cec71978f7_48 e check_e0cec71978f7_48.first ∨ documented check_e0cec71978f7_48 e check_e0cec71978f7_48.second) :=
  found_iff check_e0cec71978f7_48 e
example : tests check_e0cec71978f7_48 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
