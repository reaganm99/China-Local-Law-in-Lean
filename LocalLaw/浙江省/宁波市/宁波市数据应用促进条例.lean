import Std

/- 《宁波市数据应用促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市数据应用促进条例»

/- 原文
第十一条　数据处理者所处理的数据应当具有合法来源。
数据处理者对其在自身或者共同参与的生产经营活动中，不违反法律、法规和合同约定前提下收集、产生的数据，依法享有持有、使用和经营权益。
本条例所称数据处理者，是指在数据收集、使用、加工等处理活动中自主决定处理目的和处理方式的自然人、法人和非法人组织。
-/

/- 第二款的数据权益条件。数据在处理者自身或共同参与的生产经营活动中收集或产生，且收集或产生不违反法律、法规和合同约定时，处理者依法享有持有、使用和经营权益 -/
def MeetsArticleElevenRightsConditions
    (collectedOrGeneratedInOwnOrJointOperations compliesWithLawAndRegulations
      compliesWithContract : Bool) : Prop :=
  collectedOrGeneratedInOwnOrJointOperations = true ∧
  compliesWithLawAndRegulations = true ∧ compliesWithContract = true

theorem contract_violation_blocks_article_eleven_basis :
    ¬ MeetsArticleElevenRightsConditions true true false := by
  unfold MeetsArticleElevenRightsConditions
  decide

example : MeetsArticleElevenRightsConditions true true true := by
  unfold MeetsArticleElevenRightsConditions
  decide

example : ¬ MeetsArticleElevenRightsConditions false true true := by
  unfold MeetsArticleElevenRightsConditions
  decide

/- 原文
第十二条　数据处理者委托他人处理数据的，受托方对委托处理的原始数据、处理过程中产生的中间数据、结果数据均不享有使用、经营的权益。法律、法规另有规定或者与委托人另有约定的除外。
受托处理结束后，受托方应当按照约定或者根据委托人要求返还、删除数据。
-/

/- 第一款的受托方数据权益限制及例外。委托处理的原始、中间、结果数据均适用受托方不享有使用和经营权益的默认规则，法律、法规另有规定或者与委托人另有约定的除外 -/
inductive EntrustedDataKind where
  | original
  | intermediate
  | resulting
  deriving DecidableEq

def DefaultUseAndOperationRightsExcluded
    (dataKind : EntrustedDataKind) (separateLegalProvision separateAgreement : Bool) :
    Prop :=
  match dataKind with
  | .original | .intermediate | .resulting =>
    separateLegalProvision = false ∧ separateAgreement = false

theorem default_rights_exclusion_covers_all_entrusted_data (dataKind : EntrustedDataKind) :
    DefaultUseAndOperationRightsExcluded dataKind false false := by
  cases dataKind <;> simp [DefaultUseAndOperationRightsExcluded]

example : DefaultUseAndOperationRightsExcluded .intermediate false false := by
  simp [DefaultUseAndOperationRightsExcluded]

example : ¬ DefaultUseAndOperationRightsExcluded .resulting false true := by
  simp [DefaultUseAndOperationRightsExcluded]

end LocalLaw.«浙江省».«宁波市».«宁波市数据应用促进条例»
