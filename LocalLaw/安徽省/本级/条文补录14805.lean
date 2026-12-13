import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第十七条（节选）　对未经批准、超限运输不可解体物品的，公路管理机构可以扣留车辆，并责令办理公路超限运输许可。
许可条件与完整事项
-/
def check_63873c4e4175_17 : Rule := ⟨.may, some "对未经批准、超限运输不可解体物品的", some "公路管理机构", .none, "扣留车辆，并责令办理公路超限运输许可"⟩
theorem rule_63873c4e4175_17 (e : Evidence) :
    review check_63873c4e4175_17 e = .allowed ↔ established check_63873c4e4175_17 e :=
  established_iff check_63873c4e4175_17 e
example : tests check_63873c4e4175_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
