import Std

/- 《河北省实施《中华人民共和国招标投标法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国招标投标法》办法»

/- 原文
第十二条　依法必须进行招标的项目，招标人自行办理招标事宜的，应当向有关行政监督部门备案。
招标人自行办理招标事宜的，应当具有编制招标文件和组织评标的能力，具体包括：
（一）具有与招标项目规模和复杂程度相适应的专业技术力量；
（二）设有专门的招标机构或者拥有三名以上专职招标业务人员；
（三）熟悉和掌握招标投标法律、法规。
不具备前款规定条件之一的，招标人应当委托具有相应能力的招标代理机构办理招标事宜。
-/

/- 第二款及第三款。自行招标能力要求专业技术力量、机构或三名以上专职人员以及熟悉法规，缺一项则须委托适格代理机构 -/
def selfTenderCapable (technical dedicatedOffice : Prop) (staff : Nat) (knowsLaws : Prop) : Prop :=
  technical ∧ (dedicatedOffice ∨ 3 ≤ staff) ∧ knowsLaws

def mustDelegate (technical dedicatedOffice : Prop) (staff : Nat) (knowsLaws : Prop) : Prop :=
  ¬ selfTenderCapable technical dedicatedOffice staff knowsLaws

theorem mustDelegateWithTooFewStaff {technical dedicatedOffice knowsLaws : Prop} {staff : Nat}
    (noOffice : ¬ dedicatedOffice) (short : staff < 3) :
    mustDelegate technical dedicatedOffice staff knowsLaws := by
  intro capable
  exact capable.2.1.elim noOffice (Nat.not_le_of_gt short)

example : mustDelegate True False 2 True := by unfold mustDelegate selfTenderCapable; decide
example : ¬ mustDelegate True False 3 True := by unfold mustDelegate selfTenderCapable; decide

/- 原文
第二十六条　评标委员会由招标人负责组建。
依法必须进行招标的项目，评标委员会由招标人或者其委托的招标代理机构熟悉相关业务的代表以及有关技术、经济等方面的专家组成，成员人数为五人以上单数，其中技术、经济等方面的专家不得少于成员总数的三分之二。
评标委员会成员的名单在中标结果确定前应当保密。
-/

/- 第二款人数与专家比例。依法必须招标的项目，评标委员会至少五名成员且人数为单数，专家不少于成员总数的三分之二 -/
def committeeCountsMeetRequirements (members experts : Nat) : Prop :=
  5 ≤ members ∧ members % 2 = 1 ∧ 2 * members ≤ 3 * experts

theorem fiveMemberCommitteeNeedsFourExperts {experts : Nat}
    (counts : committeeCountsMeetRequirements 5 experts) : 4 ≤ experts := by
  have ratio := counts.2.2
  omega

example : committeeCountsMeetRequirements 5 4 := by unfold committeeCountsMeetRequirements; decide
example : ¬ committeeCountsMeetRequirements 5 3 := by unfold committeeCountsMeetRequirements; decide
example : ¬ committeeCountsMeetRequirements 6 4 := by unfold committeeCountsMeetRequirements; decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国招标投标法》办法»
