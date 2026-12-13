import Std

/- 《邵阳市文明行为促进条例》
邵阳市人民代表大会常务委员会 · 索引公布日 2020-12-24，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市文明行为促进条例»

/- 原文
第三十条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的行政处罚幅度范围内从重处罚。
-/

/- 有关行政执法部门适用从重处罚。实施条例规定的不文明行为，拒不改正或者多次违反的，得在法定行政处罚幅度内从重处罚。 -/
def heavierPenaltyEligible (covered refused repeated withinRange : Bool) : Bool :=
  covered && (refused || repeated) && withinRange

theorem heavierPenaltyGrounds (refused repeated : Bool) :
    heavierPenaltyEligible true refused repeated true = (refused || repeated) := by
  cases refused <;> cases repeated <;> rfl

example : heavierPenaltyEligible true false true true = true := by rfl
example : heavierPenaltyEligible true true true false = false := by rfl

end LocalLaw.«湖南省».«邵阳市».«邵阳市文明行为促进条例»
