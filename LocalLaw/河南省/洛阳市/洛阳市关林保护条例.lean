import Std

/- 《洛阳市关林保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2024-06-21，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市关林保护条例»

/- 原文
第九条　在关林保护范围内，不得进行与文物保护、展示无关的建设工程或者爆破、钻探、挖掘等影响建筑物、构筑物安全的作业。因特殊情况需要在关林保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，必须保证文物保护单位的安全，并依法办理相关手续后方可实施。
-/

/- 建设工程的一般禁止和特殊情形条件。范围内与保护和展示均无关的工程适用一般禁止。因特殊情况需要在范围内进行建设工程时，必须确保文物保护单位安全并先依法办妥手续 -/
def triggersConstructionBan (inside protects displays : Bool) : Bool :=
  inside && !(protects || displays)

theorem relatedConstruction_excluded (inside protects displays : Bool)
    (related : protects = true ∨ displays = true) :
    triggersConstructionBan inside protects displays = false := by
  rcases related with h | h
  · simp [triggersConstructionBan, h]
  · simp [triggersConstructionBan, h]

example : triggersConstructionBan true false false = true := by decide
example : triggersConstructionBan true true false = false := by decide
example : triggersConstructionBan false false false = false := by decide

def meetsSpecialConstructionConditions
    (specialNeed heritageSafety lawfulProceduresCompleted : Bool) : Bool :=
  specialNeed && heritageSafety && lawfulProceduresCompleted

theorem specialConstruction_requiresCompletedProcedures (specialNeed heritageSafety completed : Bool)
    (meetsConditions : meetsSpecialConstructionConditions specialNeed heritageSafety completed = true) :
    completed = true := by
  cases completed <;> simp_all [meetsSpecialConstructionConditions]

example : meetsSpecialConstructionConditions true true true = true := by decide
example : meetsSpecialConstructionConditions true true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市关林保护条例»
