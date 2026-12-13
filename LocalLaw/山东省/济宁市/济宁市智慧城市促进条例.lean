import Std

/- 《济宁市智慧城市促进条例》
济宁市人民代表大会常务委员会 · 索引公布日 2017-01-18，施行日 2017-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市智慧城市促进条例»

/- 原文
第三十一条　鼓励和引导公共信息资源的社会化开发利用，逐步开放运营不涉密、不涉隐私的数据资源，面向社会引入专业建设方对数据进行分析挖掘。
5.  信息惠民
-/

/- 公共信息资源开发利用及开放运营。本条鼓励社会化开发公共信息资源和引入专业建设方分析数据，逐步开放运营不涉密且不涉隐私的数据资源 -/
def eligibleForGradualOpenOperation (classified involvesPrivacy : Bool) : Bool :=
  !classified && !involvesPrivacy

theorem openOperationExcludesProtectedData (classified involvesPrivacy : Bool) :
    eligibleForGradualOpenOperation classified involvesPrivacy = true ↔
      classified = false ∧ involvesPrivacy = false := by
  cases classified <;> cases involvesPrivacy <;> decide

example : eligibleForGradualOpenOperation false false = true := by decide
example : eligibleForGradualOpenOperation false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市智慧城市促进条例»
