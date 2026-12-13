import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第六条（节选）　市人民政府应当自本条例实施之日起一年内，组织有关部门按照《全国文明城市测评体系》《国家卫生城市标准》《国家园林城市标准》等国家标准编制本市市容和环境卫生标准和规范，依法报省人民政府标准化行政主管部门批准后，向社会公布。
报请批准或通过与结果记录
-/
def check_1efbe0267573_6 : Rule :=
  ⟨"市人民政府应当自本条例实施之日起一年内，组织有关部门按照《全国文明城市测评体系》《国家卫生城市标准》《国家园林城市标准》等国家标准编制本市市容和环境卫生标准和规范，依法", "报", "省人民政府标准化行政主管部门", "批准", .approval⟩
theorem rule_1efbe0267573_6 (e : Evidence) :
    review check_1efbe0267573_6 e = .confirmed ↔ e.scope check_1efbe0267573_6.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_1efbe0267573_6.send = .yes ∧ e.recipient check_1efbe0267573_6.office = .yes ∧
      e.purpose check_1efbe0267573_6.act = .yes ∧ outcome check_1efbe0267573_6 e = .yes :=
  confirmed_iff check_1efbe0267573_6 e
example : tests check_1efbe0267573_6 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第三十四条（节选）　城市建设确需填堵或者覆盖的，建设单位应当提出等效替代措施或补救措施方案，经市水行政主管部门同意后报市人民政府批准。
报请批准或通过与结果记录
-/
def check_a0789d8a85d8_34 : Rule :=
  ⟨"城市建设确需填堵或者覆盖的，建设单位应当提出等效替代措施或补救措施方案，经市水行政主管部门同意后", "报", "市人民政府", "批准", .approval⟩
theorem rule_a0789d8a85d8_34 (e : Evidence) :
    review check_a0789d8a85d8_34 e = .confirmed ↔ e.scope check_a0789d8a85d8_34.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a0789d8a85d8_34.send = .yes ∧ e.recipient check_a0789d8a85d8_34.office = .yes ∧
      e.purpose check_a0789d8a85d8_34.act = .yes ∧ outcome check_a0789d8a85d8_34 e = .yes :=
  confirmed_iff check_a0789d8a85d8_34 e
example : tests check_a0789d8a85d8_34 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
