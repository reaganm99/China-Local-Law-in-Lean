import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第六十五条（节选）　对地方性法规适用中的具体问题进行询问的，可以由常务委员会法制工作机构研究答复。
许可条件与完整事项
-/
def check_ff8c0b74d175_65 : Rule := ⟨.may, some "对地方性法规适用中的具体问题进行询问的", none, .none, "由常务委员会法制工作机构研究答复"⟩
theorem rule_ff8c0b74d175_65 (e : Evidence) :
    review check_ff8c0b74d175_65 e = .allowed ↔ established check_ff8c0b74d175_65 e :=
  established_iff check_ff8c0b74d175_65 e
example : tests check_ff8c0b74d175_65 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第八十条（节选）　市人民代表大会常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_ff8c0b74d175_80 : Rule := ⟨.may, some "市人民代表大会常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_ff8c0b74d175_80 (e : Evidence) :
    review check_ff8c0b74d175_80 e = .allowed ↔ established check_ff8c0b74d175_80 e :=
  established_iff check_ff8c0b74d175_80 e
example : tests check_ff8c0b74d175_80 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
