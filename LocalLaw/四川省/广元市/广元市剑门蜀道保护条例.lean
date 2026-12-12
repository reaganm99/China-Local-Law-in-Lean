import Std

/- 《广元市剑门蜀道保护条例》
广元市人民代表大会常务委员会
国家库索引 2021-10-08 公布，2022-01-01 施行
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
-/

namespace LocalLaw.«四川省».«广元市».«广元市剑门蜀道保护条例»

/- 原文 · 第十八条（全条）
第十八条　对剑门蜀道遗存的修复修缮应遵循不改变原状、最小干预的原则，禁止任何组织和个人擅自对剑门蜀道遗存进行修复或修缮。
-/

/- 适用于剑门蜀道遗存的修复或修缮。由事实认定是否擅自进行及是否遵循两项原则。 -/
def meetsArticle18 (unauthorized preservesOriginal minimalIntervention : Bool) : Bool :=
  !unauthorized && preservesOriginal && minimalIntervention

theorem unauthorized_fails (preservesOriginal minimalIntervention : Bool) :
    meetsArticle18 true preservesOriginal minimalIntervention = false := by
  simp [meetsArticle18]

example : meetsArticle18 true true true = false := by decide
example : meetsArticle18 false true false = false := by decide
example : meetsArticle18 false false true = false := by decide
example : meetsArticle18 false true true = true := by decide

end LocalLaw.«四川省».«广元市».«广元市剑门蜀道保护条例»
