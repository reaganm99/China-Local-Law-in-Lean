import Std

/- 《山西省企业民主管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2005-05-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
-/

namespace LocalLaw.«山西省».«本级».«山西省企业民主管理条例»

/- 原文
第十五条　职工代表依法行使职权，任何组织和个人不得阻挠和打击报复。
职工代表自任职后，尚未履行的劳动合同期限短于其任期的，经征得职工代表同意后，劳动合同期限延长至任期届满，但任职期间有侵害职工利益的行为或者达到法定退休年龄以及国家另有规定的除外。
-/

/- 第二款。职工代表剩余劳动合同期限短于任期且本人同意的，无三项例外时延长至任期届满 -/
def extendRepresentativesContract (remainingContract term : Nat)
    (consents harmedWorkers reachedRetirement nationalProvision : Bool) : Bool :=
  decide (remainingContract < term) && consents &&
    !harmedWorkers && !reachedRetirement && !nationalProvision

theorem nationalProvisionBlocksExtension (remainingContract term : Nat)
    (consents harmedWorkers reachedRetirement : Bool) :
    extendRepresentativesContract remainingContract term
      consents harmedWorkers reachedRetirement true = false := by
  simp [extendRepresentativesContract]

example : extendRepresentativesContract 1 2 true false false false = true := by decide
example : extendRepresentativesContract 2 2 true false false false = false := by decide
example : extendRepresentativesContract 1 2 true true false false = false := by decide

/- 原文
第二十一条　职工（代表）大会应当有全体职工（代表）2/3以上出席，方可召开。会议的议案等主要文件，应当在会议召开7日前发给职工（代表），并由职工代表向职工征求意见。
-/

/- 召开会议及会前程序。至少三分之二出席，主要文件至少提前七日发给职工或职工代表，代表向职工征求意见 -/
def meetingConditions (attendees eligible noticeDays : Nat)
    (consulted : Bool) : Prop :=
  2 * eligible ≤ 3 * attendees ∧ 7 ≤ noticeDays ∧ consulted = true

theorem noticeDeadlineWithQuorum (attendees eligible noticeDays : Nat)
    (quorum : 2 * eligible ≤ 3 * attendees) :
    meetingConditions attendees eligible noticeDays true ↔ 7 ≤ noticeDays := by
  simp [meetingConditions, quorum]

example : meetingConditions 6 9 7 true := by unfold meetingConditions; decide
example : ¬ meetingConditions 5 9 7 true := by unfold meetingConditions; decide
example : ¬ meetingConditions 6 9 6 true := by unfold meetingConditions; decide

end LocalLaw.«山西省».«本级».«山西省企业民主管理条例»
