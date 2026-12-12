import Std

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例»

/- 原文
第十三条　规范性文件应当自公布之日起三十日内报送备案。
规范性文件报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草或者修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
规范性文件报送备案的，制定机关应当按照规定的格式标准和要求报送一式两份的纸质备案材料及其电子文本。电子文本应当通过备案审查信息平台报送。
-/

/- 报送期限、份数和公告。自公布之日起三十日内报送两份纸质材料，经平台报送电子文本，有公布公告的应同时报送公告。 -/
def filingSubmissionMeetsSelectedRequirements (elapsedDays paperCopies : Nat)
    (platformCopy hasAnnouncement sentAnnouncement : Bool) : Bool :=
  decide (elapsedDays ≤ 30) && decide (paperCopies = 2) &&
    platformCopy && (!hasAnnouncement || sentAnnouncement)

theorem announcedDocumentRequiresNotice (days copies : Nat) (platformCopy : Bool) :
    filingSubmissionMeetsSelectedRequirements days copies platformCopy true false = false := by
  unfold filingSubmissionMeetsSelectedRequirements
  simp

example : filingSubmissionMeetsSelectedRequirements 30 2 true false false = true := by decide
example : filingSubmissionMeetsSelectedRequirements 31 2 true true true = false := by decide

/- 原文
第二十八条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
（一）建议审查的理由不明确或者明显不成立；
（二）此前对建议审查的同一事项进行过审查，已有审查结论；
（三）建议审查的规范性文件相关规定已经修改、废止或者失效；
（四）制定机关同意修改或者废止建议审查的规范性文件并提出书面处理计划；
（五）其他不需启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起十日内告知审查建议提起人，并说明理由。
-/

/- 可不启动审查的事由及决定通知期限。列举情形可不启动审查，其中制定机关同意修改或废止的，还须提出书面处理计划。作出不启动决定后应于十日内告知提起人并说明理由。 -/
def mayDeclineReview (unclearOrUnfounded previouslyConcluded noLongerInEffect
    agreesToChange writtenPlan otherGround : Bool) : Bool :=
  unclearOrUnfounded || previouslyConcluded || noLongerInEffect ||
    (agreesToChange && writtenPlan) || otherGround

def declineNoticeMeetsRequirements (elapsedDays : Nat) (notified explained : Bool) : Bool :=
  decide (elapsedDays ≤ 10) && notified && explained

theorem agreementAloneIsInsufficient : mayDeclineReview false false false true false false = false :=
  rfl

example : mayDeclineReview false false false true true false = true := rfl
example : mayDeclineReview false false false false true false = false := rfl
example : declineNoticeMeetsRequirements 10 true true = true := by decide
example : declineNoticeMeetsRequirements 11 true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例»
