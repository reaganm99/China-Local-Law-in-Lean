import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十三条（节选）　市人大常委会组成人员对执法检查报告的审议意见，由组织执法检查的市人民代表大会有关专门委员会或者市人大常委会有关工作机构负责收集整理，
机关承办候选逐项核对
-/
def check_a497df2b440f_23 : Rule :=
  ⟨"市人大常委会组成人员对执法检查报告的审议意见，", "组织执法检查的市人民代表大会有关专门委员会", "市人大常委会有关工作机构", "负责收集整理"⟩
theorem rule_a497df2b440f_23 (e : Evidence) :
    review check_a497df2b440f_23 e = .found ↔ (e check_a497df2b440f_23).applicable = .yes ∧
      (documented check_a497df2b440f_23 e check_a497df2b440f_23.first ∨ documented check_a497df2b440f_23 e check_a497df2b440f_23.second) :=
  found_iff check_a497df2b440f_23 e
example : tests check_a497df2b440f_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十七条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由市人民代表大会主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_64f67de40245_47 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "市人民代表大会主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_64f67de40245_47 (e : Evidence) :
    review check_64f67de40245_47 e = .found ↔ (e check_64f67de40245_47).applicable = .yes ∧
      (documented check_64f67de40245_47 e check_64f67de40245_47.first ∨ documented check_64f67de40245_47 e check_64f67de40245_47.second) :=
  found_iff check_64f67de40245_47 e
example : tests check_64f67de40245_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
