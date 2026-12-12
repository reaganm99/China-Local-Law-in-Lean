import Std

/- 《广西壮族自治区水能资源开发利用管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水能资源开发利用管理条例»

/- 原文
第十五条　水能资源开发利用项目可以转让。未动工或者虽已动工但投入资金未达到建设项目总投资额的百分之二十五的，不得转让。
水能资源开发利用项目业主转让水能资源开发利用项目，应当自签订转让合同之日起三十日内到有管理权限的水行政主管部门办理变更手续。
-/

/- 水能资源项目转让及变更。项目须已动工且投入资金至少达到总投资额的百分之二十五，转让合同签订后三十日内办理变更。 -/
def transferAndChange (started : Bool) (invested total elapsedDays : Nat) : Prop :=
  started = true ∧ total ≤ 4 * invested ∧ elapsedDays ≤ 30

theorem transferAndChangeConditions (started : Bool) (invested total elapsedDays : Nat)
    (h : transferAndChange started invested total elapsedDays) :
    started = true ∧ total ≤ 4 * invested ∧ elapsedDays ≤ 30 := h

example : transferAndChange true 25 100 30 := by unfold transferAndChange; decide
example : ¬ transferAndChange false 25 100 30 := by unfold transferAndChange; decide
example : ¬ transferAndChange true 24 100 30 := by unfold transferAndChange; decide
example : ¬ transferAndChange true 25 100 31 := by unfold transferAndChange; decide

/- 原文
第十九条　水能资源开发利用项目建设工程应当按照国家有关规定进行验收。县级以上人民政府水行政主管部门应当按照管理权限组织蓄水验收和竣工验收。
未经验收或者验收不合格的，不得投入生产运行。
-/

/- 水能资源项目投入生产运行前的工程验收。未经验收或者验收不合格的项目不得投入生产运行。 -/
def barredOperation (accepted passed : Bool) : Prop :=
  accepted = false ∨ passed = false

theorem barredOperationLacksQualifiedAcceptance (accepted passed : Bool)
    (h : barredOperation accepted passed) : ¬ (accepted = true ∧ passed = true) := by
  intro ⟨ha, hp⟩
  rcases h with h | h
  · simp [ha] at h
  · simp [hp] at h

example : barredOperation false false := by unfold barredOperation; decide
example : barredOperation true false := by unfold barredOperation; decide
example : ¬ barredOperation true true := by unfold barredOperation; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区水能资源开发利用管理条例»
