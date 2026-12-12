import Std

/- 《河北省企业集体协商条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
-/

namespace LocalLaw.«河北省».«本级».«河北省企业集体协商条例»

/- 原文
第二十九条　集体合同草案应当由工会或者职工方协商代表提交职工代表大会或者职工大会审议通过。职工代表大会或者职工大会讨论集体合同草案，应当有三分之二以上职工代表或者全体职工三分之二以上出席，经全体职工代表过半数或者全体职工过半数同意，方获通过。集体合同草案通过后，由双方首席协商代表签字盖章。
集体合同草案未获通过的，双方协商代表应当就未通过事项进行补充协商后，在三十日内再次提交审议。
-/

/- 第二款的会议出席与表决门槛。以全体有资格人员为分母计算出席人数与同意人数 -/
def DraftThreshold (total present yesVotes : Nat) : Prop :=
  2 * total ≤ 3 * present ∧ total < 2 * yesVotes

theorem draftThreshold_iff (total present yesVotes : Nat) :
    DraftThreshold total present yesVotes ↔
      2 * total ≤ 3 * present ∧ total / 2 < yesVotes := by
  unfold DraftThreshold
  omega

example : DraftThreshold 12 8 7 := by unfold DraftThreshold; decide
example : ¬ DraftThreshold 12 8 6 := by unfold DraftThreshold; decide
example : ¬ DraftThreshold 12 7 7 := by unfold DraftThreshold; decide

/- 原文
第三十一条　集体合同的期限为一至三年，工资专项集体合同期限一般为一年。
集体合同期满前六十日内，双方应当依照本条例规定的程序重新协商、签订或者续订集体合同。
-/

/- 第一款的一般集体合同期限。以完整年数表示一般集体合同的期限，下限一年且上限三年 -/
def OrdinaryTerm (years : Nat) : Prop := 1 ≤ years ∧ years ≤ 3

theorem ordinaryTerm_iff (years : Nat) :
    OrdinaryTerm years ↔ years = 1 ∨ years = 2 ∨ years = 3 := by
  unfold OrdinaryTerm
  omega

example : OrdinaryTerm 3 := by unfold OrdinaryTerm; decide
example : ¬ OrdinaryTerm 4 := by unfold OrdinaryTerm; decide

end LocalLaw.«河北省».«本级».«河北省企业集体协商条例»
