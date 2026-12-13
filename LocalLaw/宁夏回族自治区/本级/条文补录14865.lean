import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第七条（节选）　交通、水利等专业勘察、设计单位申请甲、乙级资质的经自治区有关专业主管部门初审，由自治区建设行政主管部门审核后，按照有关规定办理报批手续；申请丙、丁级资质的，经单位所在地县级以上人民政府有关专业主管部门初审，由单位所在地县级以上人民政府建设行政主管部门审核后，报自治区建设行政主管部门审批。
送交审议或审核与办理记录
-/
def check_6ee58cbdb214_7 : Rule :=
  ⟨"交通、水利等专业勘察、设计单位申请甲、乙级资质的经自治区有关专业主管部门初审，由自治区建设行政主管部门审核后，按照有关规定办理报批手续；申请丙、丁级资质的，经单位所在地县级以上人民政府有关专业主管部门初审，由单位所在地县级以上人民政府建设行政主管部门审核后，", "报", "自治区建设行政主管部门", "审批", .review⟩
theorem rule_6ee58cbdb214_7 (e : Evidence) :
    review check_6ee58cbdb214_7 e = .confirmed ↔ e.scope check_6ee58cbdb214_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_6ee58cbdb214_7.send = .yes ∧ e.recipient check_6ee58cbdb214_7.office = .yes ∧
      e.purpose check_6ee58cbdb214_7.act = .yes ∧ outcome check_6ee58cbdb214_7 e = .yes :=
  confirmed_iff check_6ee58cbdb214_7 e
example : tests check_6ee58cbdb214_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十条（节选）　蓄滞洪区范围在防洪规划或者防御洪水方案中划定，并报请自治区人民政府批准后予以公告。
报请批准或通过与结果记录
-/
def check_1c7120a31bcb_20 : Rule :=
  ⟨"蓄滞洪区范围在防洪规划或者防御洪水方案中划定，并", "报请", "自治区人民政府", "批准", .approval⟩
theorem rule_1c7120a31bcb_20 (e : Evidence) :
    review check_1c7120a31bcb_20 e = .confirmed ↔ e.scope check_1c7120a31bcb_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1c7120a31bcb_20.send = .yes ∧ e.recipient check_1c7120a31bcb_20.office = .yes ∧
      e.purpose check_1c7120a31bcb_20.act = .yes ∧ outcome check_1c7120a31bcb_20 e = .yes :=
  confirmed_iff check_1c7120a31bcb_20 e
example : tests check_1c7120a31bcb_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
