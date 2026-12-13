import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十条（节选）　自治州、县（市）人民政府教育行政部门根据本行政区域内适龄儿童入园需求，会同发展和改革、财政、自然资源、住房和城乡建设等部门，按照幼儿园布局专项规划提出公办幼儿园年度建设计划，报同级人民政府批准，所需资金列入财政预算。
报请批准或通过与结果记录
-/
def check_25a9e8f2d5c8_20 : Rule :=
  ⟨"自治州、县（市）人民政府教育行政部门根据本行政区域内适龄儿童入园需求，会同发展和改革、财政、自然资源、住房和城乡建设等部门，按照幼儿园布局专项规划提出公办幼儿园年度建设计划，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_25a9e8f2d5c8_20 (e : Evidence) :
    review check_25a9e8f2d5c8_20 e = .confirmed ↔ e.scope check_25a9e8f2d5c8_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_25a9e8f2d5c8_20.send = .yes ∧ e.recipient check_25a9e8f2d5c8_20.office = .yes ∧
      e.purpose check_25a9e8f2d5c8_20.act = .yes ∧ outcome check_25a9e8f2d5c8_20 e = .yes :=
  confirmed_iff check_25a9e8f2d5c8_20 e
example : tests check_25a9e8f2d5c8_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十七条（节选）　自治州人民政府水行政主管部门负责樟江干流河道管理范围的划定，樟江流域内县级人民政府水行政主管部门负责樟江支流河道管理范围的划定，报同级人民政府批准，并立桩定界。
报请批准或通过与结果记录
-/
def check_8afa5423811a_17 : Rule :=
  ⟨"自治州人民政府水行政主管部门负责樟江干流河道管理范围的划定，樟江流域内县级人民政府水行政主管部门负责樟江支流河道管理范围的划定，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_8afa5423811a_17 (e : Evidence) :
    review check_8afa5423811a_17 e = .confirmed ↔ e.scope check_8afa5423811a_17.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8afa5423811a_17.send = .yes ∧ e.recipient check_8afa5423811a_17.office = .yes ∧
      e.purpose check_8afa5423811a_17.act = .yes ∧ outcome check_8afa5423811a_17 e = .yes :=
  confirmed_iff check_8afa5423811a_17 e
example : tests check_8afa5423811a_17 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
