import Std

/- 《江苏省村民委员会选举办法》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
-/

namespace LocalLaw.«江苏省».«本级».«江苏省村民委员会选举办法»

/- 原文
第二十六条　委托人办理委托投票手续，应当在选举日的五日前提交村民选举委员会。
村民选举委员会应当在选举日的二日前，对委托投票情况进行审核确认，并公布委托人和受委托人的名单。未经审核确认并公布的委托无效。
受委托人应当按照委托人的意愿投票。
-/

/- 委托投票手续。提交委托应至少提前五日，委员会应至少提前二日审核确认并公布名单。 -/
def proxyScheduleMet (daysBeforeSubmission daysBeforeReviewAndPublication : Nat) : Prop :=
  5 ≤ daysBeforeSubmission ∧ 2 ≤ daysBeforeReviewAndPublication

def proxyInvalidUnderArticle26 (confirmed published : Bool) : Prop :=
  ¬ (confirmed = true ∧ published = true)

theorem unconfirmed_or_unpublished_proxy (confirmed published : Bool)
    (missing : confirmed = false ∨ published = false) :
    proxyInvalidUnderArticle26 confirmed published := by
  cases confirmed <;> cases published <;> simp_all [proxyInvalidUnderArticle26]

example : proxyScheduleMet 5 2 := by unfold proxyScheduleMet; decide
example : ¬ proxyScheduleMet 5 1 := by unfold proxyScheduleMet; decide
example : proxyInvalidUnderArticle26 true false := by unfold proxyInvalidUnderArticle26; decide
example : ¬ proxyInvalidUnderArticle26 true true := by unfold proxyInvalidUnderArticle26; decide

/- 原文
第三十八条　罢免村民委员会成员，应当有登记参加选举的村民过半数投票，并应当经过投票的村民过半数通过，始得有效。罢免结果应当予以公告。
-/

/- 村民委员会成员罢免表决。登记参加选举的村民过半数投票，且投票村民过半数通过，方达到罢免的表决门槛。 -/
def recallVotingThreshold (registered voted inFavor : Nat) : Prop :=
  registered < 2 * voted ∧ voted < 2 * inFavor

theorem either_exact_half_defeats_recall (registered voted inFavor : Nat)
    (half : registered = 2 * voted ∨ voted = 2 * inFavor) :
    ¬ recallVotingThreshold registered voted inFavor := by
  intro reached
  rcases half with turnout | support
  · exact (Nat.ne_of_lt reached.1) turnout
  · exact (Nat.ne_of_lt reached.2) support

example : recallVotingThreshold 100 51 26 := by unfold recallVotingThreshold; decide
example : ¬ recallVotingThreshold 100 50 26 := by unfold recallVotingThreshold; decide
example : ¬ recallVotingThreshold 100 52 26 := by unfold recallVotingThreshold; decide

end LocalLaw.«江苏省».«本级».«江苏省村民委员会选举办法»
