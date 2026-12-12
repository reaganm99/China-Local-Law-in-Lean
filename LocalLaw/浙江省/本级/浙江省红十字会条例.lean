import Std

/- 《浙江省红十字会条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-12-21，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省红十字会条例»

/- 原文
第九条　本省行政区域内，承认中国红十字会章程并缴纳会费的中华人民共和国公民，可以自愿参加红十字会。
企业事业单位及有关团体通过申请可以成为红十字会的团体会员。
会员应当履行会员义务，并享有会员权利。
-/

/- 第一款个人会员。本省范围、中华人民共和国公民、承认章程、缴纳会费和自愿参加作为个人申请的条件 -/
def individualMembershipAllowed (inProvince citizen acceptsCharter paidDues voluntary : Bool) : Bool :=
  inProvince && citizen && acceptsCharter && paidDues && voluntary
theorem noIndividualMembershipWithoutDues (inProvince citizen acceptsCharter voluntary : Bool) :
    individualMembershipAllowed inProvince citizen acceptsCharter false voluntary = false := by
  cases inProvince <;> cases citizen <;> cases acceptsCharter <;> rfl
example : individualMembershipAllowed true true true true true = true := by decide
example : individualMembershipAllowed true true false true true = false := by decide

/- 原文
第四十四条　捐赠人有权查询、复制其捐赠财产管理、使用的有关资料，红十字会应当及时主动向捐赠人反馈有关情况。
红十字会擅自违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向民政部门投诉、举报或者向人民法院提起诉讼。
-/

/- 第二款救济条件。擅自偏离募捐方案、捐赠人意愿或者协议用途且滥用财产可要求改正，拒不改正时可投诉、举报或者起诉 -/
def donorCorrectionAllowed (unauthorizedMisuse violatesPlan violatesIntent violatesAgreement : Bool) : Bool :=
  unauthorizedMisuse && (violatesPlan || violatesIntent || violatesAgreement)
def donorEscalationAllowed (unauthorizedMisuse violatesPlan violatesIntent violatesAgreement refusedCorrection : Bool) : Bool :=
  donorCorrectionAllowed unauthorizedMisuse violatesPlan violatesIntent violatesAgreement && refusedCorrection
theorem noEscalationWithoutRefusal (misuse plan intent agreement : Bool) :
    donorEscalationAllowed misuse plan intent agreement false = false := by
  simp [donorEscalationAllowed]
example : donorEscalationAllowed true false true false true = true := by decide
example : donorEscalationAllowed true false false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省红十字会条例»
