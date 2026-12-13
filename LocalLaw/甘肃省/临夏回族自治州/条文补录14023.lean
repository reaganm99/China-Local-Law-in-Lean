import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十八条（节选）　实行政府定价、政府指导价的停车收费标准由自治州、县（市）人民政府发展改革主管部门会同住房和城乡建设等主管部门，根据不同区域、不同时段，按照差别化收费的原则制定，通过听证、论证等方式充分征求公众的意见，报本级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_2801b7164ddf_28 : Rule :=
  ⟨"实行政府定价、政府指导价的停车收费标准由自治州、县（市）人民政府发展改革主管部门会同住房和城乡建设等主管部门，根据不同区域、不同时段，按照差别化收费的原则制定，通过听证、论证等方式充分征求公众的意见，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_2801b7164ddf_28 (e : Evidence) :
    review check_2801b7164ddf_28 e = .confirmed ↔ e.scope check_2801b7164ddf_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2801b7164ddf_28.send = .yes ∧ e.recipient check_2801b7164ddf_28.office = .yes ∧
      e.purpose check_2801b7164ddf_28.act = .yes ∧ outcome check_2801b7164ddf_28 e = .yes :=
  confirmed_iff check_2801b7164ddf_28 e
example : tests check_2801b7164ddf_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
