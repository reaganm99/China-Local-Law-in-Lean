import Std

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国工会法》办法»

/- 原文
第八条　因工作需要调动工会主席、副主席工作的，应当事先书面征得本级工会委员会和上一级工会的同意，有关工会组织应当在接到书面意见之日起三十日内作出书面答复。
工会主席、副主席、经费审查委员会主任空缺时，应及时补选，空缺时间不得超过六个月。
-/

/- 工会主席和副主席因工作需要调动的程序。调动前需取得本级工会委员会和上一级工会的书面同意，两个组织各自在收到书面意见后三十日内书面答复。 -/
def meetsTransferProcedure (localConsent upperConsent localWritten upperWritten : Prop)
    (localDays upperDays : Nat) : Prop :=
  localConsent ∧ upperConsent ∧ localWritten ∧ upperWritten ∧
    localDays ≤ 30 ∧ upperDays ≤ 30

theorem transferRequiresUpperConsent {localConsent upperConsent localWritten upperWritten : Prop}
    {localDays upperDays : Nat} (missing : ¬ upperConsent) :
    ¬ meetsTransferProcedure localConsent upperConsent localWritten upperWritten localDays upperDays :=
  fun compliance => missing compliance.2.1

example : meetsTransferProcedure True True True True 30 30 := by
  unfold meetsTransferProcedure
  decide

example : ¬ meetsTransferProcedure True True True True 30 31 := by
  unfold meetsTransferProcedure
  decide

/- 原文
第十三条　用人单位单方面解除职工劳动合同时，应当在作出解除合同的决定前十日将理由通知工会，工会应当在七日内召开有关会议研究并提出意见。对工会提出的不同意见，用人单位应当及时研究并在七日内书面答复工会。
-/

/- 用人单位单方解除劳动合同的通知与工会意见程序。以作出决定前十日通知理由、工会七日内开会提出意见为约束。如工会提出不同意见，用人单位须及时研究并于七日内书面答复。 -/
def meetsTerminationConsultation (noticeLead unionDays replyDays : Nat)
    (reasonGiven unionMeetingAndOpinion disagreement timelyReview writtenReply : Prop) : Prop :=
  10 ≤ noticeLead ∧ reasonGiven ∧ unionDays ≤ 7 ∧ unionMeetingAndOpinion ∧
    (disagreement → timelyReview ∧ writtenReply ∧ replyDays ≤ 7)

theorem disagreementRequiresWrittenReply {lead unionDays replyDays : Nat}
    {reasonGiven unionMeetingAndOpinion disagreement timelyReview writtenReply : Prop}
    (h : meetsTerminationConsultation lead unionDays replyDays reasonGiven unionMeetingAndOpinion
      disagreement timelyReview writtenReply) (differed : disagreement) : writtenReply :=
  (h.2.2.2.2 differed).2.1

example : meetsTerminationConsultation 10 7 7 True True True True True := by
  unfold meetsTerminationConsultation
  decide

example : ¬ meetsTerminationConsultation 10 7 8 True True True True True := by
  unfold meetsTerminationConsultation
  decide

example : meetsTerminationConsultation 10 7 8 True True False False False := by
  unfold meetsTerminationConsultation
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国工会法》办法»
