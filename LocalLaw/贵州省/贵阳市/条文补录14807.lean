import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十八条（节选）　采用政府投资建设运营的城市轨道交通线路，需要实行运营补贴的，补贴方案由城市轨道交通运营单位提出，经市交通主管部门会同市发展改革、财政、审计、国资等主管部门审核，报市人民政府批准后执行。
报请批准或通过与结果记录
-/
def check_eb030e4753ed_38 : Rule :=
  ⟨"采用政府投资建设运营的城市轨道交通线路，需要实行运营补贴的，补贴方案由城市轨道交通运营单位提出，经市交通主管部门会同市发展改革、财政、审计、国资等主管部门审核，", "报", "市人民政府", "批准", .approval⟩
theorem rule_eb030e4753ed_38 (e : Evidence) :
    review check_eb030e4753ed_38 e = .confirmed ↔ e.scope check_eb030e4753ed_38.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_eb030e4753ed_38.send = .yes ∧ e.recipient check_eb030e4753ed_38.office = .yes ∧
      e.purpose check_eb030e4753ed_38.act = .yes ∧ outcome check_eb030e4753ed_38 e = .yes :=
  confirmed_iff check_eb030e4753ed_38 e
example : tests check_eb030e4753ed_38 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
