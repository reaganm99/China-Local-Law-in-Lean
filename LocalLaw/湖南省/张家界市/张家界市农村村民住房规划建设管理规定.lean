import Std

/- 《张家界市农村村民住房规划建设管理规定》
张家界市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市农村村民住房规划建设管理规定»

/- 原文
第十二条　农村村民建设住房用地面积使用耕地不超过一百三十平方米、使用荒山荒地不超过二百一十平方米、使用其他土地不超过一百八十平方米。
-/

/- 农村村民建房用地面积。按耕地、荒山荒地、其他土地分别适用130、210、180平方米上限。 -/
inductive HousingLand
  | cultivated | barren | other

def areaLimit : HousingLand → Nat
  | .cultivated => 130
  | .barren => 210
  | .other => 180

def meetsAreaLimit (land : HousingLand) (area : Nat) : Prop :=
  area ≤ areaLimit land

theorem areaLimitsInclusive (land : HousingLand) :
    meetsAreaLimit land (areaLimit land) := Nat.le_refl _

example : meetsAreaLimit .cultivated 130 := by unfold meetsAreaLimit; decide
example : ¬ meetsAreaLimit .cultivated 131 := by unfold meetsAreaLimit; decide
example : meetsAreaLimit .barren 210 := by unfold meetsAreaLimit; decide
example : ¬ meetsAreaLimit .barren 211 := by unfold meetsAreaLimit; decide
example : meetsAreaLimit .other 180 := by unfold meetsAreaLimit; decide
example : ¬ meetsAreaLimit .other 181 := by unfold meetsAreaLimit; decide

end LocalLaw.«湖南省».«张家界市».«张家界市农村村民住房规划建设管理规定»
