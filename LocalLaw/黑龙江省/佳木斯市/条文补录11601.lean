import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十一条（节选）　立法规划和年度立法计划正式项目的变更和调整由常务委员会法制工作机构综合各方面的意见，提请主任会议决定。
提请决定与决定记录
-/
def check_90be3d8a3bbb_21 : Rule :=
  ⟨"立法规划和年度立法计划正式项目的变更和调整由常务委员会法制工作机构综合各方面的意见，", "提请", "主任会议", "决定", .decision⟩
theorem rule_90be3d8a3bbb_21 (e : Evidence) :
    review check_90be3d8a3bbb_21 e = .confirmed ↔ e.scope check_90be3d8a3bbb_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_90be3d8a3bbb_21.send = .yes ∧ e.recipient check_90be3d8a3bbb_21.office = .yes ∧
      e.purpose check_90be3d8a3bbb_21.act = .yes ∧ outcome check_90be3d8a3bbb_21 e = .yes :=
  confirmed_iff check_90be3d8a3bbb_21 e
example : tests check_90be3d8a3bbb_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第十三条（节选）　因不可抗力导致红色文化资源灭失、损毁，或者因法定事由需要对红色文化资源保护名录进行调整的，由县（市、区）人民政府提出调整意见，经市人民政府文化行政主管部门组织专家论证、社会公示等程序，报市人民政府批准后予以调整。
报请批准或通过与结果记录
-/
def check_1215724c5a0a_13 : Rule :=
  ⟨"因不可抗力导致红色文化资源灭失、损毁，或者因法定事由需要对红色文化资源保护名录进行调整的，由县（市、区）人民政府提出调整意见，经市人民政府文化行政主管部门组织专家论证、社会公示等程序，", "报", "市人民政府", "批准", .approval⟩
theorem rule_1215724c5a0a_13 (e : Evidence) :
    review check_1215724c5a0a_13 e = .confirmed ↔ e.scope check_1215724c5a0a_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1215724c5a0a_13.send = .yes ∧ e.recipient check_1215724c5a0a_13.office = .yes ∧
      e.purpose check_1215724c5a0a_13.act = .yes ∧ outcome check_1215724c5a0a_13 e = .yes :=
  confirmed_iff check_1215724c5a0a_13 e
example : tests check_1215724c5a0a_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
