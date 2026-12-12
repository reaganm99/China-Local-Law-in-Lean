import Std

/-
《北京市城市基础设施特许经营条例》 · 2005年12月1日通过，2006年3月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
-/

namespace LocalLaw.«北京市».«城市基础设施特许经营»

/- 原文
第十一条
实施机关按照实施方案，通过招标等公平竞争方式确定特许经营者并与之签订特许经营协议。
-/

-- 限于实施机关确定特许经营者并签约的程序，招标以外的方式也可满足公平竞争要求。
@[reducible]
def selectionProcedure (followsPlan fairCompetition agreementSigned : Bool) : Prop :=
  followsPlan = true ∧ fairCompetition = true ∧ agreementSigned = true

theorem selectionNeedsFairCompetition (fairCompetition : Bool) :
    selectionProcedure true fairCompetition true ↔ fairCompetition = true := by
  simp [selectionProcedure]

example : selectionProcedure true true true := by decide
example : ¬ selectionProcedure true false true := by decide
example : ¬ selectionProcedure true true false := by decide

/- 原文
第十三条
特许经营协议中约定的特许经营期限根据行业特点、经营规模、经营方式等因素确定，但最长不得超过三十年。
-/

-- 仅检验条文的上限，具体期限由相关因素决定。
@[reducible]
def withinTermCap (years : Nat) : Prop := years ≤ 30

theorem maximumTermBoundary : withinTermCap 30 ∧ ¬ withinTermCap 31 := by decide

example : withinTermCap 20 := by decide
example : ¬ withinTermCap 45 := by decide

/- 原文
第十六条
对于微利或者享受财政补贴的项目，特许经营协议中可以约定减免特许经营权使用费。
-/

-- 仅判断协议可约定减免的条件。
@[reducible]
def feeReliefMayBeAgreed (lowProfit enjoysFiscalSubsidy : Bool) : Prop :=
  lowProfit = true ∨ enjoysFiscalSubsidy = true

theorem feeReliefEligibility (lowProfit : Bool) :
    feeReliefMayBeAgreed lowProfit false ↔ lowProfit = true := by
  simp [feeReliefMayBeAgreed]

example : feeReliefMayBeAgreed false true := by decide
example : feeReliefMayBeAgreed true false := by decide
example : ¬ feeReliefMayBeAgreed false false := by decide

end LocalLaw.«北京市».«城市基础设施特许经营»
