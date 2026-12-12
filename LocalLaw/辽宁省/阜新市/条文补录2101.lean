import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十八条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_d7aad9c26b2b_48 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_d7aad9c26b2b_48 (e : Evidence) :
    review check_d7aad9c26b2b_48 e = .allowed ↔ established check_d7aad9c26b2b_48 e :=
  established_iff check_d7aad9c26b2b_48 e
example : tests check_d7aad9c26b2b_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五十五条（节选）　地方性法规案通过前，可以就地方性法规案有关问题与省人民代表大会法制委员会及有关的专门委员会进行沟通，征求意见。
许可条件与完整事项
-/
def check_d7aad9c26b2b_55 : Rule := ⟨.may, some "地方性法规案通过前", none, .none, "就地方性法规案有关问题与省人民代表大会法制委员会及有关的专门委员会进行沟通，征求意见"⟩
theorem rule_d7aad9c26b2b_55 (e : Evidence) :
    review check_d7aad9c26b2b_55 e = .allowed ↔ established check_d7aad9c26b2b_55 e :=
  established_iff check_d7aad9c26b2b_55 e
example : tests check_d7aad9c26b2b_55 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第六十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_d7aad9c26b2b_62 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_d7aad9c26b2b_62 (e : Evidence) :
    review check_d7aad9c26b2b_62 e = .allowed ↔ established check_d7aad9c26b2b_62 e :=
  established_iff check_d7aad9c26b2b_62 e
example : tests check_d7aad9c26b2b_62 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_d7aad9c26b2b_70 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_d7aad9c26b2b_70 (e : Evidence) :
    review check_d7aad9c26b2b_70 e = .allowed ↔ established check_d7aad9c26b2b_70 e :=
  established_iff check_d7aad9c26b2b_70 e
example : tests check_d7aad9c26b2b_70 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七十六条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_d7aad9c26b2b_76 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_d7aad9c26b2b_76 (e : Evidence) :
    review check_d7aad9c26b2b_76 e = .allowed ↔ established check_d7aad9c26b2b_76 e :=
  established_iff check_d7aad9c26b2b_76 e
example : tests check_d7aad9c26b2b_76 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第十九条（节选）　市、县人民政府可以依托查海文化遗址，建立遗址保护利用示范区，申请纳入国家大遗址保护规划，建设国家考古遗址公园。
许可条件与完整事项
-/
def check_f1358fea9ff0_19 : Rule := ⟨.may, none, some "市、县人民政府", .none, "依托查海文化遗址，建立遗址保护利用示范区，申请纳入国家大遗址保护规划，建设国家考古遗址公园"⟩
theorem rule_f1358fea9ff0_19 (e : Evidence) :
    review check_f1358fea9ff0_19 e = .allowed ↔ established check_f1358fea9ff0_19 e :=
  established_iff check_f1358fea9ff0_19 e
example : tests check_f1358fea9ff0_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十四条（节选）　市、细河流域县人民政府及其文化旅游主管部门、有关单位可以统筹利用文化遗产遗迹以及博物馆、纪念馆、展览馆、水景观、水工程等资源，开发细河文化旅游带，打造特色旅游目的地，推动文化产业与农业、旅游业、水利、服务业深度融合和高质量发展。
许可条件与完整事项
-/
def check_99b2301e1739_44 : Rule := ⟨.may, none, some "市、细河流域县人民政府及其文化旅游主管部门、有关单位", .none, "统筹利用文化遗产遗迹以及博物馆、纪念馆、展览馆、水景观、水工程等资源，开发细河文化旅游带，打造特色旅游目的地，推动文化产业与农业、旅游业、水利、服务业深度融合和高质量发展"⟩
theorem rule_99b2301e1739_44 (e : Evidence) :
    review check_99b2301e1739_44 e = .allowed ↔ established check_99b2301e1739_44 e :=
  established_iff check_99b2301e1739_44 e
example : tests check_99b2301e1739_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
