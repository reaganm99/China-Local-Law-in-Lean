import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十四条（节选）　自然保护区管理机构可以根据自然资源情况，经上级林业主管部门批准，将自然保护区划分为核心区、实验区。
许可条件与依据
-/
def check_ad12079c27ff_14 : Rule := ⟨.may, none, some "自然保护区管理机构", .basis "根据自然资源情况", "经上级林业主管部门批准，将自然保护区划分为核心区、实验区"⟩
theorem rule_ad12079c27ff_14 (e : Evidence) :
    review check_ad12079c27ff_14 e = .allowed ↔ established check_ad12079c27ff_14 e :=
  established_iff check_ad12079c27ff_14 e
example : tests check_ad12079c27ff_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
