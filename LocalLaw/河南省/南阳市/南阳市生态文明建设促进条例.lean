import Std

/- 《南阳市生态文明建设促进条例》
南阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市生态文明建设促进条例»

/- 原文
第二十七条　市、县（市、区）人民政府在绿化建设中应当选用适应本市自然条件的植物种类，注重市树望春玉兰、市花月季等优质种质资源的种植与养护，科学合理配置乔木、灌木、地被植物和花卉，保护植物的多样性，确保绿地系统的稳定。
-/

/- 市、县（市、区）人民政府的绿化建设。用记录标记选用适生植物、注重优质种质资源的种植与养护、合理配置植物、保护多样性与确保绿地系统稳定五项要求。 -/
structure GreeningMeasures where
  locallyAdaptedPlants : Bool
  qualityGermplasmPlantingAndCare : Bool
  scientificallyArrangedPlants : Bool
  protectsPlantDiversity : Bool
  ensuresGreenSpaceStability : Bool

def meetsGreeningRequirements (measures : GreeningMeasures) : Bool :=
  measures.locallyAdaptedPlants && measures.qualityGermplasmPlantingAndCare &&
  measures.scientificallyArrangedPlants && measures.protectsPlantDiversity &&
  measures.ensuresGreenSpaceStability

theorem compliantGreeningUsesLocallyAdaptedPlants (measures : GreeningMeasures)
    (h : meetsGreeningRequirements measures = true) :
    measures.locallyAdaptedPlants = true := by
  simp only [meetsGreeningRequirements, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : meetsGreeningRequirements ⟨true, true, true, true, true⟩ = true := by decide
example : meetsGreeningRequirements ⟨true, false, true, true, true⟩ = false := by decide

/- 原文
第六十二条　城乡一体化示范区、高新技术产业开发区、官庄工区、鸭河工区和卧龙综合保税区等管委会根据市人民政府的授权，依据本条例做好本辖区生态文明建设促进工作。
-/

/- 依市人民政府授权开展本辖区生态文明建设促进工作的管委会。由输入标记适用管委会及市人民政府是否已就有关工作授权，并检查工作是否在辖区内且依据本条例开展。 -/
def committeeWorkUnderArticle (coveredCommittee municipalAuthorization
    inOwnJurisdiction followsOrdinance : Bool) : Bool :=
  coveredCommittee && municipalAuthorization && inOwnJurisdiction && followsOrdinance

theorem noArticleBasisWithoutMunicipalAuthorization (coveredCommittee
    inOwnJurisdiction followsOrdinance : Bool) :
    committeeWorkUnderArticle coveredCommittee false inOwnJurisdiction followsOrdinance =
      false := by
  simp [committeeWorkUnderArticle]

example : committeeWorkUnderArticle true true true true = true := by decide
example : committeeWorkUnderArticle true true false true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市生态文明建设促进条例»
