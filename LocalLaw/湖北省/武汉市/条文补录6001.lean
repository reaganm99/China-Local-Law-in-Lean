import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第二十七条（节选）　用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作内容、工作地点、基本劳动报酬等招聘信息，应当真实、合法，不得含有民族、种族、性别、宗教信仰等方面的歧视性内容。
同案履行及禁止核对
-/
def check_c217686a9158_27 : Rule :=
  ⟨"用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作内容、工作地点、基本劳动报酬等招聘信息，应当", "真实、合法", "不得", "含有民族、种族、性别、宗教信仰等方面的歧视性内容", .mustNot⟩
theorem rule_c217686a9158_27 (e : Evidence) :
    review check_c217686a9158_27 e = .met ↔ complete check_c217686a9158_27 e :=
  met_iff check_c217686a9158_27 e
example : tests check_c217686a9158_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三条（节选）　住房租赁应当遵守法律、法规的规定和社会主义核心价值观，遵循平等、自愿、公平、诚信的原则。
并列行动分别核对
-/
def check_6d3113ccfabc_3 : Rule :=
  ⟨"住房租赁应当", "遵守法律、法规的规定和社会主义核心价值观", "", "遵循平等、自愿、公平、诚信的原则", .must⟩
theorem rule_6d3113ccfabc_3 (e : Evidence) :
    review check_6d3113ccfabc_3 e = .met ↔ complete check_6d3113ccfabc_3 e :=
  met_iff check_6d3113ccfabc_3 e
example : tests check_6d3113ccfabc_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十条（节选）　在古树、名木和古树后续资源保护范围内，应当采取措施保持土壤的透水、透气性，不得从事挖坑取土、焚烧、倾倒有害废渣废液、新建改建扩建建筑物和构筑物、埋设管线等危害树木正常生长的活动。
同案履行及禁止核对
-/
def check_c600f3dcce7b_20 : Rule :=
  ⟨"在古树、名木和古树后续资源保护范围内，应当", "采取措施保持土壤的透水、透气性", "不得", "从事挖坑取土、焚烧、倾倒有害废渣废液、新建改建扩建建筑物和构筑物、埋设管线等危害树木正常生长的活动", .mustNot⟩
theorem rule_c600f3dcce7b_20 (e : Evidence) :
    review check_c600f3dcce7b_20 e = .met ↔ complete check_c600f3dcce7b_20 e :=
  met_iff check_c600f3dcce7b_20 e
example : tests check_c600f3dcce7b_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第二十八条（节选）　对投入使用的公共交通服务设施，管理单位应当保持其整洁、完好，不得擅自停止使用或者改作他用。
同案履行及禁止核对
-/
def check_1af9c50b099a_28 : Rule :=
  ⟨"对投入使用的公共交通服务设施，管理单位应当", "保持其整洁、完好", "不得", "擅自停止使用或者改作他用", .mustNot⟩
theorem rule_1af9c50b099a_28 (e : Evidence) :
    review check_1af9c50b099a_28 e = .met ↔ complete check_1af9c50b099a_28 e :=
  met_iff check_1af9c50b099a_28 e
example : tests check_1af9c50b099a_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十九条（节选）　公园引进、出口或者交换动（植）物，应当报经该公园权属单位的上级主管部门审核，并按照有关法律、法规规定的程序报批。
同案两步履行核对
-/
def check_2312fd1bb6b7_19 : Rule :=
  ⟨"公园引进、出口或者交换动（植）物，应当", "报经该公园权属单位的上级主管部门审核", "并", "按照有关法律、法规规定的程序报批", .must⟩
theorem rule_2312fd1bb6b7_19 (e : Evidence) :
    review check_2312fd1bb6b7_19 e = .met ↔ complete check_2312fd1bb6b7_19 e :=
  met_iff check_2312fd1bb6b7_19 e
example : tests check_2312fd1bb6b7_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第七条（节选）　对政府投资建设的城市桥梁、隧道，同级人民政府应当按年度统一安排检测评估和养护维修经费，并足额及时拨付；
同案两步履行核对
-/
def check_3bfa5491c2b0_7 : Rule :=
  ⟨"对政府投资建设的城市桥梁、隧道，同级人民政府应当", "按年度统一安排检测评估和养护维修经费", "并", "足额及时拨付", .must⟩
