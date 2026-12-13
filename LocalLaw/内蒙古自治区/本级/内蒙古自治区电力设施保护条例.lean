import Std

/- 《内蒙古自治区电力设施保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-11-23，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区电力设施保护条例»

/- 原文
第三十一条　违反本条例第十五条、第十六条、第十七条、第十八条、第十九条规定的，电力主管部门有权制止，责令限期改正；并可处以50元至5000元或者造成直接经济损失一至三倍的罚款。造成损失的，由责任人负责赔偿。电力主管部门还可以建议责任人所在单位或者上级主管部门给予其行政处分。
违反本条例第十五条第五项、第十八条第四项、第十九条第一项规定的，除按照前款规定执行外，电力主管部门可以强行伐、剪树木，所需费用由树木所有者负担。
-/

/- 电力主管部门一般行政权责。违反本条第一款所列条文时，电力主管部门有权制止并责令限期改正，罚款可按法定定额区间或者直接经济损失的法定倍数计算。 -/
def correctionPower (article : Nat) (violated powerAuthority : Prop) : Prop :=
  violated ∧ powerAuthority ∧ 15 ≤ article ∧ article ≤ 19

def authorizedFine (article : Nat) (violated powerAuthority : Prop) (fineFen lossFen : Nat) : Prop :=
  correctionPower article violated powerAuthority ∧
    ((5000 ≤ fineFen ∧ fineFen ≤ 500000) ∨
      (0 < lossFen ∧ lossFen ≤ fineFen ∧ fineFen ≤ 3 * lossFen))

theorem fixedFineWithinBounds (article fine loss : Nat) (v a : Prop)
    (h : correctionPower article v a) (lo : 5000 ≤ fine) (hi : fine ≤ 500000) :
    authorizedFine article v a fine loss :=
  ⟨h, Or.inl ⟨lo, hi⟩⟩

example : authorizedFine 15 True True 5000 0 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 15 True True 4999 0 := by unfold authorizedFine correctionPower; decide
example : authorizedFine 19 True True 600000 400000 := by unfold authorizedFine correctionPower; decide
example : authorizedFine 16 True True 1200000 400000 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 18 True True 1200001 400000 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 20 True True 500000 0 := by unfold authorizedFine correctionPower; decide
example : ¬ authorizedFine 15 True False 500000 0 := by unfold authorizedFine correctionPower; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区电力设施保护条例»
