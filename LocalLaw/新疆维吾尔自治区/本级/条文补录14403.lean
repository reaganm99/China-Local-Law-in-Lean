import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十八条（节选）　卡山自然保护区管理机构根据保护工作的有关规定和需要，可以在进出卡山自然保护区的主要路口和保护区重点区域设置检查站点，对进出的车辆、人员进行登记检查。
许可条件与完整事项
-/
def check_0741402ce39f_28 : Rule := ⟨.may, some "卡山自然保护区管理机构根据保护工作的有关规定和需要", none, .none, "在进出卡山自然保护区的主要路口和保护区重点区域设置检查站点，对进出的车辆、人员进行登记检查"⟩
theorem rule_0741402ce39f_28 (e : Evidence) :
    review check_0741402ce39f_28 e = .allowed ↔ established check_0741402ce39f_28 e :=
  established_iff check_0741402ce39f_28 e
example : tests check_0741402ce39f_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
