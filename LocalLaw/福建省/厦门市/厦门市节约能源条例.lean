import Std

/- 《厦门市节约能源条例》
厦门市人民代表大会常务委员会 · 索引公布日 2019-10-02，施行日 2019-10-02
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市节约能源条例»

/- 原文
第十二条　对依法实行能源效率标识的产品，生产者、进口商应当在产品明显部位标注统一的能源效率标识，销售者应当向消费者解释能源效率标识的含义，不得误导消费者。
-/

/- 依法实行能效标识的产品。生产者和进口商须在产品明显部位标注统一标识。销售者须解释其含义且不得误导。 -/
inductive Article12Role where
  | producer | importer | seller

def article12Complies (covered : Bool) (role : Article12Role)
    (prominent uniform explained misleading : Bool) : Bool :=
  !covered || (match role with
    | .producer | .importer => prominent && uniform
    | .seller => explained && !misleading)

theorem misleadingExplanationDoesNotComply (prominent uniform : Bool) :
    article12Complies true .seller prominent uniform true true = false := by rfl

example : article12Complies true .importer true true false false = true := by decide
example : article12Complies true .producer false true false false = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市节约能源条例»
