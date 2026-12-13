import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十一条（节选）　城市和县人民政府所在地镇的中心区主、次干道临街建筑物和其他高层建筑物、大型公共建筑物的建设应当提交两个以上修建性详细规划或者建设工程设计方案，经专家论证后，报城乡规划主管部门审查。
送交审议或审核与办理记录
-/
def check_452da1ed019b_21 : Rule :=
  ⟨"城市和县人民政府所在地镇的中心区主、次干道临街建筑物和其他高层建筑物、大型公共建筑物的建设应当提交两个以上修建性详细规划或者建设工程设计方案，经专家论证后，", "报", "城乡规划主管部门", "审查", .review⟩
theorem rule_452da1ed019b_21 (e : Evidence) :
    review check_452da1ed019b_21 e = .confirmed ↔ e.scope check_452da1ed019b_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_452da1ed019b_21.send = .yes ∧ e.recipient check_452da1ed019b_21.office = .yes ∧
      e.purpose check_452da1ed019b_21.act = .yes ∧ outcome check_452da1ed019b_21 e = .yes :=
  confirmed_iff check_452da1ed019b_21 e
example : tests check_452da1ed019b_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
