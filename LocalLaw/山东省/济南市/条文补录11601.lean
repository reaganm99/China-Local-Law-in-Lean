import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《济南市城市中小学校校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b5ed60a37
原文节选
第七条（节选）　停办、合并、置换、搬迁、扩建中小学校，需要对原校舍、场地进行调整的，由市教育行政主管部门根据优化教育资源配置的原则提出意见，经规划、国土资源行政管理部门同意，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_321077a1d650_7 : Rule :=
  ⟨"停办、合并、置换、搬迁、扩建中小学校，需要对原校舍、场地进行调整的，由市教育行政主管部门根据优化教育资源配置的原则提出意见，经规划、国土资源行政管理部门同意，", "报", "市人民政府", "批准", .approval⟩
theorem rule_321077a1d650_7 (e : Evidence) :
    review check_321077a1d650_7 e = .confirmed ↔ e.scope check_321077a1d650_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_321077a1d650_7.send = .yes ∧ e.recipient check_321077a1d650_7.office = .yes ∧
      e.purpose check_321077a1d650_7.act = .yes ∧ outcome check_321077a1d650_7 e = .yes :=
  confirmed_iff check_321077a1d650_7 e
example : tests check_321077a1d650_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
