import Std

/- 《南平市城市防洪排涝管理办法》
南平市人民代表大会常务委员会 · 索引公布日 2023-11-27，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
-/

namespace LocalLaw.«福建省».«南平市».«南平市城市防洪排涝管理办法»

/- 原文
第十二条　延平城区防洪标准不得低于50年一遇；建阳城区核心区（南林组团、新岭组团）防洪标准不得低于50年一遇，其他城区防洪标准不得低于30年一遇；建瓯城区防洪标准不得低于30年一遇；邵武、武夷山、顺昌、浦城、光泽、松溪、政和等城区防洪标准不得低于20年一遇。
-/

/- 各列明城区的防洪标准。按城区及建阳核心区分别适用五十年、三十年或二十年一遇的下限 -/
inductive FloodArea where
  | yanping | jianyangCore | jianyangOther | jianou
  | shaowu | wuyishan | shunchang | pucheng | guangze | songxi | zhenghe

def minFloodYears : FloodArea → Nat
  | .yanping | .jianyangCore => 50
  | .jianyangOther | .jianou => 30
  | .shaowu | .wuyishan | .shunchang | .pucheng | .guangze | .songxi | .zhenghe => 20

def meetsFloodStandard (area : FloodArea) (years : Nat) : Prop :=
  minFloodYears area ≤ years

theorem coreFloodStandard (area : FloodArea) (years : Nat)
    (core : area = .yanping ∨ area = .jianyangCore)
    (adequate : meetsFloodStandard area years) : 50 ≤ years := by
  rcases core with rfl | rfl <;> exact adequate

example : meetsFloodStandard .jianyangOther 30 := by
  unfold meetsFloodStandard minFloodYears
  decide

example : ¬ meetsFloodStandard .jianyangCore 49 := by
  unfold meetsFloodStandard minFloodYears
  decide

end LocalLaw.«福建省».«南平市».«南平市城市防洪排涝管理办法»
