import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第三十四条（节选）　淮阳龙湖管理机构可以根据淮阳龙湖保护需要，统一规划、合理布局二级保护区和景观控制区的商业服务网点，严格控制数量和规模，并对二级保护区的经营性活动作出限制性规定。
许可条件与依据
-/
def check_9205a9b4e796_34 : Rule := ⟨.may, none, some "淮阳龙湖管理机构", .basis "根据淮阳龙湖保护需要", "统一规划、合理布局二级保护区和景观控制区的商业服务网点，严格控制数量和规模，并对二级保护区的经营性活动作出限制性规定"⟩
theorem rule_9205a9b4e796_34 (e : Evidence) :
    review check_9205a9b4e796_34 e = .allowed ↔ established check_9205a9b4e796_34 e :=
  established_iff check_9205a9b4e796_34 e
example : tests check_9205a9b4e796_34 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
