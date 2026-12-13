import Std

/- 《沈阳市养犬管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2010-10-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d51e513e
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市养犬管理条例»

/- 原文
第二十条　违反本条例第十一条规定，养犬人未办理养犬许可证的，由公安机关责令限期补办，逾期仍未办理的，处五百元罚款；无证养犬的，没收其犬，可以并处五百元至二千元罚款。被没收的犬由公安机关在没收的行政处罚决定生效后依法处理。
-/

/- 无证养犬的可并处罚款。适用于无证养犬，可以在没收之外并处五百元至二千元罚款 -/
def confiscationFinePermitted (unlicensedDogKeeping : Prop) (amount : Nat) : Prop :=
  unlicensedDogKeeping ∧ 500 ≤ amount ∧ amount ≤ 2000

theorem optional_fine_at_most_two_thousand (unlicensedDogKeeping : Prop) (amount : Nat)
    (permitted : confiscationFinePermitted unlicensedDogKeeping amount) : amount ≤ 2000 :=
  permitted.2.2

example : confiscationFinePermitted True 500 := by
  unfold confiscationFinePermitted
  decide
example : ¬ confiscationFinePermitted True 2001 := by
  unfold confiscationFinePermitted
  decide
example : ¬ confiscationFinePermitted False 500 := by
  unfold confiscationFinePermitted
  decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市养犬管理条例»
