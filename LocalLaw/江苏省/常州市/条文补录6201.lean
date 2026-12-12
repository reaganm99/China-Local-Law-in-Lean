import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第四十三条（节选）　尚未成立业主大会，建设单位已经注销或者无法承担相应管理责任的，物业服务企业退出物业管理区域九十日前，应当书面告知业主及街道办事处（镇人民政府）。
履行方式限定核对
-/
def check_b8e68550ffb2_43 : Rule :=
  ⟨"尚未成立业主大会，建设单位已经注销或者无法承担相应管理责任的，物业服务企业退出物业管理区域九十日前，应当", "告知业主及街道办事处（镇人民政府）", .written, none⟩
theorem rule_b8e68550ffb2_43 (e : Evidence) :
    review check_b8e68550ffb2_43 e = .met ↔ fulfilled check_b8e68550ffb2_43 e :=
  met_iff check_b8e68550ffb2_43 e
example : tests check_b8e68550ffb2_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第四十一条（节选）　特种设备安全监督管理部门接到电梯存在严重事故隐患的报告，应当及时到达现场，
履行时间限定核对
-/
def check_31a59af7b458_41 : Rule :=
  ⟨"特种设备安全监督管理部门接到电梯存在严重事故隐患的报告，应当", "到达现场", .timely, none⟩
theorem rule_31a59af7b458_41 (e : Evidence) :
    review check_31a59af7b458_41 e = .met ↔ fulfilled check_31a59af7b458_41 e :=
  met_iff check_31a59af7b458_41 e
example : tests check_31a59af7b458_41 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