theorem rule_3bfa5491c2b0_7 (e : Evidence) :
    review check_3bfa5491c2b0_7 e = .met ↔ complete check_3bfa5491c2b0_7 e :=
  met_iff check_3bfa5491c2b0_7 e
example : tests check_3bfa5491c2b0_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十条（节选）　有关国家机关、人民团体、基层群众性自治组织和其他社会组织接受纠纷化解申请，有关法律服务工作者接受法律咨询、委托代理，应当告知当事人纠纷多元化解途径，并引导当事人优先选择成本较低、有利于修复关系的途径化解纠纷。
同案两步履行核对
-/
def check_a15f76180be2_20 : Rule :=
  ⟨"有关国家机关、人民团体、基层群众性自治组织和其他社会组织接受纠纷化解申请，有关法律服务工作者接受法律咨询、委托代理，应当", "告知当事人纠纷多元化解途径", "并", "引导当事人优先选择成本较低、有利于修复关系的途径化解纠纷", .must⟩
theorem rule_a15f76180be2_20 (e : Evidence) :
    review check_a15f76180be2_20 e = .met ↔ complete check_a15f76180be2_20 e :=
  met_iff check_a15f76180be2_20 e
example : tests check_a15f76180be2_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十九条（节选）　任何组织和个人进入宗教活动场所，应当遵守宗教活动场所的制度，尊重宗教教职人员的宗教信仰和习惯。
并列行动分别核对
-/
def check_95f689ff31a6_19 : Rule :=
  ⟨"任何组织和个人进入宗教活动场所，应当", "遵守宗教活动场所的制度", "", "尊重宗教教职人员的宗教信仰和习惯", .must⟩
theorem rule_95f689ff31a6_19 (e : Evidence) :
    review check_95f689ff31a6_19 e = .met ↔ complete check_95f689ff31a6_19 e :=
  met_iff check_95f689ff31a6_19 e
example : tests check_95f689ff31a6_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第十九条（节选）　既有车辆经营权因重组、兼并等原因确需转让的，受让方应当具备本条例第十二条规定的条件，并经原授予车辆经营权的交通运输主管部门同意。
同案两步履行核对
-/
def check_4def67cc9945_19 : Rule :=
  ⟨"既有车辆经营权因重组、兼并等原因确需转让的，受让方应当", "具备本条例第十二条规定的条件", "并", "经原授予车辆经营权的交通运输主管部门同意", .must⟩
theorem rule_4def67cc9945_19 (e : Evidence) :
    review check_4def67cc9945_19 e = .met ↔ complete check_4def67cc9945_19 e :=
  met_iff check_4def67cc9945_19 e
example : tests check_4def67cc9945_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十四条（节选）　对工会会员提出的属于工会审计职责范围内的重大事项，经工会经审会全体会议研究同意后，工会经审会应当进行审计调查，并向工会会员大会或者会员代表大会报告审计调查结果。
同案两步履行核对
-/
def check_c6bac84f89d1_24 : Rule :=
  ⟨"对工会会员提出的属于工会审计职责范围内的重大事项，经工会经审会全体会议研究同意后，工会经审会应当", "进行审计调查", "并", "向工会会员大会或者会员代表大会报告审计调查结果", .must⟩
theorem rule_c6bac84f89d1_24 (e : Evidence) :
    review check_c6bac84f89d1_24 e = .met ↔ complete check_c6bac84f89d1_24 e :=
  met_iff check_c6bac84f89d1_24 e
example : tests check_c6bac84f89d1_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十一条（节选）　工会经审会对于在计拨审计过程中发现的与工会经费的计提、申报、拨缴、上解相关的违法违规行为，应当提请有关部门制止或者责令整改，并在职权范围内作出审计决定。
同案两步履行核对
-/
def check_c6bac84f89d1_31 : Rule :=
  ⟨"工会经审会对于在计拨审计过程中发现的与工会经费的计提、申报、拨缴、上解相关的违法违规行为，应当", "提请有关部门制止或者责令整改", "并", "在职权范围内作出审计决定", .must⟩
