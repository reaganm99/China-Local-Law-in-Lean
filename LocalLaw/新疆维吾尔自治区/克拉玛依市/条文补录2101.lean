import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第十条（节选）　各代表团可以分设若干代表小组，小组召集人由代表小组会议推选。
许可条件与完整事项
-/
def check_7867c84ff0fc_10 : Rule := ⟨.may, none, some "各代表团", .none, "分设若干代表小组，小组召集人由代表小组会议推选"⟩
theorem rule_7867c84ff0fc_10 (e : Evidence) :
    review check_7867c84ff0fc_10 e = .allowed ↔ established check_7867c84ff0fc_10 e :=
  established_iff check_7867c84ff0fc_10 e
example : tests check_7867c84ff0fc_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_cfaec50ad22c_11 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_cfaec50ad22c_11 (e : Evidence) :
    review check_cfaec50ad22c_11 e = .allowed ↔ established check_cfaec50ad22c_11 e :=
  established_iff check_cfaec50ad22c_11 e
example : tests check_cfaec50ad22c_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第三十五条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、本市各区人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_cfaec50ad22c_35 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、本市各区人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_cfaec50ad22c_35 (e : Evidence) :
    review check_cfaec50ad22c_35 e = .allowed ↔ established check_cfaec50ad22c_35 e :=
  established_iff check_cfaec50ad22c_35 e
example : tests check_cfaec50ad22c_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第十五条（节选）　公园广场主管部门可以在公园广场的草坪、林下空间等区域划定开放共享区域，满足公众搭建帐篷、运动健身、休闲游憩等户外活动需求，并向社会公布开放共享区域、开放时间、活动类型、注意事项等。
许可条件与完整事项
-/
def check_1ef173631a3d_15 : Rule := ⟨.may, none, some "公园广场主管部门", .none, "在公园广场的草坪、林下空间等区域划定开放共享区域，满足公众搭建帐篷、运动健身、休闲游憩等户外活动需求，并向社会公布开放共享区域、开放时间、活动类型、注意事项等"⟩
theorem rule_1ef173631a3d_15 (e : Evidence) :
    review check_1ef173631a3d_15 e = .allowed ↔ established check_1ef173631a3d_15 e :=
  established_iff check_1ef173631a3d_15 e
example : tests check_1ef173631a3d_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十七条（节选）　工业和信息化主管部门可以采取征集、收购、开发利用等措施对可移动的石油工业遗产进行保护，指导保护责任人做好分类、登记、修复、保管和鉴定等工作。
许可条件与完整事项
-/
def check_14f25fe57614_27 : Rule := ⟨.may, none, some "工业和信息化主管部门", .none, "采取征集、收购、开发利用等措施对可移动的石油工业遗产进行保护，指导保护责任人做好分类、登记、修复、保管和鉴定等工作"⟩
theorem rule_14f25fe57614_27 (e : Evidence) :
    review check_14f25fe57614_27 e = .allowed ↔ established check_14f25fe57614_27 e :=
  established_iff check_14f25fe57614_27 e
example : tests check_14f25fe57614_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十九条（节选）　市、区人民政府可以将石油工业遗产与文化创意、科学教育、旅游等相结合，建设博物馆、展览馆、遗址公园、主题文化广场、科普与爱国主义教育基地、影视基地等，促进石油工业遗产集中展示和合理利用。
许可条件与完整事项
-/
def check_14f25fe57614_29 : Rule := ⟨.may, none, some "市、区人民政府", .none, "将石油工业遗产与文化创意、科学教育、旅游等相结合，建设博物馆、展览馆、遗址公园、主题文化广场、科普与爱国主义教育基地、影视基地等，促进石油工业遗产集中展示和合理利用"⟩
theorem rule_14f25fe57614_29 (e : Evidence) :
    review check_14f25fe57614_29 e = .allowed ↔ established check_14f25fe57614_29 e :=
  established_iff check_14f25fe57614_29 e
example : tests check_14f25fe57614_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
