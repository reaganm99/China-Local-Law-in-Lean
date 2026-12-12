import Std

/- 《江苏省司法鉴定管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2016-12-02，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
-/

namespace LocalLaw.«江苏省».«本级».«江苏省司法鉴定管理条例»

/- 原文
第十条　个人申请从事司法鉴定业务的，应当品行良好，遵守法律、法规和社会公德，并具备下列条件之一：
（一）具有与所申请从事的司法鉴定业务相关的高级专业技术职称；
（二）具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；
（三）具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。
-/

/- 个人申请资格。品行和守法要求之外，满足职称、五年从业路径或十年技能路径之一。 -/
def personalEligibility (goodConduct compliant senior licensed degree skilled : Bool)
    (years : Nat) : Bool :=
  goodConduct && compliant &&
    (senior || ((licensed || degree) && decide (5 ≤ years)) ||
      (decide (10 ≤ years) && skilled))

theorem qualificationWithFiveYears (senior degree skilled : Bool) (years : Nat)
    (h : 5 ≤ years) :
    personalEligibility true true senior true degree skilled years = true := by
  simp [personalEligibility, h]

example : personalEligibility true true false false true false 5 = true := by decide
example : personalEligibility true true false true false false 4 = false := by decide
example : personalEligibility false true true false false true 10 = false := by decide

/- 原文
第四十一条　案件当事人或者其他利害关系人对鉴定人、鉴定机构的下列行为，可以向司法行政部门投诉：
（一）超出登记的业务范围从事司法鉴定活动；
（二）违反司法鉴定程序规则和技术规范；
（三）因不负责任给当事人合法权益造成损失；
（四）鉴定机构无正当理由拒绝接受司法鉴定委托；
（五）鉴定人经人民法院通知，无正当理由拒绝出庭作证；
（六）鉴定人故意作出虚假鉴定；
（七）违反司法鉴定管理规定的其他行为。
-/

/- 超出登记范围的投诉。案件当事人或其他利害关系人可向司法行政部门投诉超出登记范围的鉴定活动。 -/
def mayComplainOutsideScope (caseParty interestedPerson appraisalActivity outsideScope : Bool) :
    Bool :=
  (caseParty || interestedPerson) && appraisalActivity && outsideScope

theorem partyMayComplainOutsideScope (interestedPerson : Bool) :
    mayComplainOutsideScope true interestedPerson true true = true := by
  simp [mayComplainOutsideScope]

example : mayComplainOutsideScope false true true true = true := by decide
example : mayComplainOutsideScope false false true true = false := by decide
example : mayComplainOutsideScope true false true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省司法鉴定管理条例»
