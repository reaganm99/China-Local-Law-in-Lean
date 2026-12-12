import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第四十三条（节选）　市人民代表大会常务委员会组成人员、市人民代表大会各专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，或者其代表资格终止的，其市人民代表大会常务委员会组成人员、市人民代表大会各专门委员会组成人员职务相应撤销或者免除，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_ebd26707a46a_43 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、市人民代表大会各专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，或者其代表资格终止的，其市人民代表大会常务委员会组成人员、市人民代表大会各专门委员会组成人员职务相应撤销或者免除，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_ebd26707a46a_43 (e : Evidence) :
    review check_ebd26707a46a_43 e = .found ↔ (e check_ebd26707a46a_43).applicable = .yes ∧
      (documented check_ebd26707a46a_43 e check_ebd26707a46a_43.first ∨ documented check_ebd26707a46a_43 e check_ebd26707a46a_43.second) :=
  found_iff check_ebd26707a46a_43 e
example : tests check_ebd26707a46a_43 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
