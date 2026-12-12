import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十三条（节选）　市人民代表大会有关专门委员会或者常务委员会有关工作机构可以组织对地方性法规实施情况进行执法检查。
主体许可行为
-/
def check_77da23ff9927_73 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会或者常务委员会有关工作机构", "组织对地方性法规实施情况进行执法检查"⟩
theorem rule_77da23ff9927_73 (x : Request) :
    basis check_77da23ff9927_73 x = .allowed ↔ established check_77da23ff9927_73 x :=
  basis_iff check_77da23ff9927_73 x
example : tests check_77da23ff9927_73 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第十七条（节选）　镇人民政府可以根据实际需要就城中村改造过程中的规划研究、信息核查、意愿征询、资产评估、公开交易方案编报等事项依照法律、法规及有关规定实施第三方技术力量服务采购。
主体许可行为
-/
def check_6f9e7ad19338_17 : Rule := ⟨.may, none, some "镇人民政府", "根据实际需要就城中村改造过程中的规划研究、信息核查、意愿征询、资产评估、公开交易方案编报等事项依照法律、法规及有关规定实施第三方技术力量服务采购"⟩
theorem rule_6f9e7ad19338_17 (x : Request) :
    basis check_6f9e7ad19338_17 x = .allowed ↔ established check_6f9e7ad19338_17 x :=
  basis_iff check_6f9e7ad19338_17 x
example : tests check_6f9e7ad19338_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第二十二条（节选）　被征收人对征收决定或者补偿决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6f9e7ad19338_22 : Rule := ⟨.may, some "被征收人对征收决定或者补偿决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6f9e7ad19338_22 (x : Request) :
    basis check_6f9e7ad19338_22 x = .allowed ↔ established check_6f9e7ad19338_22 x :=
  basis_iff check_6f9e7ad19338_22 x
example : tests check_6f9e7ad19338_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第二十六条（节选）　当事人逾期未按要求接受处理的，可以书面建议通信企业按照与当事人订立的合同中止服务。
条件许可行为
-/
def check_ddb2befdfc25_26 : Rule := ⟨.may, some "当事人逾期未按要求接受处理的", none, "书面建议通信企业按照与当事人订立的合同中止服务"⟩
theorem rule_ddb2befdfc25_26 (x : Request) :
    basis check_ddb2befdfc25_26 x = .allowed ↔ established check_ddb2befdfc25_26 x :=
  basis_iff check_ddb2befdfc25_26 x
example : tests check_ddb2befdfc25_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第二十七条（节选）　自然人、法人和非法人组织对城市管理综合执法部门作出的行政处罚决定、行政强制措施决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_ddb2befdfc25_27 : Rule := ⟨.may, some "自然人、法人和非法人组织对城市管理综合执法部门作出的行政处罚决定、行政强制措施决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_ddb2befdfc25_27 (x : Request) :
    basis check_ddb2befdfc25_27 x = .allowed ↔ established check_ddb2befdfc25_27 x :=
  basis_iff check_ddb2befdfc25_27 x
example : tests check_ddb2befdfc25_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第三十六条（节选）　城市管理综合执法部门可以采用政府购买服务的方式委托社会专业机构定期对户外广告设施和招牌进行安全检测。
主体许可行为
-/
def check_4e484efeb2e1_36 : Rule := ⟨.may, none, some "城市管理综合执法部门", "采用政府购买服务的方式委托社会专业机构定期对户外广告设施和招牌进行安全检测"⟩
theorem rule_4e484efeb2e1_36 (x : Request) :
    basis check_4e484efeb2e1_36 x = .allowed ↔ established check_4e484efeb2e1_36 x :=
  basis_iff check_4e484efeb2e1_36 x
example : tests check_4e484efeb2e1_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十五条（节选）　市生态环境部门和其他负有挥发性有机物污染防治监督管理职责的部门、机构可以通过政府采购方式委托依法设立的生态环境技术服务机构辅助开展挥发性有机物生态环境监测、污染源排查等污染防治工作。
主体许可行为
-/
def check_f323c20a92b8_25 : Rule := ⟨.may, none, some "市生态环境部门和其他负有挥发性有机物污染防治监督管理职责的部门、机构", "通过政府采购方式委托依法设立的生态环境技术服务机构辅助开展挥发性有机物生态环境监测、污染源排查等污染防治工作"⟩
theorem rule_f323c20a92b8_25 (x : Request) :
    basis check_f323c20a92b8_25 x = .allowed ↔ established check_f323c20a92b8_25 x :=
  basis_iff check_f323c20a92b8_25 x
example : tests check_f323c20a92b8_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第十九条（节选）　公示期间业主对表决结果有异议的，可以向镇人民政府（街道办事处）申请复核。
条件许可行为
-/
def check_0c0536d35958_19 : Rule := ⟨.may, some "公示期间业主对表决结果有异议的", none, "向镇人民政府（街道办事处）申请复核"⟩
theorem rule_0c0536d35958_19 (x : Request) :
    basis check_0c0536d35958_19 x = .allowed ↔ established check_0c0536d35958_19 x :=
  basis_iff check_0c0536d35958_19 x
example : tests check_0c0536d35958_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第三十五条（节选）　物业管理委员会可以持成立证明向公安机关申请刻制物业管理委员会印章。
主体许可行为
-/
def check_0c0536d35958_35 : Rule := ⟨.may, none, some "物业管理委员会", "持成立证明向公安机关申请刻制物业管理委员会印章"⟩
theorem rule_0c0536d35958_35 (x : Request) :
    basis check_0c0536d35958_35 x = .allowed ↔ established check_0c0536d35958_35 x :=
  basis_iff check_0c0536d35958_35 x
example : tests check_0c0536d35958_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第四十七条（节选）　相关环境保护设施选址规划区范围内及其周边的单位和个人有权依法获得因环境损害造成损失的补偿。
主体权利行使
-/
def check_01c1ef5b7e52_47 : Rule := ⟨.right, none, some "相关环境保护设施选址规划区范围内及其周边的单位和个人", "依法获得因环境损害造成损失的补偿"⟩
theorem rule_01c1ef5b7e52_47 (x : Request) :
    basis check_01c1ef5b7e52_47 x = .entitled ↔ established check_01c1ef5b7e52_47 x :=
  basis_iff check_01c1ef5b7e52_47 x
example : tests check_01c1ef5b7e52_47 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第十二条（节选）　销售的电动自行车因未获得强制性产品认证证书无法登记上牌的，消费者可以要求退货或者换货。
条件许可行为
-/
def check_005da758baf8_12 : Rule := ⟨.may, some "销售的电动自行车因未获得强制性产品认证证书无法登记上牌的", some "消费者", "要求退货或者换货"⟩
theorem rule_005da758baf8_12 (x : Request) :
    basis check_005da758baf8_12 x = .allowed ↔ established check_005da758baf8_12 x :=
  basis_iff check_005da758baf8_12 x
example : tests check_005da758baf8_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
