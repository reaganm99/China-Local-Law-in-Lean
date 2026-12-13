import Std

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
泉州市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
-/

namespace LocalLaw.«福建省».«泉州市».«“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例»

/- 原文
第三十五条　违反本条例规定，破坏泉州世界遗产的，市、遗产点所在县（市、区）文物等有关主管部门给予行政处罚后，应当依法向社会公开行政处罚信息。
-/

/- 破坏泉州世界遗产后的行政处罚信息公开。违反条例破坏遗产，且市或遗产点所在地县级有关主管部门已经给予行政处罚的，依法向社会公开处罚信息。 -/
def mustDisclosePenalty (violation heritageDamage competentAuthorityImposedPenalty : Bool) : Bool :=
  violation && heritageDamage && competentAuthorityImposedPenalty

theorem disclosureRequiresPriorAdministrativePenalty (violation heritageDamage : Bool) :
    mustDisclosePenalty violation heritageDamage false = false := by
  simp [mustDisclosePenalty]

example : mustDisclosePenalty true true true = true := by decide
example : mustDisclosePenalty true false true = false := by decide

/- 原文
第三十七条　对违反本条例规定，破坏泉州世界遗产的行为，法律规定的机关和有关组织可以依法提起公益诉讼。
-/

/- 破坏泉州世界遗产的公益诉讼。对于违反条例并破坏泉州世界遗产的行为，法律规定的机关或有关组织可以依法提起公益诉讼。 -/
def mayBringAction (violation heritageDamage authorizedAgency authorizedOrganization : Bool) : Bool :=
  violation && heritageDamage && (authorizedAgency || authorizedOrganization)

theorem authorizedOrganizationMayBringPublicInterestAction (authorizedAgency : Bool) :
    mayBringAction true true authorizedAgency true = true := by
  simp [mayBringAction]

example : mayBringAction true true true false = true := by decide
example : mayBringAction true true false false = false := by decide

end LocalLaw.«福建省».«泉州市».«“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例»


/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
泉州市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
-/

namespace LocalLaw.«福建省».«泉州市».«“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例».Extra11

/- 原文
第十一条　市遗产保护机构每五年委托第三方专业机构，对泉州世界遗产保护管理规划实施效果进行阶段性评估。评估意见形成专项报告，作为规划继续实施或者调整、修改的重要依据。
-/

/- 阶段性评估的周期、委托、成果及用途。市遗产保护机构每五年委托第三方专业机构评估规划实施效果；评估意见形成专项报告，作为规划继续实施或者调整、修改的重要依据 -/
def stageReviewDue (elapsedYears : Nat) : Bool :=
  decide (0 < elapsedYears) && elapsedYears % 5 == 0

structure StageReview where
  commissionedByMunicipalHeritageBody : Bool
  evaluatedByProfessionalThirdParty : Bool
  assessesPlanImplementation : Bool
  opinionsFormSpecialReport : Bool

def satisfiesReviewRequirements (review : StageReview) : Bool :=
  review.commissionedByMunicipalHeritageBody &&
  review.evaluatedByProfessionalThirdParty &&
  review.assessesPlanImplementation && review.opinionsFormSpecialReport

inductive PlanDecision | continueImplementation | adjust | amend | unrelated

def specialReportIsImportantBasis : PlanDecision → Bool
  | .continueImplementation | .adjust | .amend => true
  | .unrelated => false

theorem fiveYearCycleAndReportUses (cycles : Nat) (positive : 0 < cycles) :
    stageReviewDue (cycles * 5) = true ∧
    specialReportIsImportantBasis .continueImplementation = true ∧
    specialReportIsImportantBasis .adjust = true ∧
    specialReportIsImportantBasis .amend = true := by
  have elapsedPositive : 0 < cycles * 5 := Nat.mul_pos positive (by decide)
  simp [stageReviewDue, elapsedPositive, specialReportIsImportantBasis]

example : stageReviewDue 5 = true ∧
    satisfiesReviewRequirements ⟨true, true, true, true⟩ = true := by decide
example : stageReviewDue 4 = false ∧
    satisfiesReviewRequirements ⟨true, false, true, true⟩ = false := by decide

/- 原文
第三十二条　违反本条例第十三条第一款、第二款规定，擅自进行建设工程或者爆破、钻探、挖掘等作业，对遗产或者其历史风貌、安全环境和视廊景观造成破坏的，属于其文物保护单位保护范围、建设控制地带以内的，由文物主管部门依照《中华人民共和国文物保护法》有关规定予以处罚：属于其文物保护单位保护范围、建设控制地带以外的，由有关主管部门按照各自职责依法追究责任。
-/

/- 违法并造成破坏后的责任追究分工。违反第十三条第一款或第二款擅自作业，并造成条文所列任一破坏时，保护范围或建设控制地带以内由文物主管部门依文物保护法处罚，两者以外由有关主管部门依法依职责追责 -/
inductive EnforcementRoute
  | penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw
  | accountabilityByRelevantAuthoritiesWithinTheirDuties
  deriving DecidableEq, Repr

structure HeritageDamage where
  heritage : Bool
  historicalCharacter : Bool
  safetyEnvironment : Bool
  viewCorridor : Bool

def article32Route (violatesArticle13 : Bool)
    (unauthorizedCoveredWork : Bool) (damage : HeritageDamage)
    (inProtectedArea inConstructionControlZone : Bool) : Option EnforcementRoute :=
  if violatesArticle13 && unauthorizedCoveredWork &&
      (damage.heritage || damage.historicalCharacter || damage.safetyEnvironment ||
        damage.viewCorridor) then
    if inProtectedArea || inConstructionControlZone then
      some .penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw
    else
      some .accountabilityByRelevantAuthoritiesWithinTheirDuties
  else
    none

theorem controlZoneRoutesToRelicsAuthority
    (damage : HeritageDamage) (inProtectedArea : Bool)
    (damaged : (damage.heritage || damage.historicalCharacter ||
      damage.safetyEnvironment || damage.viewCorridor) = true) :
    article32Route true true damage inProtectedArea true =
      some .penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw := by
  simp [article32Route, damaged]

example : article32Route true true ⟨false, true, false, false⟩ false false =
    some .accountabilityByRelevantAuthoritiesWithinTheirDuties := by decide
example : article32Route true true ⟨false, false, false, true⟩ true false =
    some .penaltyByCulturalRelicsAuthorityUnderCulturalRelicsLaw := by decide
example : article32Route true true ⟨false, false, false, false⟩ true false =
    none := by decide

end LocalLaw.«福建省».«泉州市».«“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例».Extra11
