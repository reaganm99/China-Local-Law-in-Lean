import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四十六条（节选）　自治州人民代表大会常务委员会组成人员、专门委员会组成人员的自治州人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_ff1f610a09ca_46 : Rule :=
  ⟨"自治州人民代表大会常务委员会组成人员、专门委员会组成人员的自治州人民代表大会代表职务被原选举单位罢免的，其常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_ff1f610a09ca_46 (e : Evidence) :
    review check_ff1f610a09ca_46 e = .found ↔ (e check_ff1f610a09ca_46).applicable = .yes ∧
      (documented check_ff1f610a09ca_46 e check_ff1f610a09ca_46.first ∨ documented check_ff1f610a09ca_46 e check_ff1f610a09ca_46.second) :=
  found_iff check_ff1f610a09ca_46 e
example : tests check_ff1f610a09ca_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
