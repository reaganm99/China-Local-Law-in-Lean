import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第六十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_03071e0ac407_66 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会有关专门委员会以及县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_03071e0ac407_66 (e : Evidence) :
    review check_03071e0ac407_66 e = .allowed ↔ established check_03071e0ac407_66 e :=
  established_iff check_03071e0ac407_66 e
example : tests check_03071e0ac407_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十三条（节选）　县（区）人民政府根据历史文化名城的保护需要，可以建立本级保护名录及管理制度。
许可条件与完整事项
-/
def check_c36883064121_23 : Rule := ⟨.may, some "县（区）人民政府根据历史文化名城的保护需要", none, .none, "建立本级保护名录及管理制度"⟩
theorem rule_c36883064121_23 (e : Evidence) :
    review check_c36883064121_23 e = .allowed ↔ established check_c36883064121_23 e :=
  established_iff check_c36883064121_23 e
example : tests check_c36883064121_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第三十四条（节选）　市、县（区）人民政府可以通过向社会力量购买服务的方式，委托具有旅游开发、社区服务、物业管理资质的组织履行国有历史建筑保护责任人相关职责。
许可条件与方式
-/
def check_c36883064121_34 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过向社会力量购买服务的方式", "委托具有旅游开发、社区服务、物业管理资质的组织履行国有历史建筑保护责任人相关职责"⟩
theorem rule_c36883064121_34 (e : Evidence) :
    review check_c36883064121_34 e = .allowed ↔ established check_c36883064121_34 e :=
  established_iff check_c36883064121_34 e
example : tests check_c36883064121_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第二十二条（节选）　工艺美术大师在本市辖区内从事市级重点工艺美术品种产业化发展项目的，可以申报设立潮州市工艺美术大师示范工作室，享受本市人民政府工艺美术产业扶持等方面的优惠政策。
许可条件与完整事项
-/
def check_bf899bf67042_22 : Rule := ⟨.may, some "工艺美术大师在本市辖区内从事市级重点工艺美术品种产业化发展项目的", none, .none, "申报设立潮州市工艺美术大师示范工作室，享受本市人民政府工艺美术产业扶持等方面的优惠政策"⟩
theorem rule_bf899bf67042_22 (e : Evidence) :
    review check_bf899bf67042_22 e = .allowed ↔ established check_bf899bf67042_22 e :=
  established_iff check_bf899bf67042_22 e
example : tests check_bf899bf67042_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第八条（节选）　市、县（区）文化和旅游主管部门可以设立文化旅游专家智库，为文化旅游发展的顶层设计、规划编制、招商选资、考核评估和法治保障等提供决策咨询和技术指导。
许可条件与完整事项
-/
def check_2b4f352f131a_8 : Rule := ⟨.may, none, some "市、县（区）文化和旅游主管部门", .none, "设立文化旅游专家智库，为文化旅游发展的顶层设计、规划编制、招商选资、考核评估和法治保障等提供决策咨询和技术指导"⟩
theorem rule_2b4f352f131a_8 (e : Evidence) :
    review check_2b4f352f131a_8 e = .allowed ↔ established check_2b4f352f131a_8 e :=
  established_iff check_2b4f352f131a_8 e
example : tests check_2b4f352f131a_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十条（节选）　市、县（区）人民政府可以依法制定旅游景区景点的户外广告管理规定，并向社会公布。
许可条件与完整事项
-/
def check_2b4f352f131a_30 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "依法制定旅游景区景点的户外广告管理规定，并向社会公布"⟩
theorem rule_2b4f352f131a_30 (e : Evidence) :
    review check_2b4f352f131a_30 e = .allowed ↔ established check_2b4f352f131a_30 e :=
  established_iff check_2b4f352f131a_30 e
example : tests check_2b4f352f131a_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第九条（节选）　根据潮剧资源调查情况和实际工作需要，市人民政府可以建立潮剧资源保护清单，将能够体现潮剧优秀传统文化，具有较高历史、文学、艺术价值的项目列入清单加强保护。
许可条件与完整事项
-/
def check_6261a15caed8_9 : Rule := ⟨.may, some "根据潮剧资源调查情况和实际工作需要", some "市人民政府", .none, "建立潮剧资源保护清单，将能够体现潮剧优秀传统文化，具有较高历史、文学、艺术价值的项目列入清单加强保护"⟩
theorem rule_6261a15caed8_9 (e : Evidence) :
    review check_6261a15caed8_9 e = .allowed ↔ established check_6261a15caed8_9 e :=
  established_iff check_6261a15caed8_9 e
example : tests check_6261a15caed8_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第二十一条（节选）　市、县（区）人民政府可以根据不可移动红色文化资源保护的实际需要，对保护范围内与不可移动红色文化资源历史风貌不相协调的建筑物、构筑物等依法进行改造。
许可条件与依据
-/
def check_c27a8ab3f674_21 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据不可移动红色文化资源保护的实际需要", "对保护范围内与不可移动红色文化资源历史风貌不相协调的建筑物、构筑物等依法进行改造"⟩
theorem rule_c27a8ab3f674_21 (e : Evidence) :
    review check_c27a8ab3f674_21 e = .allowed ↔ established check_c27a8ab3f674_21 e :=
  established_iff check_c27a8ab3f674_21 e
example : tests check_c27a8ab3f674_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
