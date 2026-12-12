import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第十二条（节选）　主任会议可以委托市人民代表大会法制委员会研究后，再提出处理意见。
许可条件与完整事项
-/
def check_9c1d506c6f19_12 : Rule := ⟨.may, none, some "主任会议", .none, "委托市人民代表大会法制委员会研究后，再提出处理意见"⟩
theorem rule_9c1d506c6f19_12 (e : Evidence) :
    review check_9c1d506c6f19_12 e = .allowed ↔ established check_9c1d506c6f19_12 e :=
  established_iff check_9c1d506c6f19_12 e
example : tests check_9c1d506c6f19_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第十八条（节选）　经主任会议决定，可以先交市人民代表大会有关专门委员会审议、提出报告，再由主任会议提请常务委员会会议审议。
许可条件与完整事项
-/
def check_07f4f70e32f7_18 : Rule := ⟨.may, some "经主任会议决定", none, .none, "先交市人民代表大会有关专门委员会审议、提出报告，再由主任会议提请常务委员会会议审议"⟩
theorem rule_07f4f70e32f7_18 (e : Evidence) :
    review check_07f4f70e32f7_18 e = .allowed ↔ established check_07f4f70e32f7_18 e :=
  established_iff check_07f4f70e32f7_18 e
example : tests check_07f4f70e32f7_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第三十四条（节选）　在市人民代表大会专门委员会会议上答复的，提质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_07f4f70e32f7_34 : Rule := ⟨.right, some "在市人民代表大会专门委员会会议上答复的", some "提质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_07f4f70e32f7_34 (e : Evidence) :
    review check_07f4f70e32f7_34 e = .entitled ↔ established check_07f4f70e32f7_34 e :=
  established_iff check_07f4f70e32f7_34 e
example : tests check_07f4f70e32f7_34 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第二十六条（节选）　工会可以接受劳动保障行政部门的邀请，选派工会劳动法律监督员协助做好劳动监察工作。
许可条件与完整事项
-/
def check_e02a24ca1f51_26 : Rule := ⟨.may, none, some "工会", .none, "接受劳动保障行政部门的邀请，选派工会劳动法律监督员协助做好劳动监察工作"⟩
theorem rule_e02a24ca1f51_26 (e : Evidence) :
    review check_e02a24ca1f51_26 e = .allowed ↔ established check_e02a24ca1f51_26 e :=
  established_iff check_e02a24ca1f51_26 e
example : tests check_e02a24ca1f51_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第二十五条（节选）　房屋存在危及毗邻房屋使用安全的，利害关系人可以要求房屋使用安全责任人委托房屋安全鉴定机构进行安全鉴定。
许可条件与完整事项
-/
def check_b95c3b1f5bf4_25 : Rule := ⟨.may, some "房屋存在危及毗邻房屋使用安全的", some "利害关系人", .none, "要求房屋使用安全责任人委托房屋安全鉴定机构进行安全鉴定"⟩
theorem rule_b95c3b1f5bf4_25 (e : Evidence) :
    review check_b95c3b1f5bf4_25 e = .allowed ↔ established check_b95c3b1f5bf4_25 e :=
  established_iff check_b95c3b1f5bf4_25 e
example : tests check_b95c3b1f5bf4_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十七条（节选）　市、县（区）人民政府财政等部门根据需要，可以探索实施政府采购首台（套）装备、首批次产品、首版次软件等政策，支持创新产品和服务的示范应用。
许可条件与完整事项
-/
def check_807617607413_57 : Rule := ⟨.may, some "市、县（区）人民政府财政等部门根据需要", none, .none, "探索实施政府采购首台（套）装备、首批次产品、首版次软件等政策，支持创新产品和服务的示范应用"⟩
theorem rule_807617607413_57 (e : Evidence) :
    review check_807617607413_57 e = .allowed ↔ established check_807617607413_57 e :=
  established_iff check_807617607413_57 e
example : tests check_807617607413_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十六条（节选）　承担文明行为促进工作职责的有关部门可以聘请文明行为义务劝导员、监督员，协助做好文明行为宣传、教育和不文明行为制止、劝阻等工作。
许可条件与完整事项
-/
def check_ba6bf778f9ca_36 : Rule := ⟨.may, none, some "承担文明行为促进工作职责的有关部门", .none, "聘请文明行为义务劝导员、监督员，协助做好文明行为宣传、教育和不文明行为制止、劝阻等工作"⟩
theorem rule_ba6bf778f9ca_36 (e : Evidence) :
    review check_ba6bf778f9ca_36 e = .allowed ↔ established check_ba6bf778f9ca_36 e :=
  established_iff check_ba6bf778f9ca_36 e
