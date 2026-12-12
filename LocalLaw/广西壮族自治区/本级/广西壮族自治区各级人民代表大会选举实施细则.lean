import Std

/- 《广西壮族自治区各级人民代表大会选举实施细则》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-03-31，施行日 2016-03-31
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会选举实施细则»

/- 原文
第二十九条　选民名单应当在选举日的二十日以前，由选举委员会在选区或者选民小组张榜公布。
对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日前作出判决。人民法院的判决为最后决定。
-/

/- 选民名单公布与申诉处理期限。名单至少提前二十日公布，公布后五日内可申诉，选举委员会须在三日内作出处理决定。 -/
def rollDeadlines (publicationLead complaintDelay decisionDelay : Nat) : Prop :=
  20 ≤ publicationLead ∧ complaintDelay ≤ 5 ∧ decisionDelay ≤ 3

theorem publicationLead_of_rollDeadlines {publicationLead complaintDelay decisionDelay : Nat}
    (h : rollDeadlines publicationLead complaintDelay decisionDelay) :
    20 ≤ publicationLead := h.1

example : rollDeadlines 20 5 3 := by
  unfold rollDeadlines
  decide

example : ¬ rollDeadlines 20 6 3 := by
  unfold rollDeadlines
  decide

example : ¬ rollDeadlines 20 5 4 := by
  unfold rollDeadlines
  decide

/- 原文
第四十一条　每个选民在一次选举中只有一个投票权。
选民如果在选举期间外出，经选举委员会或者由选举委员会授权的选区选举工作组同意，可以书面委托其他选民代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
-/

/- 外出选民委托投票。选举期间外出的选民经选举委员会或获授权的选区选举工作组同意，可书面委托其他选民投票。受托人接受委托合计不得超过三人，并须按委托人意愿投票。 -/
def proxyRule (away committeeConsent authorizedGroupConsent written otherVoter followsWishes : Bool)
    (mandates : Nat) : Prop :=
  away = true ∧ (committeeConsent = true ∨ authorizedGroupConsent = true) ∧
    written = true ∧ otherVoter = true ∧ followsWishes = true ∧ mandates ≤ 3

theorem proxyRule_excludes_excess
    {away committeeConsent authorizedGroupConsent written otherVoter followsWishes : Bool}
    {mandates : Nat} (h : 3 < mandates) :
    ¬ proxyRule away committeeConsent authorizedGroupConsent written otherVoter followsWishes mandates :=
  fun valid => (Nat.not_lt_of_ge valid.2.2.2.2.2) h

example : proxyRule true false true true true true 3 := by
  unfold proxyRule
  decide

example : ¬ proxyRule true true false true true true 4 := by
  unfold proxyRule
  decide

example : ¬ proxyRule true false false true true true 1 := by
  unfold proxyRule
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会选举实施细则»
