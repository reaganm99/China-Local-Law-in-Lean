import Std

/- 《宁德市幼儿园规划建设条例》
宁德市人民代表大会常务委员会 · 索引公布日 2019-06-04，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市幼儿园规划建设条例»

/- 原文
第二十条　配建幼儿园不符合规划条件或者建设要求，自然资源、住房和城乡建设等部门应当督促建设单位及时整改，整改到位之前，该居民住宅区不得办理竣工验收。
-/

/- 配建幼儿园的整改和住宅区竣工验收限制。配建幼儿园有规划条件或建设要求方面的不符合时，主管部门应督促整改。整改到位前住宅区不得办理竣工验收。 -/
def rectificationRequired (planningConditionsMet constructionRequirementsMet : Prop) :
    Prop :=
  ¬planningConditionsMet ∨ ¬constructionRequirementsMet

def acceptanceBarred (planningConditionsMet constructionRequirementsMet corrected : Prop) :
    Prop :=
  rectificationRequired planningConditionsMet constructionRequirementsMet ∧ ¬corrected

theorem eitherDefectBlocksAcceptanceUntilCorrected
    (planningConditionsMet constructionRequirementsMet corrected : Prop)
    (defect : ¬planningConditionsMet ∨ ¬constructionRequirementsMet)
    (pending : ¬corrected) :
    acceptanceBarred planningConditionsMet constructionRequirementsMet corrected :=
  ⟨defect, pending⟩

example : acceptanceBarred True False False := by
  unfold acceptanceBarred rectificationRequired
  decide

example : ¬acceptanceBarred False True True := by
  unfold acceptanceBarred rectificationRequired
  decide

end LocalLaw.«福建省».«宁德市».«宁德市幼儿园规划建设条例»
