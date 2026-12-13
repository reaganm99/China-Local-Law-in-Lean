import Std

/- 《辽宁省水污染防治条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-04-21，施行日 2022-04-21
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省水污染防治条例»

/- 原文
第三十条　市、县人民政府根据水环境保护的实际需要，可以在因畜禽养殖造成或者可能造成严重污染的河流两侧划定一定区域禁养、限养畜禽。
-/

/- 仅核对市县人民政府划定区域的授权条件，两岸范围、污染因果和实际需要另核。市、县政府在有水环境保护实际需要时，可对畜禽养殖已造成或可能造成严重污染的河流两侧划区禁养、限养。 -/
def zoningOption (cityOrCounty need riverSides presentRisk potentialRisk : Bool) : Bool :=
  cityOrCounty && need && riverSides && (presentRisk || potentialRisk)

theorem zone_conditions (a b c d e : Bool) :
    zoningOption a b c d e = true → b = true ∧ (d = true ∨ e = true) := by
  simp only [zoningOption, Bool.and_eq_true, Bool.or_eq_true]
  exact fun h => ⟨h.1.1.2, h.2⟩

example : zoningOption true true true false true = true := rfl
example : zoningOption true false true true true = false := rfl
example : zoningOption true true true false false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省水污染防治条例»
