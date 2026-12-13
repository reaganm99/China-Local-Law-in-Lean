import Std

/- 《九江市文明行为促进条例》
九江市人民代表大会常务委员会 · 索引公布日 2020-08-06，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
-/

namespace LocalLaw.«江西省».«九江市».«九江市文明行为促进条例»

/- 原文
第二十八条　窗口服务行业、单位应当制定并公示行业规范和服务标准，发挥文明服务示范作用，提供便捷高效、文明礼貌的服务，树立窗口文明形象；设立优待、禁烟、噪音控制等文明宣传告示牌；保障军人等特殊人群依法享有公共服务优先权。
-/

/- 窗口服务行业及单位的规范、标准制定与公示。窗口服务行业、单位应制定并公示行业规范和服务标准。 -/
def windowPublicationDutiesMet
    (rulesMade rulesPublic standardsMade standardsPublic : Bool) : Bool :=
  rulesMade && rulesPublic && standardsMade && standardsPublic

theorem unpublishedRulesLeaveWindowDutiesUnmet
    (rulesMade rulesPublic standardsMade standardsPublic : Bool)
    (missing : rulesPublic = false) :
    windowPublicationDutiesMet rulesMade rulesPublic standardsMade standardsPublic = false := by
  simp [windowPublicationDutiesMet, missing]

example : windowPublicationDutiesMet true true true true = true := by decide
example : windowPublicationDutiesMet true false true true = false := by decide

/- 原文
第三十九条　违反本条例第十八条第六项规定，从建筑物中抛掷物品或者从建筑物上坠落的物品造成他人损害的，公安等机关应当依法及时调查，查清责任人，由侵权人依法承担侵权责任；经调查难以确定具体侵权人的，除能够证明自己不是侵权人的外，由可能加害的建筑物使用人给予补偿。可能加害的建筑物使用人补偿后，有权向侵权人追偿。
-/

/- 建筑物抛掷物或坠落物致损后的补偿。经调查难以确定侵权人时，由可能加害的建筑物使用人补偿，但证明自己不是侵权人的除外。 -/
def buildingUserCompensationRequired
    (damageFromObject unknownAfterInvestigation possibleUser provesNonInvolvement : Bool) : Bool :=
  damageFromObject && unknownAfterInvestigation && possibleUser && !provesNonInvolvement

theorem proofOfNonInvolvementExcludesCompensation
    (damageFromObject unknownAfterInvestigation possibleUser provesNonInvolvement : Bool)
    (proof : provesNonInvolvement = true) :
    buildingUserCompensationRequired damageFromObject unknownAfterInvestigation possibleUser
      provesNonInvolvement = false := by
  simp [buildingUserCompensationRequired, proof]

example : buildingUserCompensationRequired true true true false = true := by decide
example : buildingUserCompensationRequired true true true true = false := by decide

end LocalLaw.«江西省».«九江市».«九江市文明行为促进条例»


/- 《九江市文明行为促进条例》
九江市人民代表大会常务委员会 · 索引公布日 2020-08-06，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
-/

namespace LocalLaw.«江西省».«九江市».«九江市文明行为促进条例».Extra21

/- 原文
第二十一条　城市管理区内饲养犬只的单位应当配备犬笼、犬舍、围墙等封闭安全防护设施，树立明显的养犬标志，安排专人饲养和管理犬只，并到所在县（市、区）公安机关指定地点办理养犬登记，同时提交下列材料：
（一）养犬必要性用途说明；
（二）养犬安全管理制度；
（三）饲养犬只专门场所和设施的证明；
（四）犬只狂犬病免疫证明。
-/

/- 全条。城市管理区内养犬单位须配备封闭安全防护设施、设置明显标志、安排专人管理和饲养，在属地县（市、区）公安机关指定地点登记，并提交条文所列四项材料。 -/
structure InstitutionalDogKeeping where
  enclosedProtection : Bool
  visibleDogKeepingSign : Bool
  assignedCaretaker : Bool
  registeredAtLocalDesignatedLocation : Bool
  necessityAndPurposeStatement : Bool
  safetyManagementRules : Bool
  dedicatedSiteAndFacilitiesProof : Bool
  rabiesImmunityCertificate : Bool

def institutionalDogKeepingBreach (inUrbanManagementArea keepsDogsAsUnit : Bool)
    (record : InstitutionalDogKeeping) : Bool :=
  inUrbanManagementArea && keepsDogsAsUnit &&
    !(record.enclosedProtection && record.visibleDogKeepingSign &&
      record.assignedCaretaker && record.registeredAtLocalDesignatedLocation &&
      record.necessityAndPurposeStatement && record.safetyManagementRules &&
      record.dedicatedSiteAndFacilitiesProof && record.rabiesImmunityCertificate)

theorem missingDedicatedSiteProofFailsRegistrationRequirements
    (record : InstitutionalDogKeeping) (missing : record.dedicatedSiteAndFacilitiesProof = false) :
    institutionalDogKeepingBreach true true record = true := by
  simp [institutionalDogKeepingBreach, missing]

example : institutionalDogKeepingBreach true true
    ⟨true, true, true, true, true, true, true, false⟩ = true := by decide
example : institutionalDogKeepingBreach true true
    ⟨true, true, true, true, true, true, true, true⟩ = false := by decide

/- 原文
第三十六条　违反本条例第十八条第三项规定，在有火灾、爆炸危险的场所吸烟的，依照《中华人民共和国消防法》的相关规定予以处罚。
-/

/- 全条。在有火灾、爆炸危险的场所吸烟并违反本条例第十八条第三项的，依照消防法相关规定处罚。 -/
def referredToFireProtectionLaw (violatesArticle18Item3 smoking
    fireRisk explosionRisk : Bool) : Bool :=
  violatesArticle18Item3 && smoking && (fireRisk || explosionRisk)

theorem smokingWithExplosionRiskRefersToFireLaw (fireRisk : Bool) :
    referredToFireProtectionLaw true true fireRisk true = true := by
  simp [referredToFireProtectionLaw]

example : referredToFireProtectionLaw true true true false = true := by decide
example : referredToFireProtectionLaw true false true true = false := by decide
example : referredToFireProtectionLaw false true true false = false := by decide

end LocalLaw.«江西省».«九江市».«九江市文明行为促进条例».Extra21
