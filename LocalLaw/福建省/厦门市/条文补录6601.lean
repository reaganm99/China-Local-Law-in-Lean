import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十八条（节选）　对代表建议、批评和意见办理工作成绩显著的承办单位和人员，由市人大常委会或者有关主管机关给予表彰。
机关承办候选逐项核对
-/
def check_f8b6c7fc22d6_38 : Rule :=
  ⟨"对代表建议、批评和意见办理工作成绩显著的承办单位和人员，", "市人大常委会", "有关主管机关", "给予表彰"⟩
theorem rule_f8b6c7fc22d6_38 (e : Evidence) :
    review check_f8b6c7fc22d6_38 e = .found ↔ (e check_f8b6c7fc22d6_38).applicable = .yes ∧
      (documented check_f8b6c7fc22d6_38 e check_f8b6c7fc22d6_38.first ∨ documented check_f8b6c7fc22d6_38 e check_f8b6c7fc22d6_38.second) :=
  found_iff check_f8b6c7fc22d6_38 e
example : tests check_f8b6c7fc22d6_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十七条（节选）　违背捐赠人意愿，进行劝募、摊派造成不良影响的，擅自改变捐赠款物、侨捐工程的性质、用途的，由其所在单位或者主管部门责令限期改正，
机关承办候选逐项核对
-/
def check_0d49b7259674_27 : Rule :=
  ⟨"违背捐赠人意愿，进行劝募、摊派造成不良影响的，擅自改变捐赠款物、侨捐工程的性质、用途的，", "其所在单位", "主管部门", "责令限期改正"⟩
theorem rule_0d49b7259674_27 (e : Evidence) :
    review check_0d49b7259674_27 e = .found ↔ (e check_0d49b7259674_27).applicable = .yes ∧
      (documented check_0d49b7259674_27 e check_0d49b7259674_27.first ∨ documented check_0d49b7259674_27 e check_0d49b7259674_27.second) :=
  found_iff check_0d49b7259674_27 e
example : tests check_0d49b7259674_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
