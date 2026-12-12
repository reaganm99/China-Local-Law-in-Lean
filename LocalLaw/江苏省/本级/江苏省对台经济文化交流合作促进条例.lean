import Std

/- 《江苏省对台经济文化交流合作促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省对台经济文化交流合作促进条例»

/- 原文
第九条　鼓励台湾同胞依法在本省投资。台湾同胞投资可以举办台湾同胞投资企业，也可以采用法律、行政法规或者国务院规定的其他投资形式。
台湾同胞投资应当符合国家和本省产业政策规定，依法进入除市场准入负面清单和国家规定实施特别管理措施以外的行业、领域。
-/

/- 投资行业及领域准入。台湾同胞在本省投资须符合国家及本省产业政策，并依法进入市场准入负面清单及国家特别管理措施范围以外的行业、领域。 -/
def article9GeneralAccess (nationalPolicy provincialPolicy lawfulEntry negativeList specialMeasures : Bool) : Bool :=
  nationalPolicy && provincialPolicy && lawfulEntry && !negativeList && !specialMeasures

theorem specialMeasuresExcludeGeneralAccess (national provincial lawful listed : Bool) :
    article9GeneralAccess national provincial lawful listed true = false := by
  simp [article9GeneralAccess]

example : article9GeneralAccess true true true false false = true := by decide
example : article9GeneralAccess true true true true false = false := by decide

/- 原文
第四十四条　持有居住证的台湾同胞可以按照居住地的规定与居住地居民同等享受购房、住房保障待遇。
-/

/- 同等购房和住房保障待遇。持有居住证的台湾同胞按照居住地规定同等享受购房或住房保障待遇。 -/
def article44EqualTreatment (taiwanCompatriot holdsPermit meetsLocalRules : Bool) : Bool :=
  taiwanCompatriot && holdsPermit && meetsLocalRules

theorem housingTreatmentRequiresLocalRules (isCompatriot holdsPermit : Bool) :
    article44EqualTreatment isCompatriot holdsPermit false = false := by
  simp [article44EqualTreatment]

example : article44EqualTreatment true true true = true := by decide
example : article44EqualTreatment true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省对台经济文化交流合作促进条例»
