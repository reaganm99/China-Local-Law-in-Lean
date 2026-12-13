import Std

/- 《山西省私营企业工会条例》
山西省人民代表大会常务委员会 · 索引公布日 1999-11-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
-/

namespace LocalLaw.«山西省».«本级».«山西省私营企业工会条例»

/- 原文
第六条　私营企业职工有权依照《中华人民共和国工会法》和《中国工会章程》组织和参加工会，任何单位和个人不得阻挠、干涉。
私营企业中以工资收入为主要生活来源的职工，承认工会章程，均可自愿加入工会;在原单位已加入工会组织的，私营企业工会应当承认其会员资格。
-/

/- 第二款：入会资格与既有会员资格。以工资为主要生活来源且承认章程的职工可以自愿入会，已在原单位入会的职工享有会员资格获承认的权利 -/
def voluntaryMembershipEligible (mainIncomeIsWages acceptsUnionCharter : Bool) : Bool :=
  mainIncomeIsWages && acceptsUnionCharter

def membershipRights (mainIncomeIsWages acceptsUnionCharter previouslyJoined : Bool) : Bool × Bool :=
  (voluntaryMembershipEligible mainIncomeIsWages acceptsUnionCharter, previouslyJoined)

theorem priorMembershipRequiresRecognition (acceptsCharter : Bool) :
    (membershipRights false acceptsCharter true).2 = true := rfl

example : membershipRights true true false = (true, false) := by decide
example : membershipRights true false false = (false, false) := by decide

/- 原文
第二十六条　私营企业工会主席、副主席任期未满时，不得随意变动其主席、副主席职务。因工作需要变动时，应当征得本企业工会委员会和上一级工会的同意。
私营企业工会主席、副主席任期内，除法定事由外，企业提前与其解除劳动合同的，应当征得本企业工会委员会和上一级工会同意。
-/

/- 第二款：提前解除劳动合同的工会同意。主席或副主席任期内提前解除劳动合同且无法定事由时，须取得本企业工会委员会和上一级工会同意 -/
def meetsTerminationConsentRule
    (officerInTerm earlyTermination statutoryGround committeeConsent higherUnionConsent : Bool) : Bool :=
  !(officerInTerm && earlyTermination && !statutoryGround) || (committeeConsent && higherUnionConsent)

theorem earlyTerminationNeedsHigherUnionConsent :
    meetsTerminationConsentRule true true false true false = false := by decide

example : meetsTerminationConsentRule true true false true true = true := by decide
example : meetsTerminationConsentRule true true false false true = false := by decide
example : meetsTerminationConsentRule true true true false false = true := by decide

end LocalLaw.«山西省».«本级».«山西省私营企业工会条例»
