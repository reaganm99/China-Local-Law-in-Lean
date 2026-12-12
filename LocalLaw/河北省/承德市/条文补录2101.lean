import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十九条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_76f97ed2bf2d_19 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_76f97ed2bf2d_19 (e : Evidence) :
    review check_76f97ed2bf2d_19 e = .allowed ↔ established check_76f97ed2bf2d_19 e :=
  established_iff check_76f97ed2bf2d_19 e
example : tests check_76f97ed2bf2d_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第二十八条（节选）　有关专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_76f97ed2bf2d_28 : Rule := ⟨.may, some "有关专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_76f97ed2bf2d_28 (e : Evidence) :
    review check_76f97ed2bf2d_28 e = .allowed ↔ established check_76f97ed2bf2d_28 e :=
  established_iff check_76f97ed2bf2d_28 e
example : tests check_76f97ed2bf2d_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第十五条（节选）　居家养老服务机构可以按照规定享受水、电、燃气、供暖等收费优惠政策，依法享受税费优惠。
许可条件与依据
-/
def check_20d0fb88607a_15 : Rule := ⟨.may, none, some "居家养老服务机构", .basis "按照规定享受水、电、燃气、供暖等收费优惠政策", "依法享受税费优惠"⟩
theorem rule_20d0fb88607a_15 (e : Evidence) :
    review check_20d0fb88607a_15 e = .allowed ↔ established check_20d0fb88607a_15 e :=
  established_iff check_20d0fb88607a_15 e
example : tests check_20d0fb88607a_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第十六条（节选）　县级人民政府可以通过政府购买服务实施河湖第三方物业化日常管护，或聘请基层群众担任河湖管理员开展日常巡查保洁。
许可条件与完整事项
-/
def check_b1d9a93b99b6_16 : Rule := ⟨.may, none, some "县级人民政府", .none, "通过政府购买服务实施河湖第三方物业化日常管护，或聘请基层群众担任河湖管理员开展日常巡查保洁"⟩
theorem rule_b1d9a93b99b6_16 (e : Evidence) :
    review check_b1d9a93b99b6_16 e = .allowed ↔ established check_b1d9a93b99b6_16 e :=
  established_iff check_b1d9a93b99b6_16 e
example : tests check_b1d9a93b99b6_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
