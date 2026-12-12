import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第五十八条（节选）　其他旅游经营者违反该款规定的，由工商行政管理部门或者有关部门依照《中华人民共和国消费者权益保护法》第五十六条规定予以处罚。
机关承办候选逐项核对
-/
def check_fbac4d2b03b2_58 : Rule :=
  ⟨"其他旅游经营者违反该款规定的，", "工商行政管理部门", "有关部门", "依照《中华人民共和国消费者权益保护法》第五十六条规定予以处罚"⟩
theorem rule_fbac4d2b03b2_58 (e : Evidence) :
    review check_fbac4d2b03b2_58 e = .found ↔ (e check_fbac4d2b03b2_58).applicable = .yes ∧
      (documented check_fbac4d2b03b2_58 e check_fbac4d2b03b2_58.first ∨ documented check_fbac4d2b03b2_58 e check_fbac4d2b03b2_58.second) :=
  found_iff check_fbac4d2b03b2_58 e
example : tests check_fbac4d2b03b2_58 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第十六条（节选）　对优秀残疾人创业者、优秀社会福利企业由政府或者有关部门给予表彰奖励。
机关承办候选逐项核对
-/
def check_074fdcd7c4ad_16 : Rule :=
  ⟨"对优秀残疾人创业者、优秀社会福利企业", "政府", "有关部门", "给予表彰奖励"⟩
theorem rule_074fdcd7c4ad_16 (e : Evidence) :
    review check_074fdcd7c4ad_16 e = .found ↔ (e check_074fdcd7c4ad_16).applicable = .yes ∧
      (documented check_074fdcd7c4ad_16 e check_074fdcd7c4ad_16.first ∨ documented check_074fdcd7c4ad_16 e check_074fdcd7c4ad_16.second) :=
  found_iff check_074fdcd7c4ad_16 e
example : tests check_074fdcd7c4ad_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三十三条（节选）　市及有关区（市）县人民政府水行政主管部门和其他有关部门及其工作人员，滥用职权、徇私舞弊、玩忽职守的，由其上级行政机关或者监察部门通报批评、责令改正，
机关承办候选逐项核对
-/
def check_0e48293ea89e_33 : Rule :=
  ⟨"市及有关区（市）县人民政府水行政主管部门和其他有关部门及其工作人员，滥用职权、徇私舞弊、玩忽职守的，", "其上级行政机关", "监察部门", "通报批评、责令改正"⟩
theorem rule_0e48293ea89e_33 (e : Evidence) :
    review check_0e48293ea89e_33 e = .found ↔ (e check_0e48293ea89e_33).applicable = .yes ∧
      (documented check_0e48293ea89e_33 e check_0e48293ea89e_33.first ∨ documented check_0e48293ea89e_33 e check_0e48293ea89e_33.second) :=
  found_iff check_0e48293ea89e_33 e
example : tests check_0e48293ea89e_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第三十八条（节选）　对已批准使用的海域，海域使用权人1年以上未开发利用的，由海洋行政主管部门或者其所属的中国海监机构责令限期开发利用；
机关承办候选逐项核对
-/
def check_b0d9c219fc9c_38 : Rule :=
  ⟨"对已批准使用的海域，海域使用权人1年以上未开发利用的，", "海洋行政主管部门", "其所属的中国海监机构", "责令限期开发利用"⟩
theorem rule_b0d9c219fc9c_38 (e : Evidence) :
    review check_b0d9c219fc9c_38 e = .found ↔ (e check_b0d9c219fc9c_38).applicable = .yes ∧
      (documented check_b0d9c219fc9c_38 e check_b0d9c219fc9c_38.first ∨ documented check_b0d9c219fc9c_38 e check_b0d9c219fc9c_38.second) :=
  found_iff check_b0d9c219fc9c_38 e
example : tests check_b0d9c219fc9c_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第五十七条（节选）　公共信用信息提供主体未按照本条例规定提供公共信用信息的，由其上级主管部门或者社会信用主管部门依照管理权限进行约谈，
机关承办候选逐项核对
-/
def check_d15e3820234d_57 : Rule :=
  ⟨"公共信用信息提供主体未按照本条例规定提供公共信用信息的，", "其上级主管部门", "社会信用主管部门", "依照管理权限进行约谈"⟩
theorem rule_d15e3820234d_57 (e : Evidence) :
    review check_d15e3820234d_57 e = .found ↔ (e check_d15e3820234d_57).applicable = .yes ∧
      (documented check_d15e3820234d_57 e check_d15e3820234d_57.first ∨ documented check_d15e3820234d_57 e check_d15e3820234d_57.second) :=
  found_iff check_d15e3820234d_57 e
example : tests check_d15e3820234d_57 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
