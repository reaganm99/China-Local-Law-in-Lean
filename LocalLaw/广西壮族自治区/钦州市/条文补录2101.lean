import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第二十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_43791976b6d3_22 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_43791976b6d3_22 (e : Evidence) :
    review check_43791976b6d3_22 e = .allowed ↔ established check_43791976b6d3_22 e :=
  established_iff check_43791976b6d3_22 e
example : tests check_43791976b6d3_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六十条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究，予以答复。
许可条件与完整事项
-/
def check_43791976b6d3_60 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "对地方性法规有关具体问题的询问进行研究，予以答复"⟩
theorem rule_43791976b6d3_60 (e : Evidence) :
    review check_43791976b6d3_60 e = .allowed ↔ established check_43791976b6d3_60 e :=
  established_iff check_43791976b6d3_60 e
example : tests check_43791976b6d3_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
