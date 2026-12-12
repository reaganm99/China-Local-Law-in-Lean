import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第五十五条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_f0f6c9e5c15a_55 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_f0f6c9e5c15a_55 (e : Evidence) :
    review check_f0f6c9e5c15a_55 e = .found ↔ (e check_f0f6c9e5c15a_55).applicable = .yes ∧
      (documented check_f0f6c9e5c15a_55 e check_f0f6c9e5c15a_55.first ∨ documented check_f0f6c9e5c15a_55 e check_f0f6c9e5c15a_55.second) :=
  found_iff check_f0f6c9e5c15a_55 e
example : tests check_f0f6c9e5c15a_55 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
