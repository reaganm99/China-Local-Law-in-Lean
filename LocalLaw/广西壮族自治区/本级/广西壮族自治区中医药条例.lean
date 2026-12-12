import Std

/- 《广西壮族自治区中医药条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-05-26，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区中医药条例»

/- 原文
第十一条　县级以上人民政府应当统筹安排中医医疗机构的设置和布局，并将中医医疗机构建设纳入医疗机构设置规划。
以壮族、瑶族等少数民族为主的少数民族聚居区县级以上人民政府应当将有民族特色和优势的医疗机构的设置和布局纳入医疗机构设置规划。
设区的市人民政府应当至少举办一所三级中医医疗机构；县级人民政府应当至少举办一所中医医院。
合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药主管部门的意见。
-/

/- 政府举办的中医医疗机构调整。合并、撤销或者改变政府举办机构的中医医疗性质，应征求上一级政府中医药主管部门意见。 -/
inductive InstitutionChange where
  | merger | withdrawal | changeOfMedicalNature | other

def consultationRequired (governmentRun : Bool) (change : InstitutionChange) : Bool :=
  governmentRun && (match change with
    | .merger | .withdrawal | .changeOfMedicalNature => true
    | .other => false)

theorem withdrawal_requires_consultation :
    consultationRequired true .withdrawal = true := rfl

example : consultationRequired true .changeOfMedicalNature = true := rfl
example : consultationRequired false .merger = false := rfl
example : consultationRequired true .other = false := rfl

/- 原文
第三十九条　县级以上人民政府知识产权管理部门应当加强对中医药知识产权的管理和保护工作，指导和帮助相关组织或者个人申请中医药专利、地理标志产品、植物新品种、注册商标等知识产权。
中医药的知识产权可以依法转让，也可以作价出资，参与开发和分配。
未经权利人许可，任何单位和个人不得披露、使用或者许可他人使用权利人的中医药知识产权。
-/

/- 中医药知识产权的权利人许可。未经权利人许可，不得披露、使用或者许可他人使用其知识产权。 -/
def prohibitedRightsConduct (ownerConsent disclosure use sublicense : Bool) : Bool :=
  !ownerConsent && (disclosure || use || sublicense)

theorem unapproved_sublicensing_is_prohibited (disclosure use : Bool) :
    prohibitedRightsConduct false disclosure use true = true := by
  cases disclosure <;> cases use <;> rfl

example : prohibitedRightsConduct false true false false = true := rfl
example : prohibitedRightsConduct true false true false = false := rfl
example : prohibitedRightsConduct false false false false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区中医药条例»
