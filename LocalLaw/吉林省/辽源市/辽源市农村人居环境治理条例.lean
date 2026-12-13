import Std

/- 《辽源市农村人居环境治理条例》
辽源市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市农村人居环境治理条例»

/- 原文
第十六条　村民委员会、村民广场、乡村集市、村卫生医疗机构等人群密集场所和三百户以上的村庄应当改造或者新建卫生公共厕所。
A级乡村旅游经营单位和集中连片发展乡村旅游的村（屯）应当建设旅游厕所。
-/

/- 第一款村庄户数及人群密集场所。人群密集场所或达到三百户的村庄应改造或新建卫生公共厕所。户数条件仅适用于村庄。 -/
def publicToiletRequired (crowded village : Prop) (households : Nat) : Prop :=
  crowded ∨ (village ∧ 300 ≤ households)

theorem publicToiletRequiredForVillage {crowded village : Prop} {households : Nat}
    (isVillage : village) (threshold : 300 ≤ households) :
    publicToiletRequired crowded village households :=
  Or.inr ⟨isVillage, threshold⟩

example : publicToiletRequired False True 300 := by
  unfold publicToiletRequired
  decide

example : ¬ publicToiletRequired False True 299 := by
  unfold publicToiletRequired
  decide

example : ¬ publicToiletRequired False False 300 := by
  unfold publicToiletRequired
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市农村人居环境治理条例»
