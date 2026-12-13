import Std

/- 《唐山市中国北方瓷都振兴促进条例》
唐山市人民代表大会常务委员会 · 索引公布日 2024-09-29，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市中国北方瓷都振兴促进条例»

/- 原文
第十条　市、县级人民政府对陶瓷文化资源实行名录保护。下列与唐山陶瓷文化相关的资源应当列入名录：
（一）已经公布为文物保护单位及文物保护点的不可移动文物；
（二）已经认定的可移动文物；
（三）已经列入非物质文化遗产名录的代表性项目及其代表性传承人；
（四）已经公布的历史建筑；
（五）已经公布的工业遗产；
（六）其他需要保护的陶瓷文化资源。
-/

/- 陶瓷文化资源名录的列入条件。资源须与唐山陶瓷文化相关，并属于所列六类资源之一 -/
def ceramicResourceListingRequired (related protectedImmovable recognizedMovable
    intangibleListed publishedHistoric publishedIndustrial otherNeedsProtection : Bool) : Prop :=
  related = true ∧ (protectedImmovable = true ∨ recognizedMovable = true ∨
    intangibleListed = true ∨ publishedHistoric = true ∨
    publishedIndustrial = true ∨ otherNeedsProtection = true)

theorem published_industrial_heritage_requires_listing
    (protectedImmovable recognizedMovable intangibleListed publishedHistoric
      otherNeedsProtection : Bool) :
    ceramicResourceListingRequired true protectedImmovable recognizedMovable
      intangibleListed publishedHistoric true otherNeedsProtection := by
  exact ⟨rfl, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩

example : ceramicResourceListingRequired true false false false false true false := by
  unfold ceramicResourceListingRequired
  decide

example : ¬ ceramicResourceListingRequired false false false false false true false := by
  unfold ceramicResourceListingRequired
  decide

example : ¬ ceramicResourceListingRequired true false false false false false false := by
  unfold ceramicResourceListingRequired
  decide

/- 原文
第三十六条　国家机关及其工作人员在陶瓷产业振兴促进工作中，因缺乏经验、先行先试出现失误错误，但是符合下列条件的，按照有关规定从轻、减轻或者免予追责：
（一）符合国家和省确定的改革方向的；
（二）未违反法律、法规禁止性规定的；
（三）决策程序符合法律、法规规定的；
（四）勤勉尽责、未谋取私利的；
（五）主动挽回损失、消除不良影响或者有效阻止危害结果发生的。
-/

/- 陶瓷产业振兴促进工作中失误错误的追责条件。因缺乏经验、先行先试出现失误错误时，列举的五项条件均须具备，其中补救条件可由法条列举的任一方式满足 -/
def eligibleForLiabilityRelief (coveredMistake aligned noProhibitedAct lawfulProcedure
    diligent noPrivateGain recoveredLoss removedAdverseEffect preventedHarm : Bool) : Prop :=
  coveredMistake = true ∧ aligned = true ∧ noProhibitedAct = true ∧
    lawfulProcedure = true ∧ diligent = true ∧ noPrivateGain = true ∧
    (recoveredLoss = true ∨ removedAdverseEffect = true ∨ preventedHarm = true)

theorem preventing_harm_satisfies_remedial_condition
    (recoveredLoss removedAdverseEffect : Bool) :
    eligibleForLiabilityRelief true true true true true true
      recoveredLoss removedAdverseEffect true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, Or.inr (Or.inr rfl)⟩

example : eligibleForLiabilityRelief true true true true true true false true false := by
  unfold eligibleForLiabilityRelief
  decide

example : ¬ eligibleForLiabilityRelief true true true false true true true false false := by
  unfold eligibleForLiabilityRelief
  decide

example : ¬ eligibleForLiabilityRelief true true true true true true false false false := by
  unfold eligibleForLiabilityRelief
  decide

end LocalLaw.«河北省».«唐山市».«唐山市中国北方瓷都振兴促进条例»
