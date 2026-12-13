import Std

/- 《牡丹江市城市绿化条例》
牡丹江市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-09-28
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市城市绿化条例»

/- 原文
第二十四条　任何单位和个人不得擅自砍伐城市树木。因下列情形需要砍伐的，应当经市城市绿化行政主管部门批准：
（一）城市建设、改造需要且无移植价值的；
（二）树木严重倾斜，妨碍交通或者危及人身、建筑物及其他设施安全的；
（三）树木发生严重病虫害已经无法挽救的；
（四）树木已经死亡的。
按照前款第（一）项砍伐城市树木的，每砍伐一株应当补植五株以上树木，并交纳补偿费用。
-/

/- 第二款城市建设、改造所需且无移植价值的砍伐。按该情形砍伐时，每株至少补植五株，并交纳补偿费用。 -/
def constructionFellingCompliant
    (constructionFelling : Bool) (felled replanted : Nat) (paid : Bool) : Prop :=
  constructionFelling = true → 5 * felled ≤ replanted ∧ paid = true

theorem construction_felling_requires_replanting_and_payment
    (felled replanted : Nat) (paid : Bool)
    (h : constructionFellingCompliant true felled replanted paid) :
    5 * felled ≤ replanted ∧ paid = true :=
  h rfl

example : constructionFellingCompliant true 2 10 true := by
  intro _
  decide

example : ¬ constructionFellingCompliant true 2 9 true := by
  intro h
  have hCount := (h rfl).1
  exact (by decide : ¬ 5 * 2 ≤ 9) hCount

example : ¬ constructionFellingCompliant true 2 10 false := by
  intro h
  cases (h rfl).2

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市城市绿化条例»
