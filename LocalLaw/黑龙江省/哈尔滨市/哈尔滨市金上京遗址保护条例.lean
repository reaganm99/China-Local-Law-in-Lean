import Std

/- 《哈尔滨市金上京遗址保护条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2021-04-25，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市金上京遗址保护条例»

/- 原文
第十五条　在遗址重点保护区和特别保护区内，除遵守本条例第十四条规定外,还应当遵守《黑龙江省文物管理条例》相关禁止规定。
-/

/- 遗址重点保护区及特别保护区。区内须同时符合本条例第十四条及省文物管理条例的相关禁止规定 -/
def meetsArticle15 (keyZone specialZone meetsArticle14 meetsProvincialBans : Bool) :
    Bool :=
  !(keyZone || specialZone) || (meetsArticle14 && meetsProvincialBans)

theorem complianceRequiresBothRules (keyZone specialZone article14 provincial : Bool)
    (covered : (keyZone || specialZone) = true) :
    meetsArticle15 keyZone specialZone article14 provincial = true ↔
      article14 = true ∧ provincial = true := by
  unfold meetsArticle15
  rw [covered]
  cases article14 <;> cases provincial <;> decide

example : meetsArticle15 true false true true = true := by decide
example : meetsArticle15 false true true false = false := by decide
example : meetsArticle15 true false false true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市金上京遗址保护条例»
