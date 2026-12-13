import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十二条（节选）　列入常务委员会会议建议议程的报告，主任会议可以先交有关专门委员会提出审查报告或者常务委员会有关工作机构提出审查意见，再由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_f49b044c4245_32 : Rule :=
  ⟨"列入常务委员会会议建议议程的报告，主任会议可以先交有关专门委员会提出审查报告或者常务委员会有关工作机构提出审查意见，再由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_f49b044c4245_32 (e : Evidence) :
    review check_f49b044c4245_32 e = .confirmed ↔ e.scope check_f49b044c4245_32.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f49b044c4245_32.send = .yes ∧ e.recipient check_f49b044c4245_32.office = .yes ∧
      e.purpose check_f49b044c4245_32.act = .yes ∧ outcome check_f49b044c4245_32 e = .yes :=
  confirmed_iff check_f49b044c4245_32 e
example : tests check_f49b044c4245_32 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十九条（节选）　常务委员会会议通过的地方性法规由常务委员会办事机构将有关备案材料报自治区人民代表大会常务委员会；常务委员会会议作出的法规性决议、决定，由常务委员会办事机构报自治区人民代表大会常务委员会备案。
备案报送与收件事实
-/
def check_f49b044c4245_49 : Rule :=
  ⟨"常务委员会会议通过的地方性法规由常务委员会办事机构将有关备案材料报自治区人民代表大会常务委员会；常务委员会会议作出的法规性决议、决定，由常务委员会办事机构", "报", "自治区人民代表大会常务委员会", "备案", .filing⟩
theorem rule_f49b044c4245_49 (e : Evidence) :
    review check_f49b044c4245_49 e = .confirmed ↔ e.scope check_f49b044c4245_49.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f49b044c4245_49.send = .yes ∧ e.recipient check_f49b044c4245_49.office = .yes ∧
      e.purpose check_f49b044c4245_49.act = .yes ∧ outcome check_f49b044c4245_49 e = .yes :=
  confirmed_iff check_f49b044c4245_49 e
example : tests check_f49b044c4245_49 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
