import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第四十一条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_2171a2ca3155_41 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_2171a2ca3155_41 (e : Evidence) :
    review check_2171a2ca3155_41 e = .allowed ↔ established check_2171a2ca3155_41 e :=
  established_iff check_2171a2ca3155_41 e
example : tests check_2171a2ca3155_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十条（节选）　市人民代表大会及其常务委员会可以授权市人民代表大会法制委员会根据省人民代表大会常务委员会的审查意见，对报请批准的地方性法规作相应修改。
许可条件与完整事项
-/
def check_2171a2ca3155_50 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .none, "授权市人民代表大会法制委员会根据省人民代表大会常务委员会的审查意见，对报请批准的地方性法规作相应修改"⟩
theorem rule_2171a2ca3155_50 (e : Evidence) :
    review check_2171a2ca3155_50 e = .allowed ↔ established check_2171a2ca3155_50 e :=
  established_iff check_2171a2ca3155_50 e
example : tests check_2171a2ca3155_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_2171a2ca3155_57 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_2171a2ca3155_57 (e : Evidence) :
    review check_2171a2ca3155_57 e = .allowed ↔ established check_2171a2ca3155_57 e :=
  established_iff check_2171a2ca3155_57 e
example : tests check_2171a2ca3155_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第六十四条（节选）　常务委员会法制工作机构可以对市人民代表大会及其常务委员会制定的地方性法规具体问题的书面请示、询问进行研究，提出答复意见，经主任会议同意后予以答复。
许可条件与完整事项
-/
def check_2171a2ca3155_64 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "对市人民代表大会及其常务委员会制定的地方性法规具体问题的书面请示、询问进行研究，提出答复意见，经主任会议同意后予以答复"⟩
theorem rule_2171a2ca3155_64 (e : Evidence) :
    review check_2171a2ca3155_64 e = .allowed ↔ established check_2171a2ca3155_64 e :=
  established_iff check_2171a2ca3155_64 e
example : tests check_2171a2ca3155_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二十二条（节选）　根据需要，可以设置特色餐饮街区、早市、夜市、临时摊贩经营疏导区、应季瓜果临时销售摊点等。
许可条件与完整事项
-/
def check_207f9aafe634_22 : Rule := ⟨.may, some "根据需要", none, .none, "设置特色餐饮街区、早市、夜市、临时摊贩经营疏导区、应季瓜果临时销售摊点等"⟩
theorem rule_207f9aafe634_22 (e : Evidence) :
    review check_207f9aafe634_22 e = .allowed ↔ established check_207f9aafe634_22 e :=
  established_iff check_207f9aafe634_22 e
example : tests check_207f9aafe634_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第二十四条（节选）　生活垃圾分类投放管理责任人可以根据可回收物、有害垃圾的种类和处理利用需要，细化设置收集容器。
许可条件与依据
-/
def check_a155eacb85eb_24 : Rule := ⟨.may, none, some "生活垃圾分类投放管理责任人", .basis "根据可回收物、有害垃圾的种类和处理利用需要", "细化设置收集容器"⟩
theorem rule_a155eacb85eb_24 (e : Evidence) :
    review check_a155eacb85eb_24 e = .allowed ↔ established check_a155eacb85eb_24 e :=
  established_iff check_a155eacb85eb_24 e
example : tests check_a155eacb85eb_24 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第四十二条（节选）　市、县（市、区）人民政府可以通过购买服务等方式，鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理以及回收利用等。
许可条件与方式
-/
def check_a155eacb85eb_42 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "通过购买服务等方式", "鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理以及回收利用等"⟩
theorem rule_a155eacb85eb_42 (e : Evidence) :
    review check_a155eacb85eb_42 e = .allowed ↔ established check_a155eacb85eb_42 e :=
  established_iff check_a155eacb85eb_42 e
example : tests check_a155eacb85eb_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
