import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十八条（节选）　市、县人民政府可以制定乘坐城市公共汽车的票价优惠政策，明确优惠乘车的条件、范围、时段、标准和办理程序等事项。
许可条件与完整事项
-/
def check_a33f5a33cc2b_18 : Rule := ⟨.may, none, some "市、县人民政府", .none, "制定乘坐城市公共汽车的票价优惠政策，明确优惠乘车的条件、范围、时段、标准和办理程序等事项"⟩
theorem rule_a33f5a33cc2b_18 (e : Evidence) :
    review check_a33f5a33cc2b_18 e = .allowed ↔ established check_a33f5a33cc2b_18 e :=
  established_iff check_a33f5a33cc2b_18 e
example : tests check_a33f5a33cc2b_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第八条（节选）　市、县（区）人民政府可以建立生态环境保护专家库，组织专家对影响环境的规划、项目和重大决策进行论证，定期组织专家对重点排污企业巡查指导。
许可条件与完整事项
-/
def check_814908832c88_8 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "建立生态环境保护专家库，组织专家对影响环境的规划、项目和重大决策进行论证，定期组织专家对重点排污企业巡查指导"⟩
theorem rule_814908832c88_8 (e : Evidence) :
    review check_814908832c88_8 e = .allowed ↔ established check_814908832c88_8 e :=
  established_iff check_814908832c88_8 e
example : tests check_814908832c88_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
