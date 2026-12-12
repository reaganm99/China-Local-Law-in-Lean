import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十八条（节选）　市人民政府提出的法规案，由市人民政府有关部门或者人民团体负责起草；
机关承办候选逐项核对
-/
def check_0ce8f41ab7e1_18 : Rule :=
  ⟨"市人民政府提出的法规案，", "市人民政府有关部门", "人民团体", "负责起草"⟩
theorem rule_0ce8f41ab7e1_18 (e : Evidence) :
    review check_0ce8f41ab7e1_18 e = .found ↔ (e check_0ce8f41ab7e1_18).applicable = .yes ∧
      (documented check_0ce8f41ab7e1_18 e check_0ce8f41ab7e1_18.first ∨ documented check_0ce8f41ab7e1_18 e check_0ce8f41ab7e1_18.second) :=
  found_iff check_0ce8f41ab7e1_18 e
example : tests check_0ce8f41ab7e1_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十七条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门或者所在单位责令改正，
机关承办候选逐项核对
-/
def check_7f85c67e7fd1_27 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，", "其上级主管部门", "所在单位", "责令改正"⟩
theorem rule_7f85c67e7fd1_27 (e : Evidence) :
    review check_7f85c67e7fd1_27 e = .found ↔ (e check_7f85c67e7fd1_27).applicable = .yes ∧
      (documented check_7f85c67e7fd1_27 e check_7f85c67e7fd1_27.first ∨ documented check_7f85c67e7fd1_27 e check_7f85c67e7fd1_27.second) :=
  found_iff check_7f85c67e7fd1_27 e
example : tests check_7f85c67e7fd1_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第三十三条（节选）　国家机关及其工作人员在生活垃圾分类管理工作中不履行或者不正确履行职责的，由其上级主管部门或者所在单位责令改正，
机关承办候选逐项核对
-/
def check_d0bb90d4f38e_33 : Rule :=
  ⟨"国家机关及其工作人员在生活垃圾分类管理工作中不履行或者不正确履行职责的，", "其上级主管部门", "所在单位", "责令改正"⟩
theorem rule_d0bb90d4f38e_33 (e : Evidence) :
    review check_d0bb90d4f38e_33 e = .found ↔ (e check_d0bb90d4f38e_33).applicable = .yes ∧
      (documented check_d0bb90d4f38e_33 e check_d0bb90d4f38e_33.first ∨ documented check_d0bb90d4f38e_33 e check_d0bb90d4f38e_33.second) :=
  found_iff check_d0bb90d4f38e_33 e
example : tests check_d0bb90d4f38e_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
