import Std

/- 《银川市预防和制止家庭暴力条例》
银川市人民代表大会常务委员会 · 索引公布日 2009-11-26，施行日 2010-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市预防和制止家庭暴力条例»

/- 原文
第一条　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护家庭和睦和社会稳定，根据有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 条例所列保护和维护目的。预防和制止家庭暴力、保护家庭成员合法权益、维护家庭和睦、维护社会稳定均应满足。 -/
def familyProtectionObjectives (preventAndStopViolence protectLawfulRights preserveFamilyHarmony maintainSocialStability : Bool) : Bool :=
  preventAndStopViolence && protectLawfulRights && preserveFamilyHarmony && maintainSocialStability

theorem familyProtectionObjectives_iff (preventAndStopViolence protectLawfulRights preserveFamilyHarmony maintainSocialStability : Bool) :
    familyProtectionObjectives preventAndStopViolence protectLawfulRights preserveFamilyHarmony maintainSocialStability = true ↔ preventAndStopViolence = true ∧ protectLawfulRights = true ∧ preserveFamilyHarmony = true ∧ maintainSocialStability = true := by
  simp [familyProtectionObjectives, Bool.and_eq_true, and_assoc]

example : familyProtectionObjectives true true true true = true := by decide
example : familyProtectionObjectives false true true true = false := by decide

/- 原文
第二条　本条例所称家庭暴力，是指行为人以殴打、捆绑、残害、强行限制人身自由或者其他手段，给其家庭成员的身体、精神等方面造成一定伤害后果的行为。
本条例所称家庭成员，包括配偶、子女、父母、兄弟姐妹、祖父母、外祖父母、孙子女（外孙子女）、儿媳（女婿）、公婆（岳父母）等成员。
-/

/- 定义中的家庭成员关系和伤害后果。属于条文所称行为、对象为家庭成员、造成身体或精神等方面的伤害后果均应满足。 -/
def domesticViolenceScope (coveredConduct familyMemberAffected bodilyOrMentalHarm : Bool) : Bool :=
  coveredConduct && familyMemberAffected && bodilyOrMentalHarm

theorem domesticViolenceScope_iff (coveredConduct familyMemberAffected bodilyOrMentalHarm : Bool) :
    domesticViolenceScope coveredConduct familyMemberAffected bodilyOrMentalHarm = true ↔ coveredConduct = true ∧ familyMemberAffected = true ∧ bodilyOrMentalHarm = true := by
  simp [domesticViolenceScope, Bool.and_eq_true, and_assoc]

example : domesticViolenceScope true true true = true := by decide
example : domesticViolenceScope false true true = false := by decide

/- 原文
第三条　预防和制止家庭暴力应当贯彻预防为主、综合治理的方针，实行教育和惩罚相结合的原则。
-/

/- 预防治理方针及原则。预防为主、综合治理、教育与惩罚相结合均应满足。 -/
def preventionPrinciples (preventionPrioritized comprehensiveGovernance educationAndPunishmentCombined : Bool) : Bool :=
  preventionPrioritized && comprehensiveGovernance && educationAndPunishmentCombined

theorem preventionPrinciples_iff (preventionPrioritized comprehensiveGovernance educationAndPunishmentCombined : Bool) :
    preventionPrinciples preventionPrioritized comprehensiveGovernance educationAndPunishmentCombined = true ↔ preventionPrioritized = true ∧ comprehensiveGovernance = true ∧ educationAndPunishmentCombined = true := by
  simp [preventionPrinciples, Bool.and_eq_true, and_assoc]

example : preventionPrinciples true true true = true := by decide
example : preventionPrinciples false true true = false := by decide

/- 原文
第八条　市、县（区、市）民政部门应当在救助管理站附设家庭暴力庇护中心，为需要救助的家庭暴力受害人提供临时性救助。
-/

/- 民政部门的站点设置和临时救助。在救助管理站附设庇护中心、向有需要的受害人提供临时性救助均应满足。 -/
def temporaryShelterDuties (shelterAtAssistanceStation temporaryAssistanceProvided : Bool) : Bool :=
  shelterAtAssistanceStation && temporaryAssistanceProvided

theorem temporaryShelterDuties_iff (shelterAtAssistanceStation temporaryAssistanceProvided : Bool) :
    temporaryShelterDuties shelterAtAssistanceStation temporaryAssistanceProvided = true ↔ shelterAtAssistanceStation = true ∧ temporaryAssistanceProvided = true := by
  simp [temporaryShelterDuties, Bool.and_eq_true]

example : temporaryShelterDuties true true = true := by decide
example : temporaryShelterDuties false true = false := by decide

/- 原文
第十七条　处理因家庭暴力引起的纠纷和案件，应当尊重和保护当事人的隐私。
-/

/- 纠纷与案件处理中的隐私。处理因家庭暴力引起的纠纷或案件时，须尊重和保护当事人隐私。 -/
def partyPrivacy (handlingRelatedDisputeOrCase privacyRespectedAndProtected : Bool) : Bool :=
  !handlingRelatedDisputeOrCase || privacyRespectedAndProtected

theorem partyPrivacy_required (privacyRespectedAndProtected : Bool) :
    partyPrivacy true privacyRespectedAndProtected = true ↔ privacyRespectedAndProtected = true := by
  simp [partyPrivacy]

example : partyPrivacy true true = true := by decide
example : partyPrivacy true false = false := by decide

/- 原文
第十八条　工会、共青团、妇联、老龄委、残联等社会团体组织、村（居）民委员会和当事人所在单位，对家庭暴力的投诉和保护请求不及时处理，对家庭暴力行为不及时劝阻，有关部门应当对责任人给予批评教育；造成后果的，依法追究责任。
-/

/- 造成后果时的责任追究。条文所列组织或单位出现所列未及时处理或劝阻情形并造成后果时，须依法追究责任。 -/
def responsibilityForConsequences (coveredOmissionCausedConsequences responsibilityPursuedByLaw : Bool) : Bool :=
  !coveredOmissionCausedConsequences || responsibilityPursuedByLaw

theorem responsibilityForConsequences_required (responsibilityPursuedByLaw : Bool) :
    responsibilityForConsequences true responsibilityPursuedByLaw = true ↔ responsibilityPursuedByLaw = true := by
  simp [responsibilityForConsequences]

example : responsibilityForConsequences true true = true := by decide
example : responsibilityForConsequences true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市预防和制止家庭暴力条例»
