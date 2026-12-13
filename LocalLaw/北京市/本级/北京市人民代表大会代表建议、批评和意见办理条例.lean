import Std

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
国家库镜像公布日 2026-07-31，施行日 2026-07-31
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会代表建议、批评和意见办理条例»

/- 原文 · 第二十五条
第二十五条　代表应当自收到答复意见之日起十五个工作日内，书面反馈对建议、批评和意见办理工作的意见。因特殊原因不能及时反馈的，应当说明情况。
-/

/-- 1 号「自收到答复意见之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft25 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue25 (elapsed : Nat) :
    ((∃ r : Int, daysLeft25 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft25] <;> omega

example : (daysLeft25 1 true 14, daysLeft25 1 true 15, daysLeft25 1 true 16, daysLeft25 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会代表建议、批评和意见办理条例»


/- 《北京市人民代表大会代表建议、批评和意见办理条例》
北京市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-07-31
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会代表建议、批评和意见办理条例».Extra4

/- 原文
第四条　对本市各方面的工作提出建议、批评和意见，是代表依法享有的权利和执行代表职务的重要方式。
代表提出建议、批评和意见是反映人民群众意愿，汇集人民群众智慧，保证人民通过人民代表大会参与管理国家事务、管理经济和文化事业、管理社会事务的重要途径。
代表建议、批评和意见是有关机关和组织科学决策、依法行政、公正司法的民意来源和重要参考。办理代表建议、批评和意见是有关机关、组织的法定职责和密切与人民群众联系的重要方式。
-/

/- 依法提出建议批评意见的主体和事项。代表依法对本市各方面工作提出建议批评和意见 -/
def deputyProposalRight (peopleCongressDeputy municipalPublicWork proposal criticism opinion : Bool) : Bool :=
  peopleCongressDeputy && municipalPublicWork && (proposal || criticism || opinion)

theorem deputyProposalRightBoundary :
    deputyProposalRight true true true true true = true ∧ deputyProposalRight true false true true true = false := by decide

example : deputyProposalRight true true true true true = true := by decide
example : deputyProposalRight true false true true true = false := by decide

/- 原文
第十六条　代表在市人民代表大会会议期间提出的建议、批评和意见，由大会秘书处于大会闭会之日，移交常务委员会统一处理。
-/

/- 秘书处闭会当日移交职责。会议期间代表提出的建议批评意见由大会秘书处在闭会当日移交常委会 -/
def deputyProposalHandover (raisedByDeputyDuringSession onClosingDay secretariat handoverToStandingCommittee : Bool) : Bool :=
  raisedByDeputyDuringSession && onClosingDay && secretariat && handoverToStandingCommittee

theorem deputyProposalHandoverBoundary :
    deputyProposalHandover true true true true = true ∧ deputyProposalHandover true true true false = false := by decide

example : deputyProposalHandover true true true true = true := by decide
example : deputyProposalHandover true true true false = false := by decide

/- 原文
第二十九条　常务委员会每年听取和审议有关机关、组织以及常务委员会代表工作委员会关于代表建议、批评和意见办理情况的报告，并将报告印发下一次人民代表大会会议。
-/

/- 常委会年度审议及印发。常委会每年听审机关组织及代表工作委员会报告，印发下一次人大会议 -/
def deputyProposalAnnualReview (standingCommittee annualHearingAndReview specifiedReports circulatedToNextCongressSession : Bool) : Bool :=
  standingCommittee && annualHearingAndReview && specifiedReports && circulatedToNextCongressSession

theorem deputyProposalAnnualReviewBoundary :
    deputyProposalAnnualReview true true true true = true ∧ deputyProposalAnnualReview true true true false = false := by decide

example : deputyProposalAnnualReview true true true true = true := by decide
example : deputyProposalAnnualReview true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会代表建议、批评和意见办理条例».Extra4
