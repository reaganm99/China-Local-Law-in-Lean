import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第十三条（节选）　业主户数超过三百户的，可以成立业主代表大会，履行业主大会的职责。
许可条件与完整事项
-/
def check_2af68e9d832a_13 : Rule := ⟨.may, some "业主户数超过三百户的", none, .none, "成立业主代表大会，履行业主大会的职责"⟩
theorem rule_2af68e9d832a_13 (e : Evidence) :
    review check_2af68e9d832a_13 e = .allowed ↔ established check_2af68e9d832a_13 e :=
  established_iff check_2af68e9d832a_13 e
example : tests check_2af68e9d832a_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十四条（节选）　轨道交通经营单位可以依法在规划确定的轨道交通用地范围及其空间内进行土地综合开发、商业、广告等活动，其收益用于轨道交通建设和运营，并接受财政、审计、国有资产监督管理等部门监督。
许可条件与完整事项
-/
def check_512384e65fdf_14 : Rule := ⟨.may, none, some "轨道交通经营单位", .none, "依法在规划确定的轨道交通用地范围及其空间内进行土地综合开发、商业、广告等活动，其收益用于轨道交通建设和运营，并接受财政、审计、国有资产监督管理等部门监督"⟩
theorem rule_512384e65fdf_14 (e : Evidence) :
    review check_512384e65fdf_14 e = .allowed ↔ established check_512384e65fdf_14 e :=
  established_iff check_512384e65fdf_14 e
example : tests check_512384e65fdf_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
