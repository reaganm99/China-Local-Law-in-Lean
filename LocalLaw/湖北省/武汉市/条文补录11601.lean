import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十五条（节选）　因历史文化风貌保护和城市建设发展，需要对历史文化风貌街区实施保护改造的，由所在地区人民政府在征求市规划、房屋、文物主管部门意见和有关方面意见后，报请专家委员会评审；评审同意的，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_a8199ea501d2_25 : Rule :=
  ⟨"因历史文化风貌保护和城市建设发展，需要对历史文化风貌街区实施保护改造的，由所在地区人民政府在征求市规划、房屋、文物主管部门意见和有关方面意见后，报请专家委员会评审；评审同意的，", "报", "市人民政府", "批准", .approval⟩
theorem rule_a8199ea501d2_25 (e : Evidence) :
    review check_a8199ea501d2_25 e = .confirmed ↔ e.scope check_a8199ea501d2_25.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a8199ea501d2_25.send = .yes ∧ e.recipient check_a8199ea501d2_25.office = .yes ∧
      e.purpose check_a8199ea501d2_25.act = .yes ∧ outcome check_a8199ea501d2_25 e = .yes :=
  confirmed_iff check_a8199ea501d2_25 e
example : tests check_a8199ea501d2_25 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
