import Std

/- 《天津市妇女权益保障条例》
天津市人民代表大会常务委员会 · 索引公布日 2025-09-24，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
-/

namespace LocalLaw.«天津市».«本级».«天津市妇女权益保障条例»

/- 原文
第三十六条　用人单位在招录（聘）人员时，应当向妇女提供平等的就业机会和职业待遇，除国家另有规定外，不得实施下列行为：
（一）限定为男性或者规定男性优先；
（二）除个人基本信息外，进一步询问或者调查女性求职者的婚育情况；
（三）将妊娠测试作为入职体检项目；
（四）将限制结婚、生育或者婚姻、生育状况作为录（聘）用条件；
（五）其他以性别为由拒绝录（聘）用妇女或者差别化地提高对妇女录（聘）用标准的行为。
-/

/- 招录（聘）中的第一项、第四项限制。用人单位招录（聘）时，无国家另行规定，不得限定为男性、规定男性优先或把限制结婚、生育或婚姻、生育状况作为录（聘）用条件 -/
def prohibitedRecruitmentRestriction (recruiting nationalException menOnly
    menPreferred marriageOrChildbearingCondition : Bool) : Bool :=
  recruiting && !nationalException && (menOnly || menPreferred || marriageOrChildbearingCondition)

theorem malePreferenceProhibitedInCoveredRecruitment (menOnly familyCondition : Bool) :
    prohibitedRecruitmentRestriction true false menOnly true familyCondition = true := by
  simp [prohibitedRecruitmentRestriction]

example : prohibitedRecruitmentRestriction true false false false true = true := by decide
example : prohibitedRecruitmentRestriction true true true true false = false := by decide
example : prohibitedRecruitmentRestriction false false true false false = false := by decide

/- 原文
第四十七条　妇女对夫妻共同财产享有与其配偶平等的占有、使用、收益、处分的权利，不受双方收入状况等情形的影响。
对夫妻共同所有的不动产以及可以联名登记的动产，女方有权要求在权属证书上记载其姓名；认为记载的权利人、标的物、权利比例等事项有错误的，有权依法申请更正登记或者异议登记，有关机构应当按照其申请依法办理相应登记手续。
-/

/- 第二款权属证书记名。女方有权要求在夫妻共同所有的不动产以及可以联名登记的夫妻共同所有的动产权属证书上记载其姓名 -/
def mayRequestNameOnTitle (jointlyOwned immovable movableJointRegistrationAvailable : Bool) :
    Bool :=
  jointlyOwned && (immovable || movableJointRegistrationAvailable)

theorem jointRealPropertySupportsNameRequest (movableJointRegistrationAvailable : Bool) :
    mayRequestNameOnTitle true true movableJointRegistrationAvailable = true := by
  simp [mayRequestNameOnTitle]

example : mayRequestNameOnTitle true false true = true := by decide
example : mayRequestNameOnTitle true false false = false := by decide
example : mayRequestNameOnTitle false true false = false := by decide

/- 原文
第五十条　村民自治章程、村规民约，村民会议、村民代表会议、农村集体经济组织成员（代表）大会的决定以及其他涉及村民利益事项的决定，不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
-/

/- 村规民约等侵害农村集体经济组织权益的禁止规则。村民自治章程、村规民约及条文所列决定不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由侵害其在农村集体经济组织中的权益 -/
def prohibitedCollectiveRightsDecision (coveredInstrument harmsCollectiveRights
    unmarried married divorced widowed householdWithoutMan : Bool) : Bool :=
  coveredInstrument && harmsCollectiveRights
    && (unmarried || married || divorced || widowed || householdWithoutMan)

theorem widowhoodBasedHarmIsProhibited (unmarried married divorced householdWithoutMan : Bool) :
    prohibitedCollectiveRightsDecision true true unmarried married divorced true
      householdWithoutMan = true := by
  simp [prohibitedCollectiveRightsDecision]

example : prohibitedCollectiveRightsDecision true true false false false false true = true := by
  decide
example : prohibitedCollectiveRightsDecision true false false false false true false = false := by
  decide

end LocalLaw.«天津市».«本级».«天津市妇女权益保障条例»
