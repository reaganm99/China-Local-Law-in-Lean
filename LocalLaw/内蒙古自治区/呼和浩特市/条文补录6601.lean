import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十四条（节选）　立法规划和立法计划在执行中需要根据实际情况作出调整的，由有关机关或者部门提出调整报告，
机关承办候选逐项核对
-/
def check_6d9f1df4566d_14 : Rule :=
  ⟨"立法规划和立法计划在执行中需要根据实际情况作出调整的，", "有关机关", "部门", "提出调整报告"⟩
theorem rule_6d9f1df4566d_14 (e : Evidence) :
    review check_6d9f1df4566d_14 e = .found ↔ (e check_6d9f1df4566d_14).applicable = .yes ∧
      (documented check_6d9f1df4566d_14 e check_6d9f1df4566d_14.first ∨ documented check_6d9f1df4566d_14 e check_6d9f1df4566d_14.second) :=
  found_iff check_6d9f1df4566d_14 e
example : tests check_6d9f1df4566d_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十一条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_c55ad1cb84af_51 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_c55ad1cb84af_51 (e : Evidence) :
    review check_c55ad1cb84af_51 e = .found ↔ (e check_c55ad1cb84af_51).applicable = .yes ∧
      (documented check_c55ad1cb84af_51 e check_c55ad1cb84af_51.first ∨ documented check_c55ad1cb84af_51 e check_c55ad1cb84af_51.second) :=
  found_iff check_c55ad1cb84af_51 e
example : tests check_c55ad1cb84af_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第四十七条（节选）　违反本条例第三十五条规定，供热单位不按规定收费或者未向热用户出具税务部门统一监制的票据的，由市人民政府价格主管部门或者税务主管部门按有关规定予以处罚。
机关承办候选逐项核对
-/
def check_56ef24c27cfe_47 : Rule :=
  ⟨"违反本条例第三十五条规定，供热单位不按规定收费或者未向热用户出具税务部门统一监制的票据的，", "市人民政府价格主管部门", "税务主管部门", "按有关规定予以处罚"⟩
theorem rule_56ef24c27cfe_47 (e : Evidence) :
    review check_56ef24c27cfe_47 e = .found ↔ (e check_56ef24c27cfe_47).applicable = .yes ∧
      (documented check_56ef24c27cfe_47 e check_56ef24c27cfe_47.first ∨ documented check_56ef24c27cfe_47 e check_56ef24c27cfe_47.second) :=
  found_iff check_56ef24c27cfe_47 e
example : tests check_56ef24c27cfe_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
