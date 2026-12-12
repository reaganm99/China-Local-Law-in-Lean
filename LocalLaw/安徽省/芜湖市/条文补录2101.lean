import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十六条（节选）　市、县（区）人民政府民政部门可以委托第三方机构对居家养老服务用房的配置和利用状况、政府提供居家养老服务的绩效和社会满意度情况等进行评估，并公布评估结果。
许可条件与完整事项
-/
def check_1904fff16654_26 : Rule := ⟨.may, none, some "市、县（区）人民政府民政部门", .none, "委托第三方机构对居家养老服务用房的配置和利用状况、政府提供居家养老服务的绩效和社会满意度情况等进行评估，并公布评估结果"⟩
theorem rule_1904fff16654_26 (e : Evidence) :
    review check_1904fff16654_26 e = .allowed ↔ established check_1904fff16654_26 e :=
  established_iff check_1904fff16654_26 e
example : tests check_1904fff16654_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十六条（节选）　市、县（市）区精神文明建设指导委员会办事机构可以设立投诉、举报平台，受理文明行为促进方面的投诉、举报。
许可条件与完整事项
-/
def check_aa450d498e0e_26 : Rule := ⟨.may, none, some "市、县（市）区精神文明建设指导委员会办事机构", .none, "设立投诉、举报平台，受理文明行为促进方面的投诉、举报"⟩
theorem rule_aa450d498e0e_26 (e : Evidence) :
    review check_aa450d498e0e_26 e = .allowed ↔ established check_aa450d498e0e_26 e :=
  established_iff check_aa450d498e0e_26 e
example : tests check_aa450d498e0e_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
