import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第二十六条（节选）　国家机关及其工作人员有下列行为之一的，由有权机关对负有责任的主管人员和其他直接责任人员依法处理；构成犯罪的，依法追究刑事责任：（一）违法在山体保护范围内审批建设项目；（二）未依法查处破坏山体的违法行为或者接到举报后在法定期限内未调查处理；（三）因渎职行为导致山体遭受破坏。
列举行为择一核对
-/
def check_a770aac2e55d_26 : Rule := ⟨"国家机关及其工作人员有", "下列行为之一的，由有权机关对负有责任的主管人员和其他直接责任人员依法处理；构成犯罪的，依法追究刑事责任",
    "违法在山体保护范围内审批建设项目", "未依法查处破坏山体的违法行为或者接到举报后在法定期限内未调查处理", ["因渎职行为导致山体遭受破坏"], none⟩
theorem rule_a770aac2e55d_26 (e : Evidence) :
    review check_a770aac2e55d_26 e = .triggered ↔ hit check_a770aac2e55d_26 e :=
  hit_iff check_a770aac2e55d_26 e
example : tests check_a770aac2e55d_26 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
