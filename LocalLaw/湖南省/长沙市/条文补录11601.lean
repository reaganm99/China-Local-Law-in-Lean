import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第三十九条（节选）　地方性法规解释草案由常务委员会立法工作机构研究拟订，由主任会议提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_d3f3ca786257_39 : Rule :=
  ⟨"地方性法规解释草案由常务委员会立法工作机构研究拟订，由主任会议", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_d3f3ca786257_39 (e : Evidence) :
    review check_d3f3ca786257_39 e = .confirmed ↔ e.scope check_d3f3ca786257_39.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d3f3ca786257_39.send = .yes ∧ e.recipient check_d3f3ca786257_39.office = .yes ∧
      e.purpose check_d3f3ca786257_39.act = .yes ∧ outcome check_d3f3ca786257_39 e = .yes :=
  confirmed_iff check_d3f3ca786257_39 e
example : tests check_d3f3ca786257_39 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第二十九条（节选）　沩山风景名胜区管理机构负责制定考核方案报宁乡市人民政府审定。
送交审议或审核与办理记录
-/
def check_169b04385274_29 : Rule :=
  ⟨"沩山风景名胜区管理机构负责制定考核方案", "报", "宁乡市人民政府", "审定", .review⟩
theorem rule_169b04385274_29 (e : Evidence) :
    review check_169b04385274_29 e = .confirmed ↔ e.scope check_169b04385274_29.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_169b04385274_29.send = .yes ∧ e.recipient check_169b04385274_29.office = .yes ∧
      e.purpose check_169b04385274_29.act = .yes ∧ outcome check_169b04385274_29 e = .yes :=
  confirmed_iff check_169b04385274_29 e
example : tests check_169b04385274_29 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