theorem rule_c6bac84f89d1_31 (e : Evidence) :
    review check_c6bac84f89d1_31 e = .met ↔ complete check_c6bac84f89d1_31 e :=
  met_iff check_c6bac84f89d1_31 e
example : tests check_c6bac84f89d1_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第十条（节选）　经营、发布技术广告，经营者和发布者应当查验广告内容是否与有关的技术材料等证明文件一致，不得制作、代理和发布内容不实、证明文件不全的技术广告。
同案履行及禁止核对
-/
def check_95c40482375e_10 : Rule :=
  ⟨"经营、发布技术广告，经营者和发布者应当", "查验广告内容是否与有关的技术材料等证明文件一致", "不得", "制作、代理和发布内容不实、证明文件不全的技术广告", .mustNot⟩
theorem rule_95c40482375e_10 (e : Evidence) :
    review check_95c40482375e_10 e = .met ↔ complete check_95c40482375e_10 e :=
  met_iff check_95c40482375e_10 e
example : tests check_95c40482375e_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第四条（节选）　市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当实施污染物排放总量控制，检查考核有关部门的排气污染防治工作；
并列行动分别核对
-/
def check_3e1c0df76e8c_4 : Rule :=
  ⟨"市、区人民政府（含武汉东湖新技术开发区、武汉长江新区、武汉经济技术开发区、武汉市东湖生态旅游风景区管理委员会，下同）应当", "实施污染物排放总量控制", "", "检查考核有关部门的排气污染防治工作", .must⟩
theorem rule_3e1c0df76e8c_4 (e : Evidence) :
    review check_3e1c0df76e8c_4 e = .met ↔ complete check_3e1c0df76e8c_4 e :=
  met_iff check_3e1c0df76e8c_4 e
example : tests check_3e1c0df76e8c_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十四条（节选）　采伐林木的单位和个人，必须按照林木采伐许可证的规定作业，并完成更新造林任务。
同案两步履行核对
-/
def check_5119c85ef7da_34 : Rule :=
  ⟨"采伐林木的单位和个人，必须", "按照林木采伐许可证的规定作业", "并", "完成更新造林任务", .must⟩
theorem rule_5119c85ef7da_34 (e : Evidence) :
    review check_5119c85ef7da_34 e = .met ↔ complete check_5119c85ef7da_34 e :=
  met_iff check_5119c85ef7da_34 e
example : tests check_5119c85ef7da_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第十四条（节选）　车辆和人员出入本市水上码头、渡口或者上下渡船，应当遵守有关道路交通管理和渡口安全管理规定，服从人民警察和码头、渡口工作人员的管理。
并列行动分别核对
-/
def check_8cc97f50a3f3_14 : Rule :=
  ⟨"车辆和人员出入本市水上码头、渡口或者上下渡船，应当", "遵守有关道路交通管理和渡口安全管理规定", "", "服从人民警察和码头、渡口工作人员的管理", .must⟩
theorem rule_8cc97f50a3f3_14 (e : Evidence) :
    review check_8cc97f50a3f3_14 e = .met ↔ complete check_8cc97f50a3f3_14 e :=
  met_iff check_8cc97f50a3f3_14 e
example : tests check_8cc97f50a3f3_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第三十六条（节选）　展会举办者应当公开知识产权投诉受理、处置的程序和规则，公开涉嫌侵犯知识产权参展项目的处理措施和申诉规则。
并列行动分别核对
-/
def check_be4e22bd5afe_36 : Rule :=
  ⟨"展会举办者应当", "公开知识产权投诉受理、处置的程序和规则", "", "公开涉嫌侵犯知识产权参展项目的处理措施和申诉规则", .must⟩
theorem rule_be4e22bd5afe_36 (e : Evidence) :
    review check_be4e22bd5afe_36 e = .met ↔ complete check_be4e22bd5afe_36 e :=
  met_iff check_be4e22bd5afe_36 e
example : tests check_be4e22bd5afe_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
