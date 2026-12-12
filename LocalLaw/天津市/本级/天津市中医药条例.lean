import Std

/- 《天津市中医药条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-09-27，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
-/

namespace LocalLaw.«天津市».«天津市中医药条例»

/- 原文
第五十二条　开展下列与中医药有关的评审、评估、鉴定活动时，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参与：
（一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
（二）中医医疗服务收费项目和价格标准的制定、调整；
（三）中医药专业技术职务任职资格评审；
（四）中医药医疗、教学、科研机构评审、评估；
（五）中医药科研项目评审、成果鉴定；
（六）其他与中医药评审、评估、鉴定有关的活动。
-/

/- 第五十二条列举活动的组织要求。开展条文所列活动，须成立相应专门组织或者有中医药专家参与。 -/
def reviewOrganizationSatisfied (listedActivity hasPanel hasExpert : Prop) : Prop :=
  listedActivity → hasPanel ∨ hasExpert

theorem listedReviewWithoutPanelRequiresExpert {listedActivity hasPanel hasExpert : Prop}
    (satisfied : reviewOrganizationSatisfied listedActivity hasPanel hasExpert)
    (listed : listedActivity) (noPanel : ¬ hasPanel) : hasExpert :=
  (satisfied listed).resolve_left noPanel

example : reviewOrganizationSatisfied True False True := by
  intro _
  exact Or.inr trivial

example : ¬ reviewOrganizationSatisfied True False False := by
  intro satisfied
  exact (satisfied trivial).elim id id

end LocalLaw.«天津市».«天津市中医药条例»
