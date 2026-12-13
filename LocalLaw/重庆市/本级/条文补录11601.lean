import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二十九条（节选）　对无法辨认的选票，经监票人认定，提交居民选举委员会审查。
送交审议或审核与办理记录
-/
def check_5dc78122069b_29 : Rule :=
  ⟨"对无法辨认的选票，经监票人认定，", "提交", "居民选举委员会", "审查", .review⟩
theorem rule_5dc78122069b_29 (e : Evidence) :
    review check_5dc78122069b_29 e = .confirmed ↔ e.scope check_5dc78122069b_29.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5dc78122069b_29.send = .yes ∧ e.recipient check_5dc78122069b_29.office = .yes ∧
      e.purpose check_5dc78122069b_29.act = .yes ∧ outcome check_5dc78122069b_29 e = .yes :=
  confirmed_iff check_5dc78122069b_29 e
example : tests check_5dc78122069b_29 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三十六条（节选）　在桥梁上架设各类管线等设施的，须按国家有关规定报城市管理主管部门批准。
报请批准或通过与结果记录
-/
def check_c13323a40263_36 : Rule :=
  ⟨"在桥梁上架设各类管线等设施的，须按国家有关规定", "报", "城市管理主管部门", "批准", .approval⟩
theorem rule_c13323a40263_36 (e : Evidence) :
    review check_c13323a40263_36 e = .confirmed ↔ e.scope check_c13323a40263_36.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c13323a40263_36.send = .yes ∧ e.recipient check_c13323a40263_36.office = .yes ∧
      e.purpose check_c13323a40263_36.act = .yes ∧ outcome check_c13323a40263_36 e = .yes :=
  confirmed_iff check_c13323a40263_36 e
example : tests check_c13323a40263_36 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《重庆市高等级公路管线工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878272635ff
原文节选
第七条（节选）　市公路主管部门在公路工程初步设计前，会同规划管理及有关部门和管线建设单位，共同对公路工程与相关的管线工程进行统筹规划，并将方案报市规划管理部门审批后纳入工程设计。
送交审议或审核与办理记录
-/
def check_6a3a61f06dc8_7 : Rule :=
  ⟨"市公路主管部门在公路工程初步设计前，会同规划管理及有关部门和管线建设单位，共同对公路工程与相关的管线工程进行统筹规划，并将方案", "报", "市规划管理部门", "审批", .review⟩
theorem rule_6a3a61f06dc8_7 (e : Evidence) :
    review check_6a3a61f06dc8_7 e = .confirmed ↔ e.scope check_6a3a61f06dc8_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6a3a61f06dc8_7.send = .yes ∧ e.recipient check_6a3a61f06dc8_7.office = .yes ∧
      e.purpose check_6a3a61f06dc8_7.act = .yes ∧ outcome check_6a3a61f06dc8_7 e = .yes :=
  confirmed_iff check_6a3a61f06dc8_7 e
example : tests check_6a3a61f06dc8_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
