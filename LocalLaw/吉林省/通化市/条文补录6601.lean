import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十六条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_cad2e06e1f75_46 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会组成人员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_cad2e06e1f75_46 (e : Evidence) :
    review check_cad2e06e1f75_46 e = .found ↔ (e check_cad2e06e1f75_46).applicable = .yes ∧
      (documented check_cad2e06e1f75_46 e check_cad2e06e1f75_46.first ∨ documented check_cad2e06e1f75_46 e check_cad2e06e1f75_46.second) :=
  found_iff check_cad2e06e1f75_46 e
example : tests check_cad2e06e1f75_46 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第六十五条（节选）　未售出的房屋维修、更新和改造，由建设单位或者产权单位按照房屋专有面积的比例分摊相应费用。
机关承办候选逐项核对
-/
def check_60b93c32470a_65 : Rule :=
  ⟨"未售出的房屋维修、更新和改造，", "建设单位", "产权单位", "按照房屋专有面积的比例分摊相应费用"⟩
theorem rule_60b93c32470a_65 (e : Evidence) :
    review check_60b93c32470a_65 e = .found ↔ (e check_60b93c32470a_65).applicable = .yes ∧
      (documented check_60b93c32470a_65 e check_60b93c32470a_65.first ∨ documented check_60b93c32470a_65 e check_60b93c32470a_65.second) :=
  found_iff check_60b93c32470a_65 e
example : tests check_60b93c32470a_65 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
