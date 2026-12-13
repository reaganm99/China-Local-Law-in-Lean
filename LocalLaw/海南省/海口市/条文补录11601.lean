import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第二十七条（节选）　纳入保护名录的历史建筑因不可抗力灭失或者损毁，确已失去保护意义，或者保护类型发生变化的，市住房和城乡建设行政主管部门应当会同市旅游和文化行政主管部门及时提出保护名录调整方案，征求有关方面意见，经专家论证通过后，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_606fdc3be4c2_27 : Rule :=
  ⟨"纳入保护名录的历史建筑因不可抗力灭失或者损毁，确已失去保护意义，或者保护类型发生变化的，市住房和城乡建设行政主管部门应当会同市旅游和文化行政主管部门及时提出保护名录调整方案，征求有关方面意见，经专家论证通过后，", "报", "市人民政府", "批准", .approval⟩
theorem rule_606fdc3be4c2_27 (e : Evidence) :
    review check_606fdc3be4c2_27 e = .confirmed ↔ e.scope check_606fdc3be4c2_27.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_606fdc3be4c2_27.send = .yes ∧ e.recipient check_606fdc3be4c2_27.office = .yes ∧
      e.purpose check_606fdc3be4c2_27.act = .yes ∧ outcome check_606fdc3be4c2_27 e = .yes :=
  confirmed_iff check_606fdc3be4c2_27 e
example : tests check_606fdc3be4c2_27 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
