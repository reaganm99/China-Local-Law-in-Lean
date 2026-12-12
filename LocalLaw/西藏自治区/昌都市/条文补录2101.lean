import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十五条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_b1817d99a17d_25 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_b1817d99a17d_25 (e : Evidence) :
    review check_b1817d99a17d_25 e = .allowed ↔ established check_b1817d99a17d_25 e :=
  established_iff check_b1817d99a17d_25 e
example : tests check_b1817d99a17d_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第三十条（节选）　市、县（区）人民政府及其有关部门可以依法通过政府购买服务等方式招募社会监督员、文明引导员，协助做好文明行为宣传、引导、监督等工作。
许可条件与完整事项
-/
def check_e4ea37d0610d_30 : Rule := ⟨.may, none, some "市、县（区）人民政府及其有关部门", .none, "依法通过政府购买服务等方式招募社会监督员、文明引导员，协助做好文明行为宣传、引导、监督等工作"⟩
theorem rule_e4ea37d0610d_30 (e : Evidence) :
    review check_e4ea37d0610d_30 e = .allowed ↔ established check_e4ea37d0610d_30 e :=
  established_iff check_e4ea37d0610d_30 e
example : tests check_e4ea37d0610d_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十一条（节选）　市、县（区）爱卫会经同级人民政府批准，可以聘任爱国卫生监督员，负责具体实施爱国卫生工作的监督、检查和指导。
许可条件与完整事项
-/
def check_3f81fb051c07_21 : Rule := ⟨.may, some "市、县（区）爱卫会经同级人民政府批准", none, .none, "聘任爱国卫生监督员，负责具体实施爱国卫生工作的监督、检查和指导"⟩
theorem rule_3f81fb051c07_21 (e : Evidence) :
    review check_3f81fb051c07_21 e = .allowed ↔ established check_3f81fb051c07_21 e :=
  established_iff check_3f81fb051c07_21 e
example : tests check_3f81fb051c07_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
