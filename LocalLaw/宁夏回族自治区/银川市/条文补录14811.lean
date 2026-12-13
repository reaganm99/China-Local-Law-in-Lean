import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十一条（节选）　豁免清单由市人民政府住房和城乡建设部门会同相关部门制定，报市人民政府批准后公布实施。
报请批准或通过与结果记录
-/
def check_3d73bede9706_11 : Rule :=
  ⟨"豁免清单由市人民政府住房和城乡建设部门会同相关部门制定，", "报", "市人民政府", "批准", .approval⟩
theorem rule_3d73bede9706_11 (e : Evidence) :
    review check_3d73bede9706_11 e = .confirmed ↔ e.scope check_3d73bede9706_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_3d73bede9706_11.send = .yes ∧ e.recipient check_3d73bede9706_11.office = .yes ∧
      e.purpose check_3d73bede9706_11.act = .yes ∧ outcome check_3d73bede9706_11 e = .yes :=
  confirmed_iff check_3d73bede9706_11 e
example : tests check_3d73bede9706_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
