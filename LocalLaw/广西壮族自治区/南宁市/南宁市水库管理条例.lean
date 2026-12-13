import Std

/- 《南宁市水库管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2021-08-06，施行日 2021-08-06
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市水库管理条例»

/- 原文
第一条　为了加强水库管理，保障水库运行安全，保护水库生态环境，合理开发利用水库资源，根据《中华人民共和国水法》和《中华人民共和国防洪法》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。将水库生态保护和水库资源合理开发利用均纳入目的。 -/
def reservoirResourceGoals (ecology rationalUse : Bool) : Bool := ecology && rationalUse

theorem resourceUseAloneInsufficient (u : Bool) : reservoirResourceGoals false u = false := by cases u <;> rfl

example : reservoirResourceGoals true true = true := by decide

example : reservoirResourceGoals false true = false := by decide

/- 原文
第三条　本条例所称水库，是指通过堤坝形成的主要起拦洪蓄水和调节水资源作用，库容在10万立方米以上的水利工程，以发电为主的水利工程除外。
-/

/- 水库定义。堤坝形成的工程，主要用于拦洪蓄水和调节水资源，库容至少十万立方米，并排除以发电为主的工程。 -/
def statutoryReservoir (dam mainWaterRole mainPower : Bool) (capacity : Nat) : Bool := dam && mainWaterRole && !mainPower && decide (100000 ≤ capacity)

theorem primarilyHydropowerExcluded  : statutoryReservoir true true true 100000 = false := by decide

example : statutoryReservoir true true false 100000 = true := by decide

example : statutoryReservoir true true false 99999 = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市水库管理条例»
