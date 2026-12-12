import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十四条（节选）　镇人民政府、街道办事处可以对相近住宅区的养老服务设施进行资源整合、统筹利用，统一管理运营。
许可条件与完整事项
-/
def check_cb2e96c044b7_14 : Rule := ⟨.may, none, some "镇人民政府、街道办事处", .none, "对相近住宅区的养老服务设施进行资源整合、统筹利用，统一管理运营"⟩
theorem rule_cb2e96c044b7_14 (e : Evidence) :
    review check_cb2e96c044b7_14 e = .allowed ↔ established check_cb2e96c044b7_14 e :=
  established_iff check_cb2e96c044b7_14 e
example : tests check_cb2e96c044b7_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十七条（节选）　镇人民政府、街道办事处可以通过购买服务、组织开展志愿服务等方式，为居家的特殊困难老年人提供助餐、助浴、助洁、陪护等服务。
许可条件与方式
-/
def check_cb2e96c044b7_37 : Rule := ⟨.may, none, some "镇人民政府、街道办事处", .method "通过购买服务、组织开展志愿服务等方式", "为居家的特殊困难老年人提供助餐、助浴、助洁、陪护等服务"⟩
theorem rule_cb2e96c044b7_37 (e : Evidence) :
    review check_cb2e96c044b7_37 e = .allowed ↔ established check_cb2e96c044b7_37 e :=
  established_iff check_cb2e96c044b7_37 e
example : tests check_cb2e96c044b7_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十七条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_2dca31dee04a_17 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_2dca31dee04a_17 (e : Evidence) :
    review check_2dca31dee04a_17 e = .allowed ↔ established check_2dca31dee04a_17 e :=
  established_iff check_2dca31dee04a_17 e
example : tests check_2dca31dee04a_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第五十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_2dca31dee04a_53 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_2dca31dee04a_53 (e : Evidence) :
    review check_2dca31dee04a_53 e = .allowed ↔ established check_2dca31dee04a_53 e :=
  established_iff check_2dca31dee04a_53 e
example : tests check_2dca31dee04a_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十五条（节选）　区人民政府可以与非国有历史建筑保护责任人签订历史建筑保护协议，对保护责任人的保护义务和享受补助等事项作出约定。
许可条件与完整事项
-/
def check_998ca2410280_35 : Rule := ⟨.may, none, some "区人民政府", .none, "与非国有历史建筑保护责任人签订历史建筑保护协议，对保护责任人的保护义务和享受补助等事项作出约定"⟩
theorem rule_998ca2410280_35 (e : Evidence) :
    review check_998ca2410280_35 e = .allowed ↔ established check_998ca2410280_35 e :=
  established_iff check_998ca2410280_35 e
example : tests check_998ca2410280_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第五条（节选）　市、区人民政府及其有关部门可以结合实际情况，在法治框架内积极探索服务市场主体的改革举措和提升服务水平的具体措施。
许可条件与依据
-/
def check_72e00d8bb50e_5 : Rule := ⟨.may, none, some "市、区人民政府及其有关部门", .basis "结合实际情况", "在法治框架内积极探索服务市场主体的改革举措和提升服务水平的具体措施"⟩
theorem rule_72e00d8bb50e_5 (e : Evidence) :
    review check_72e00d8bb50e_5 e = .allowed ↔ established check_72e00d8bb50e_5 e :=
  established_iff check_72e00d8bb50e_5 e
example : tests check_72e00d8bb50e_5 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十六条（节选）　区人民政府可以逐步扩大补贴对象范围，提高补贴标准。
许可条件与完整事项
-/
def check_ad368ed28607_36 : Rule := ⟨.may, none, some "区人民政府", .none, "逐步扩大补贴对象范围，提高补贴标准"⟩
theorem rule_ad368ed28607_36 (e : Evidence) :
    review check_ad368ed28607_36 e = .allowed ↔ established check_ad368ed28607_36 e :=
  established_iff check_ad368ed28607_36 e
example : tests check_ad368ed28607_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第十八条（节选）　市、区人民政府可以通过资金补贴等方式，鼓励工业园区、工业企业等采用海绵城市理念进行规划、设计、建设、改造、运行维护和管理，推动打造具有本市特色的海绵城市工业项目。
许可条件与方式
-/
def check_8bd2d2edc5cc_18 : Rule := ⟨.may, none, some "市、区人民政府", .method "通过资金补贴等方式", "鼓励工业园区、工业企业等采用海绵城市理念进行规划、设计、建设、改造、运行维护和管理，推动打造具有本市特色的海绵城市工业项目"⟩
theorem rule_8bd2d2edc5cc_18 (e : Evidence) :
    review check_8bd2d2edc5cc_18 e = .allowed ↔ established check_8bd2d2edc5cc_18 e :=
  established_iff check_8bd2d2edc5cc_18 e
example : tests check_8bd2d2edc5cc_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第十二条（节选）　根据化解行政争议的需要，可以应邀参与人民法院相关调解活动。
许可条件与完整事项
-/
def check_2c8d2bc94a76_12 : Rule := ⟨.may, some "根据化解行政争议的需要", none, .none, "应邀参与人民法院相关调解活动"⟩
theorem rule_2c8d2bc94a76_12 (e : Evidence) :
    review check_2c8d2bc94a76_12 e = .allowed ↔ established check_2c8d2bc94a76_12 e :=
  established_iff check_2c8d2bc94a76_12 e
example : tests check_2c8d2bc94a76_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
