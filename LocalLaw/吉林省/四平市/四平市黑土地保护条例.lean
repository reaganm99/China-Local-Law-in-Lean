import Std

/- 《四平市黑土地保护条例》
四平市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
-/

namespace LocalLaw.«吉林省».«四平市».«四平市黑土地保护条例»

/- 原文
第十六条　本条例未规定的黑土地保护制度、保护措施、监管职责、法律责任以及违反本条例应当给予行政处罚的，依照《中华人民共和国黑土地保护法》《吉林省黑土地保护条例》等法律法规的规定执行。
-/

/- 黑土地保护事项适用相关法律法规的衔接规则。保护制度、保护措施、监管职责和法律责任在本条例未规定时适用相关法律法规。违反本条例并应当给予行政处罚时，也适用相关法律法规。 -/
def appliesRelatedLaw
    (listedMatter locallySpecified violatesOrdinance meritsAdministrativePenalty : Bool) :
    Bool :=
  (listedMatter && !locallySpecified) || (violatesOrdinance && meritsAdministrativePenalty)

theorem unregulatedListedMatterUsesRelatedLaw
    (violatesOrdinance meritsAdministrativePenalty : Bool) :
    appliesRelatedLaw true false violatesOrdinance meritsAdministrativePenalty = true := by
  simp [appliesRelatedLaw]

example : appliesRelatedLaw true false false false = true := by decide

example : appliesRelatedLaw true true false false = false := by decide

example : appliesRelatedLaw false true true true = true := by decide

example : appliesRelatedLaw false true true false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市黑土地保护条例»
