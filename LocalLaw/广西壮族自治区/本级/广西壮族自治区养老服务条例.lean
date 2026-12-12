import Std

/- 《广西壮族自治区养老服务条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-11-25，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区养老服务条例»

/- 原文
第三十五条　养老机构暂停、终止养老服务的，除不可抗力或者其他突发情况外，应当提前六十日书面通知老年人或者其代理人，并书面告知民政部门。老年人需要安置的，养老机构应当与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助，并全程监督管理。养老机构终止服务后，应当依法清算并办理注销登记。
-/

/- 养老机构暂停、终止服务的提前书面通知。服务暂停或者终止且无不可抗力或其他突发情况时，须至少提前六十日书面通知老年人或者其代理人，并书面告知民政部门。 -/
def noticeSatisfied (suspends terminates forceMajeure otherEmergency : Bool)
    (days : Nat) (residentWritten civilAffairsWritten : Bool) : Prop :=
  ((suspends = true ∨ terminates = true) ∧
    forceMajeure = false ∧ otherEmergency = false) →
    60 ≤ days ∧ residentWritten = true ∧ civilAffairsWritten = true

theorem short_notice_fails (days : Nat) (h : days < 60)
    (residentWritten civilAffairsWritten : Bool) :
    ¬ noticeSatisfied true false false false days residentWritten civilAffairsWritten := by
  intro compliant
  have enough := (compliant ⟨Or.inl rfl, rfl, rfl⟩).1
  omega

example : noticeSatisfied false true false false 60 true true := by
  unfold noticeSatisfied
  decide
example : ¬ noticeSatisfied true false false false 60 true false := by
  unfold noticeSatisfied
  decide
example : noticeSatisfied true false true false 0 false false := by
  unfold noticeSatisfied
  decide

/- 原文
第五十条　县级以上人民政府应当将社会福利彩票公益金本级留成的百分之六十以上用于支持发展养老服务事业。
鼓励有条件的农村集体经济组织、村民委员会、村民小组依法将集体经济收益按照一定比例用于解决本集体老年人的养老服务需求。
-/

/- 福利彩票公益金本级留成用于养老服务事业的最低比例。县级以上人民政府用于发展养老服务事业的金额至少为社会福利彩票公益金本级留成的百分之六十。金额以统一的最小货币单位计。 -/
def eldercareFundCompliant (retained spent : Nat) : Prop :=
  60 * retained ≤ 100 * spent

theorem eldercare_fund_minimum (unit spent : Nat)
    (h : eldercareFundCompliant (5 * unit) spent) : 3 * unit ≤ spent := by
  unfold eldercareFundCompliant at h
  omega

example : eldercareFundCompliant 100 60 := by
  unfold eldercareFundCompliant
  decide
example : ¬ eldercareFundCompliant 100 59 := by
  unfold eldercareFundCompliant
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区养老服务条例»
