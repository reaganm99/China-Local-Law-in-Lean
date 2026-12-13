import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十三条（节选）　在三江并流遗产地风景名胜区一级保护区内，对保护三江并流遗产地确有不利影响的居民点，有关县人民政府应当拟定搬迁计划，按照审批权限报县级以上人民政府批准后，逐步实施搬迁。
报请批准或通过与结果记录
-/
def check_66a9e790836c_13 : Rule :=
  ⟨"在三江并流遗产地风景名胜区一级保护区内，对保护三江并流遗产地确有不利影响的居民点，有关县人民政府应当拟定搬迁计划，按照审批权限", "报", "县级以上人民政府", "批准", .approval⟩
theorem rule_66a9e790836c_13 (e : Evidence) :
    review check_66a9e790836c_13 e = .confirmed ↔ e.scope check_66a9e790836c_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_66a9e790836c_13.send = .yes ∧ e.recipient check_66a9e790836c_13.office = .yes ∧
      e.purpose check_66a9e790836c_13.act = .yes ∧ outcome check_66a9e790836c_13 e = .yes :=
  confirmed_iff check_66a9e790836c_13 e
example : tests check_66a9e790836c_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十六条（节选）　农业环境污染整治区的划定范围和整治方案，由县级以上农业行政主管部门会同同级环境保护行政主管部门拟定，报同级人民政府批准后由有关部门组织实施。
报请批准或通过与结果记录
-/
def check_5daa6db1bd0f_16 : Rule :=
  ⟨"农业环境污染整治区的划定范围和整治方案，由县级以上农业行政主管部门会同同级环境保护行政主管部门拟定，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_5daa6db1bd0f_16 (e : Evidence) :
    review check_5daa6db1bd0f_16 e = .confirmed ↔ e.scope check_5daa6db1bd0f_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5daa6db1bd0f_16.send = .yes ∧ e.recipient check_5daa6db1bd0f_16.office = .yes ∧
      e.purpose check_5daa6db1bd0f_16.act = .yes ∧ outcome check_5daa6db1bd0f_16 e = .yes :=
  confirmed_iff check_5daa6db1bd0f_16 e
example : tests check_5daa6db1bd0f_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
