import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第三十二条（节选）　骗取专利表彰或者奖励的，由相关人民政府或者管理专利工作的部门撤销奖励，
机关承办候选逐项核对
-/
def check_a1bbd7e17e95_32 : Rule :=
  ⟨"骗取专利表彰或者奖励的，", "相关人民政府", "管理专利工作的部门", "撤销奖励"⟩
theorem rule_a1bbd7e17e95_32 (e : Evidence) :
    review check_a1bbd7e17e95_32 e = .found ↔ (e check_a1bbd7e17e95_32).applicable = .yes ∧
      (documented check_a1bbd7e17e95_32 e check_a1bbd7e17e95_32.first ∨ documented check_a1bbd7e17e95_32 e check_a1bbd7e17e95_32.second) :=
  found_iff check_a1bbd7e17e95_32 e
example : tests check_a1bbd7e17e95_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第二十二条（节选）　司法行政部门不履行本条例规定的职责，影响本辖区内法制宣传教育工作正常进行的，由其上级主管机关或者同级人民政府予以通报批评；
机关承办候选逐项核对
-/
def check_745bc3093c10_22 : Rule :=
  ⟨"司法行政部门不履行本条例规定的职责，影响本辖区内法制宣传教育工作正常进行的，", "其上级主管机关", "同级人民政府", "予以通报批评"⟩
theorem rule_745bc3093c10_22 (e : Evidence) :
    review check_745bc3093c10_22 e = .found ↔ (e check_745bc3093c10_22).applicable = .yes ∧
      (documented check_745bc3093c10_22 e check_745bc3093c10_22.first ∨ documented check_745bc3093c10_22 e check_745bc3093c10_22.second) :=
  found_iff check_745bc3093c10_22 e
example : tests check_745bc3093c10_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
