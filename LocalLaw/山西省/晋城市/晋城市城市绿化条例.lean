import Std

/- 《晋城市城市绿化条例》
晋城市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市城市绿化条例»

/- 原文
第三条　城市绿化应当坚持政府主导、科学规划、公众参与、因地制宜、建管并重的原则，注重生态效益、植物搭配和景观美化，突出地域历史文化特色。
-/

/- 公众参与与因地制宜。城市绿化同时坚持公众参与与因地制宜。 -/
def participatoryAndLocallyAdapted (publicParticipation localAdaptation : Bool) : Bool :=
  publicParticipation && localAdaptation

theorem participationAloneInsufficient :
    participatoryAndLocallyAdapted true false = false := rfl

example : participatoryAndLocallyAdapted true true = true := rfl
example : participatoryAndLocallyAdapted false true = false := rfl

/- 原文
第十四条　城市在规划和建设时，应当按照下列规定预留公园用地。
每十平方公里规划至少一处占地面积十二万平方米以上的综合性公园绿地。
按照三百米服务半径，规划至少一处二千至五千平方米的公园绿地；五百米服务半径，规划至少一处五千平方米以上的公园绿地。
-/

/- 三百米服务半径内单处公园绿地的面积。三百米服务半径内至少规划一处面积为二千至五千平方米的公园绿地。 -/
def hasNearbyPark (areasWithin300m : List Nat) : Prop :=
  ∃ area ∈ areasWithin300m, 2000 ≤ area ∧ area ≤ 5000

theorem nearbyParkAreaBounds {area : Nat}
    (h : hasNearbyPark [area]) : 2000 ≤ area ∧ area ≤ 5000 := by
  simpa [hasNearbyPark] using h

example : hasNearbyPark [2000, 5200] := by
  exact ⟨2000, by simp, by decide, by decide⟩

example : ¬ hasNearbyPark [1999, 5001] := by
  simp [hasNearbyPark]

end LocalLaw.«山西省».«晋城市».«晋城市城市绿化条例»
