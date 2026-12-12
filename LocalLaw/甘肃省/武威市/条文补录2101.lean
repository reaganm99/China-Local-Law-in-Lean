import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_2655412843ea_21 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_2655412843ea_21 (e : Evidence) :
    review check_2655412843ea_21 e = .allowed ↔ established check_2655412843ea_21 e :=
  established_iff check_2655412843ea_21 e
example : tests check_2655412843ea_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第六十一条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会、县区的人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_2655412843ea_61 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会专门委员会、县区的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_2655412843ea_61 (e : Evidence) :
    review check_2655412843ea_61 e = .allowed ↔ established check_2655412843ea_61 e :=
  established_iff check_2655412843ea_61 e
example : tests check_2655412843ea_61 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十四条（节选）　市、县（区）精神文明建设指导委员会办事机构可以会同有关部门组建文明引导员队伍，协助做好文明行为宣传教育、引导服务和不文明行为劝导等工作。
许可条件与完整事项
-/
def check_1b3c8297760d_24 : Rule := ⟨.may, none, some "市、县（区）精神文明建设指导委员会办事机构", .none, "会同有关部门组建文明引导员队伍，协助做好文明行为宣传教育、引导服务和不文明行为劝导等工作"⟩
theorem rule_1b3c8297760d_24 (e : Evidence) :
    review check_1b3c8297760d_24 e = .allowed ↔ established check_1b3c8297760d_24 e :=
  established_iff check_1b3c8297760d_24 e
example : tests check_1b3c8297760d_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
