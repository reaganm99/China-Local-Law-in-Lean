import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第二十九条（节选）　在虹山湖公园保护和管理工作中，市、区人民政府和有关行政主管部门、虹山湖公园管理机构及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，造成生态环境、人文景观、公共设施破坏的，由上级主管机关或者监察机关责令改正，
机关承办候选逐项核对
-/
def check_5948e66cd92b_29 : Rule :=
  ⟨"在虹山湖公园保护和管理工作中，市、区人民政府和有关行政主管部门、虹山湖公园管理机构及其工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊，造成生态环境、人文景观、公共设施破坏的，", "上级主管机关", "监察机关", "责令改正"⟩
theorem rule_5948e66cd92b_29 (e : Evidence) :
    review check_5948e66cd92b_29 e = .found ↔ (e check_5948e66cd92b_29).applicable = .yes ∧
      (documented check_5948e66cd92b_29 e check_5948e66cd92b_29.first ∨ documented check_5948e66cd92b_29 e check_5948e66cd92b_29.second) :=
  found_iff check_5948e66cd92b_29 e
example : tests check_5948e66cd92b_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