example : tests check_ba6bf778f9ca_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第三条（节选）　市、县（区）人民政府可以采取财政支持、通行便利等措施，推广应用新能源机动车和非道路移动机械，逐步淘汰高排放机动车和非道路移动机械。
许可条件与方式
-/
def check_f786fecdf63c_3 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "采取财政支持、通行便利等措施", "推广应用新能源机动车和非道路移动机械，逐步淘汰高排放机动车和非道路移动机械"⟩
theorem rule_f786fecdf63c_3 (e : Evidence) :
    review check_f786fecdf63c_3 e = .allowed ↔ established check_f786fecdf63c_3 e :=
  established_iff check_f786fecdf63c_3 e
example : tests check_f786fecdf63c_3 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十四条（节选）　市爱卫会根据工作需要，可以聘请专（兼）职爱国卫生社会监督员，对爱国卫生工作进行监督指导。
许可条件与完整事项
-/
def check_467c592e8ec3_34 : Rule := ⟨.may, some "市爱卫会根据工作需要", none, .none, "聘请专（兼）职爱国卫生社会监督员，对爱国卫生工作进行监督指导"⟩
theorem rule_467c592e8ec3_34 (e : Evidence) :
    review check_467c592e8ec3_34 e = .allowed ↔ established check_467c592e8ec3_34 e :=
  established_iff check_467c592e8ec3_34 e
example : tests check_467c592e8ec3_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十六条（节选）　经有关部门批准，科学研究机构可以采取股份制、发行债券等形式，向社会筹集科学技术资金。
许可条件与方式
-/
def check_6314b74d9d4b_16 : Rule := ⟨.may, some "经有关部门批准", some "科学研究机构", .method "采取股份制、发行债券等形式", "向社会筹集科学技术资金"⟩
theorem rule_6314b74d9d4b_16 (e : Evidence) :
    review check_6314b74d9d4b_16 e = .allowed ↔ established check_6314b74d9d4b_16 e :=
  established_iff check_6314b74d9d4b_16 e
example : tests check_6314b74d9d4b_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十七条（节选）　具备条件的职业学校和职业培训机构可以依法建立职业技能鉴定机构，开展职业技能鉴定工作。
许可条件与完整事项
-/
def check_d4e08f31507b_17 : Rule := ⟨.may, none, some "具备条件的职业学校和职业培训机构", .none, "依法建立职业技能鉴定机构，开展职业技能鉴定工作"⟩
theorem rule_d4e08f31507b_17 (e : Evidence) :
    review check_d4e08f31507b_17 e = .allowed ↔ established check_d4e08f31507b_17 e :=
  established_iff check_d4e08f31507b_17 e
example : tests check_d4e08f31507b_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第二十条（节选）　职业学校和职业培训机构可以根据职业技能培训的需要，聘请专业技术人员、高级技术工人、有特殊技能的人员任教。
许可条件与依据
-/
def check_d4e08f31507b_20 : Rule := ⟨.may, none, some "职业学校和职业培训机构", .basis "根据职业技能培训的需要", "聘请专业技术人员、高级技术工人、有特殊技能的人员任教"⟩
theorem rule_d4e08f31507b_20 (e : Evidence) :
    review check_d4e08f31507b_20 e = .allowed ↔ established check_d4e08f31507b_20 e :=
  established_iff check_d4e08f31507b_20 e
example : tests check_d4e08f31507b_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第三十三条（节选）　风险投资机构可以通过企业购并、股权回购、证券市场上市以及其他方式，回收其风险投资。
许可条件与方式
-/
def check_047e107cf487_33 : Rule := ⟨.may, none, some "风险投资机构", .method "通过企业购并、股权回购、证券市场上市以及其他方式", "回收其风险投资"⟩
theorem rule_047e107cf487_33 (e : Evidence) :
    review check_047e107cf487_33 e = .allowed ↔ established check_047e107cf487_33 e :=
  established_iff check_047e107cf487_33 e
example : tests check_047e107cf487_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
