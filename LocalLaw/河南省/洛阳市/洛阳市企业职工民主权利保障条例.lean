import Std

/- 《洛阳市企业职工民主权利保障条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2001-08-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市企业职工民主权利保障条例»

/- 原文
第十四条　企业董事会、监事会召开会议，应当于十日前将会议议题及内容书面通知职工董事、职工监事。职工董事、职工监事应当就会议议题和涉及职工切身利益的事项征询职工和工会的意见。\
职工董事、职工监事应当按照大多数职工的意愿履行职务，向职工（代表）大会负责，并定期向职工（代表）大会述职或报告工作。\
-/

/- 企业董事会、监事会召开会议的书面通知。向职工董事、职工监事提前至少十日书面告知议题及内容。 -/
def TimelyMeetingNotice (leadDays : Nat) (written hasAgenda hasContent : Bool) : Prop :=
  10 ≤ leadDays ∧ written = true ∧ hasAgenda = true ∧ hasContent = true

theorem notice_of_eleven_days (leadDays : Nat) (h : 11 ≤ leadDays) :
    TimelyMeetingNotice leadDays true true true :=
  ⟨Nat.le_trans (by decide : 10 ≤ 11) h, rfl, rfl, rfl⟩

example : TimelyMeetingNotice 10 true true true := by
  unfold TimelyMeetingNotice
  decide

example : ¬ TimelyMeetingNotice 9 true true true := by
  unfold TimelyMeetingNotice
  decide

example : ¬ TimelyMeetingNotice 12 true true false := by
  unfold TimelyMeetingNotice
  decide

/- 原文
第十六条　国有、集体及国有、集体控股企业实行厂务公开制度。凡涉及企业经营管理、职工切身利益、企业领导人廉洁自律的重大事项以及绝大多数职工认为应当公开的事项，除法律另有规定和企业的商业秘密外，都应当通过职工（代表）大会、厂务公开栏等形式予以公开，听取职工意见，接受职工监督。\
厂务公开的具体范围、内容和程序由职工（代表）大会讨论决定。\
-/

/- 实行厂务公开制度的企业的事项公开义务。相关重大事项或绝大多数职工要求公开的事项原则上应公开。法律另有规定或涉及企业商业秘密的事项属于例外。 -/
def FactoryDisclosureRequired
    (coveredEnterprise majorMatter employeeDemand legalException tradeSecret : Bool) : Prop :=
  coveredEnterprise = true ∧ (majorMatter = true ∨ employeeDemand = true) ∧
    legalException = false ∧ tradeSecret = false

theorem trade_secret_excludes_disclosure_duty (coveredEnterprise majorMatter employeeDemand legalException : Bool) :
    ¬ FactoryDisclosureRequired coveredEnterprise majorMatter employeeDemand legalException true := by
  intro required
  cases required.2.2.2

example : FactoryDisclosureRequired true false true false false := by
  unfold FactoryDisclosureRequired
  decide

example : ¬ FactoryDisclosureRequired true true true true false := by
  unfold FactoryDisclosureRequired
  decide

end LocalLaw.«河南省».«洛阳市».«洛阳市企业职工民主权利保障条例»
