import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十七条（节选）　自贸试验区应当加快发展现代物流、研发设计、科技服务、法律服务、知识产权服务、信息技术服务、金融服务等生产性服务业，推动现代服务业集聚发展。
并列行动分别核对
-/
def check_9698b9dfea35_47 : Rule :=
  ⟨"自贸试验区应当", "加快发展现代物流、研发设计、科技服务、法律服务、知识产权服务、信息技术服务、金融服务等生产性服务业", "", "推动现代服务业集聚发展", .must⟩
theorem rule_9698b9dfea35_47 (e : Evidence) :
    review check_9698b9dfea35_47 e = .met ↔ complete check_9698b9dfea35_47 e :=
  met_iff check_9698b9dfea35_47 e
example : tests check_9698b9dfea35_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第三十八条（节选）　认定专利违法行为成立的，应当责令参展商立即撤出其参展产品或者技术，并依法予以处理。
同案两步履行核对
-/
def check_f5980266d9bc_38 : Rule :=
  ⟨"认定专利违法行为成立的，应当", "责令参展商立即撤出其参展产品或者技术", "并", "依法予以处理", .must⟩
theorem rule_f5980266d9bc_38 (e : Evidence) :
    review check_f5980266d9bc_38 e = .met ↔ complete check_f5980266d9bc_38 e :=
  met_iff check_f5980266d9bc_38 e
example : tests check_f5980266d9bc_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十五条（节选）　人力资源服务机构接受用人单位委托招聘人员，应当要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明，并对所提供材料的真实性、合法性进行审查。
同案两步履行核对
-/
def check_9979e6132a52_35 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托招聘人员，应当", "要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明", "并", "对所提供材料的真实性、合法性进行审查", .must⟩
theorem rule_9979e6132a52_35 (e : Evidence) :
    review check_9979e6132a52_35 e = .met ↔ complete check_9979e6132a52_35 e :=
  met_iff check_9979e6132a52_35 e
example : tests check_9979e6132a52_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dce578ea3239
原文节选
第二十二条（节选）　常务委员会组成人员在外事活动中，应当遵守外事纪律，维护国家尊严和利益。
并列行动分别核对
-/
def check_31e115af7719_22 : Rule :=
  ⟨"常务委员会组成人员在外事活动中，应当", "遵守外事纪律", "", "维护国家尊严和利益", .must⟩
theorem rule_31e115af7719_22 (e : Evidence) :
    review check_31e115af7719_22 e = .met ↔ complete check_31e115af7719_22 e :=
  met_iff check_31e115af7719_22 e
example : tests check_31e115af7719_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十七条（节选）　省人大常委会作出的重大事项决议、决定，省人民政府、省高级人民法院、省人民检察院应当执行，并在决议、决定规定的期限内向省人大常委会报告执行情况；
同案两步履行核对
-/
def check_5e3c62c7c5ba_17 : Rule :=
  ⟨"省人大常委会作出的重大事项决议、决定，省人民政府、省高级人民法院、省人民检察院应当", "执行", "并", "在决议、决定规定的期限内向省人大常委会报告执行情况", .must⟩
theorem rule_5e3c62c7c5ba_17 (e : Evidence) :
    review check_5e3c62c7c5ba_17 e = .met ↔ complete check_5e3c62c7c5ba_17 e :=
  met_iff check_5e3c62c7c5ba_17 e
example : tests check_5e3c62c7c5ba_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第二十一条（节选）　制定、调整关系城乡居民切身利益的公用事业价格、公益性服务价格和自然垄断经营的商品价格等政府指导价、政府定价，应当实行定价听证，征求消费者、经营者和有关方面的意见。
并列行动分别核对
-/
def check_a3d6ad48f021_21 : Rule :=
  ⟨"制定、调整关系城乡居民切身利益的公用事业价格、公益性服务价格和自然垄断经营的商品价格等政府指导价、政府定价，应当", "实行定价听证", "", "征求消费者、经营者和有关方面的意见", .must⟩
theorem rule_a3d6ad48f021_21 (e : Evidence) :
    review check_a3d6ad48f021_21 e = .met ↔ complete check_a3d6ad48f021_21 e :=
  met_iff check_a3d6ad48f021_21 e
example : tests check_a3d6ad48f021_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第六条（节选）　各级人民政府及其他国家机关、组织制定规范性文件，应当以法律法规为依据，不得作出损害企业合法权益的规定。
同案履行及禁止核对
-/
def check_638c84fa5d80_6 : Rule :=
  ⟨"各级人民政府及其他国家机关、组织制定规范性文件，应当", "以法律法规为依据", "不得", "作出损害企业合法权益的规定", .mustNot⟩
theorem rule_638c84fa5d80_6 (e : Evidence) :
    review check_638c84fa5d80_6 e = .met ↔ complete check_638c84fa5d80_6 e :=
  met_iff check_638c84fa5d80_6 e
example : tests check_638c84fa5d80_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第六条（节选）　传统村落保护传承利用应当尊重村（居）民主体地位，健全村（居）民民主决策、民主协商、民主管理、民主监督机制。
并列行动分别核对
-/
def check_83b51928d353_6 : Rule :=
  ⟨"传统村落保护传承利用应当", "尊重村（居）民主体地位", "", "健全村（居）民民主决策、民主协商、民主管理、民主监督机制", .must⟩
theorem rule_83b51928d353_6 (e : Evidence) :
    review check_83b51928d353_6 e = .met ↔ complete check_83b51928d353_6 e :=
  met_iff check_83b51928d353_6 e
example : tests check_83b51928d353_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第七条（节选）　茶叶产区设区的市、县级人民政府确定的茶叶技术推广机构，应当做好茶叶新品种、新技术、新机具等推广工作，加强对茶叶生产经营者质量安全知识和技能的指导、培训。
并列行动分别核对
-/
def check_0bfba7b0e29b_7 : Rule :=
  ⟨"茶叶产区设区的市、县级人民政府确定的茶叶技术推广机构，应当", "做好茶叶新品种、新技术、新机具等推广工作", "", "加强对茶叶生产经营者质量安全知识和技能的指导、培训", .must⟩
theorem rule_0bfba7b0e29b_7 (e : Evidence) :
    review check_0bfba7b0e29b_7 e = .met ↔ complete check_0bfba7b0e29b_7 e :=
  met_iff check_0bfba7b0e29b_7 e
example : tests check_0bfba7b0e29b_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十二条（节选）　基础网络和重要信息系统的所属单位或者运行维护单位应当制定信息安全事件应急预案，并定期组织演练。
同案两步履行核对
-/
def check_37bd207a107a_52 : Rule :=
  ⟨"基础网络和重要信息系统的所属单位或者运行维护单位应当", "制定信息安全事件应急预案", "并", "定期组织演练", .must⟩
theorem rule_37bd207a107a_52 (e : Evidence) :
    review check_37bd207a107a_52 e = .met ↔ complete check_37bd207a107a_52 e :=
  met_iff check_37bd207a107a_52 e
example : tests check_37bd207a107a_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十三条（节选）　信息安全系统必须采用依法认证的信息安全产品，并与信息网络和信息系统同时设计、同时施工、同时投入使用。
同案两步履行核对
-/
def check_37bd207a107a_53 : Rule :=
  ⟨"信息安全系统必须", "采用依法认证的信息安全产品", "并", "与信息网络和信息系统同时设计、同时施工、同时投入使用", .must⟩
theorem rule_37bd207a107a_53 (e : Evidence) :
    review check_37bd207a107a_53 e = .met ↔ complete check_37bd207a107a_53 e :=
  met_iff check_37bd207a107a_53 e
example : tests check_37bd207a107a_53 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第二十七条（节选）　公证机构发现出具的公证书的内容及办理程序有本条例第二十六条第二项至第五项规定情形的，应当通知当事人，并按照本条例第二十六条的规定处理。
同案两步履行核对
-/
def check_76c26e2caae5_27 : Rule :=
  ⟨"公证机构发现出具的公证书的内容及办理程序有本条例第二十六条第二项至第五项规定情形的，应当", "通知当事人", "并", "按照本条例第二十六条的规定处理", .must⟩
theorem rule_76c26e2caae5_27 (e : Evidence) :
    review check_76c26e2caae5_27 e = .met ↔ complete check_76c26e2caae5_27 e :=
  met_iff check_76c26e2caae5_27 e
example : tests check_76c26e2caae5_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第四十四条（节选）　县级以上人民政府交通运输主管部门及其交通运输综合执法机构，应当加强执法队伍建设，配备必要的执法人员、执法装备。
并列行动分别核对
-/
def check_1546c9175fe3_44 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门及其交通运输综合执法机构，应当", "加强执法队伍建设", "", "配备必要的执法人员、执法装备", .must⟩
theorem rule_1546c9175fe3_44 (e : Evidence) :
    review check_1546c9175fe3_44 e = .met ↔ complete check_1546c9175fe3_44 e :=
  met_iff check_1546c9175fe3_44 e
example : tests check_1546c9175fe3_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第三条（节选）　农村公路的发展应当遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设和养护并重的原则，实行政府主导、社会参与、多方筹资、分级负责。
并列行动分别核对
-/
def check_77511b143c63_3 : Rule :=
  ⟨"农村公路的发展应当", "遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设和养护并重的原则", "", "实行政府主导、社会参与、多方筹资、分级负责", .must⟩
theorem rule_77511b143c63_3 (e : Evidence) :
    review check_77511b143c63_3 e = .met ↔ complete check_77511b143c63_3 e :=
  met_iff check_77511b143c63_3 e
example : tests check_77511b143c63_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第七条（节选）　有关机关和组织对人大代表提出的建议、批评和意见应当认真办理，并书面答复或者通过代表履职服务网络平台答复人大代表。
同案两步履行核对
-/
def check_ae8044a84025_7 : Rule :=
  ⟨"有关机关和组织对人大代表提出的建议、批评和意见应当", "认真办理", "并", "书面答复或者通过代表履职服务网络平台答复人大代表", .must⟩
theorem rule_ae8044a84025_7 (e : Evidence) :
    review check_ae8044a84025_7 e = .met ↔ complete check_ae8044a84025_7 e :=
  met_iff check_ae8044a84025_7 e
example : tests check_ae8044a84025_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第三条（节选）　经营者在市场交易中，应当遵循自愿、平等、公平、诚实信用的原则，遵守公认的商业道德。
并列行动分别核对
-/
def check_9dac0ab1fb2e_3 : Rule :=
  ⟨"经营者在市场交易中，应当", "遵循自愿、平等、公平、诚实信用的原则", "", "遵守公认的商业道德", .must⟩
theorem rule_9dac0ab1fb2e_3 (e : Evidence) :
    review check_9dac0ab1fb2e_3 e = .met ↔ complete check_9dac0ab1fb2e_3 e :=
  met_iff check_9dac0ab1fb2e_3 e
example : tests check_9dac0ab1fb2e_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十五条（节选）　县级以上人民政府及其有关部门、工商联应当扶持和促进商会发展，支持其自主办会、依照章程独立开展活动。
并列行动分别核对
-/
def check_9a2f85d84462_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门、工商联应当", "扶持和促进商会发展", "", "支持其自主办会、依照章程独立开展活动", .must⟩
theorem rule_9a2f85d84462_15 (e : Evidence) :
    review check_9a2f85d84462_15 e = .met ↔ complete check_9a2f85d84462_15 e :=
  met_iff check_9a2f85d84462_15 e
example : tests check_9a2f85d84462_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第二十一条（节选）　省人民政府授权的机构开展土地督察工作，相关人民政府应当予以配合，不得拒绝、阻碍土地督察工作。
同案履行及禁止核对
-/
def check_6cdff15f2dab_21 : Rule :=
  ⟨"省人民政府授权的机构开展土地督察工作，相关人民政府应当", "予以配合", "不得", "拒绝、阻碍土地督察工作", .mustNot⟩
theorem rule_6cdff15f2dab_21 (e : Evidence) :
    review check_6cdff15f2dab_21 e = .met ↔ complete check_6cdff15f2dab_21 e :=
  met_iff check_6cdff15f2dab_21 e
example : tests check_6cdff15f2dab_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第十六条（节选）　确需利用水质优于Ⅲ类的地下水的单位和个人应当说明地表水、自来水或者其他水源无法替代的理由，并附具相关行业规范等材料。
同案两步履行核对
-/
def check_49950c55d872_16 : Rule :=
  ⟨"确需利用水质优于Ⅲ类的地下水的单位和个人应当", "说明地表水、自来水或者其他水源无法替代的理由", "并", "附具相关行业规范等材料", .must⟩
theorem rule_49950c55d872_16 (e : Evidence) :
    review check_49950c55d872_16 e = .met ↔ complete check_49950c55d872_16 e :=
  met_iff check_49950c55d872_16 e
example : tests check_49950c55d872_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第十九条（节选）　地方金融组织不再经营相关金融业务的，应当按照规定提出书面申请或者报告，并提交资产状况说明以及债权债务处置方案等材料。
同案两步履行核对
-/
def check_1397b993d278_19 : Rule :=
  ⟨"地方金融组织不再经营相关金融业务的，应当", "按照规定提出书面申请或者报告", "并", "提交资产状况说明以及债权债务处置方案等材料", .must⟩
theorem rule_1397b993d278_19 (e : Evidence) :
    review check_1397b993d278_19 e = .met ↔ complete check_1397b993d278_19 e :=
  met_iff check_1397b993d278_19 e
example : tests check_1397b993d278_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第五条（节选）　城市总体规划、镇总体规划以及乡规划和村庄规划的编制，应当依据国民经济和社会发展规划，并与土地利用总体规划相衔接。
同案两步履行核对
-/
def check_c6e0413dde15_5 : Rule :=
  ⟨"城市总体规划、镇总体规划以及乡规划和村庄规划的编制，应当", "依据国民经济和社会发展规划", "并", "与土地利用总体规划相衔接", .must⟩
theorem rule_c6e0413dde15_5 (e : Evidence) :
    review check_c6e0413dde15_5 e = .met ↔ complete check_c6e0413dde15_5 e :=
  met_iff check_c6e0413dde15_5 e
example : tests check_c6e0413dde15_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第四十六条（节选）　县级以上人民政府燃气管理部门或者其他有关部门依法对燃气经营企业进行燃气安全监督检查时，对于不符合国家有关安全标准的设施、设备、器材等，应当予以查封或者扣押，并依法作出处理决定。
同案两步履行核对
-/
def check_5a97323663a8_46 : Rule :=
  ⟨"县级以上人民政府燃气管理部门或者其他有关部门依法对燃气经营企业进行燃气安全监督检查时，对于不符合国家有关安全标准的设施、设备、器材等，应当", "予以查封或者扣押", "并", "依法作出处理决定", .must⟩
theorem rule_5a97323663a8_46 (e : Evidence) :
    review check_5a97323663a8_46 e = .met ↔ complete check_5a97323663a8_46 e :=
  met_iff check_5a97323663a8_46 e
example : tests check_5a97323663a8_46 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十七条（节选）　开采地下资源或者从事其他生产建设活动，造成基本农田塌陷、毁坏的单位或个人，必须按照土地复垦有关规定负责整治或支付复垦费用，并对造成的损失给予补偿。
同案两步履行核对
-/
def check_65c0a827f5db_17 : Rule :=
  ⟨"开采地下资源或者从事其他生产建设活动，造成基本农田塌陷、毁坏的单位或个人，必须", "按照土地复垦有关规定负责整治或支付复垦费用", "并", "对造成的损失给予补偿", .must⟩
theorem rule_65c0a827f5db_17 (e : Evidence) :
    review check_65c0a827f5db_17 e = .met ↔ complete check_65c0a827f5db_17 e :=
  met_iff check_65c0a827f5db_17 e
example : tests check_65c0a827f5db_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十条（节选）　新建、改建、扩建居民区，应当根据规划配套设置幼儿园，并与居民区建设项目同步设计、施工和交付使用。
同案两步履行核对
-/
def check_4a2203e96636_10 : Rule :=
  ⟨"新建、改建、扩建居民区，应当", "根据规划配套设置幼儿园", "并", "与居民区建设项目同步设计、施工和交付使用", .must⟩
theorem rule_4a2203e96636_10 (e : Evidence) :
    review check_4a2203e96636_10 e = .met ↔ complete check_4a2203e96636_10 e :=
  met_iff check_4a2203e96636_10 e
example : tests check_4a2203e96636_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十四条（节选）　宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同案履行及禁止核对
-/
def check_761811f510b9_44 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当", "用于与其宗旨相符的活动以及公益慈善事业", "不得", "用于分配", .mustNot⟩
theorem rule_761811f510b9_44 (e : Evidence) :
    review check_761811f510b9_44 e = .met ↔ complete check_761811f510b9_44 e :=
  met_iff check_761811f510b9_44 e
example : tests check_761811f510b9_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第四条（节选）　各级国家机关及一切团体、组织和个人都应当尊重代表的权利，支持代表依法执行代表职务。
并列行动分别核对
-/
def check_18ed021294cb_4 : Rule :=
  ⟨"各级国家机关及一切团体、组织和个人都应当", "尊重代表的权利", "", "支持代表依法执行代表职务", .must⟩
theorem rule_18ed021294cb_4 (e : Evidence) :
    review check_18ed021294cb_4 e = .met ↔ complete check_18ed021294cb_4 e :=
  met_iff check_18ed021294cb_4 e
example : tests check_18ed021294cb_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第三十条（节选）　读者应当爱护公共图书馆的文献信息和设施设备，不得毁损、丢失；
同案履行及禁止核对
-/
def check_497408186716_30 : Rule :=
  ⟨"读者应当", "爱护公共图书馆的文献信息和设施设备", "不得", "毁损、丢失", .mustNot⟩
theorem rule_497408186716_30 (e : Evidence) :
    review check_497408186716_30 e = .met ↔ complete check_497408186716_30 e :=
  met_iff check_497408186716_30 e
example : tests check_497408186716_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第十五条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、遗撒固体废物。
同案履行及禁止核对
-/
def check_0f9032ecef29_15 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当", "采取防扬散、防流失、防渗漏或者其他防止污染环境的措施", "不得", "擅自倾倒、堆放、丢弃、遗撒固体废物", .mustNot⟩
theorem rule_0f9032ecef29_15 (e : Evidence) :
    review check_0f9032ecef29_15 e = .met ↔ complete check_0f9032ecef29_15 e :=
  met_iff check_0f9032ecef29_15 e
example : tests check_0f9032ecef29_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十二条（节选）　有关单位和个人对县级以上人民政府自然资源、农业农村部门就土地违法行为进行的监督检查应当支持与配合，不得拒绝、阻碍土地管理监督检查人员依法执行公务。
同案履行及禁止核对
-/
def check_9f8569187095_62 : Rule :=
  ⟨"有关单位和个人对县级以上人民政府自然资源、农业农村部门就土地违法行为进行的监督检查应当", "支持与配合", "不得", "拒绝、阻碍土地管理监督检查人员依法执行公务", .mustNot⟩
theorem rule_9f8569187095_62 (e : Evidence) :
    review check_9f8569187095_62 e = .met ↔ complete check_9f8569187095_62 e :=
  met_iff check_9f8569187095_62 e
example : tests check_9f8569187095_62 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第十五条（节选）　居民委员会进行工作，应当采取民主的方法，不得强迫命令。
同案履行及禁止核对
-/
def check_207c37535c43_15 : Rule :=
  ⟨"居民委员会进行工作，应当", "采取民主的方法", "不得", "强迫命令", .mustNot⟩
theorem rule_207c37535c43_15 (e : Evidence) :
    review check_207c37535c43_15 e = .met ↔ complete check_207c37535c43_15 e :=
  met_iff check_207c37535c43_15 e
example : tests check_207c37535c43_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第四十八条（节选）　资源开采型城市和独立工矿区应当发展与市场需求相适应的产业，引导劳动者转移就业。
并列行动分别核对
-/
def check_f70dffa541a2_48 : Rule :=
  ⟨"资源开采型城市和独立工矿区应当", "发展与市场需求相适应的产业", "", "引导劳动者转移就业", .must⟩
theorem rule_f70dffa541a2_48 (e : Evidence) :
    review check_f70dffa541a2_48 e = .met ↔ complete check_f70dffa541a2_48 e :=
  met_iff check_f70dffa541a2_48 e
example : tests check_f70dffa541a2_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第十七条（节选）　上级工会应当支持和帮助下级工会开展工作，维护下级工会及其工作人员的合法权益。
并列行动分别核对
-/
def check_62a0a78be093_17 : Rule :=
  ⟨"上级工会应当", "支持和帮助下级工会开展工作", "", "维护下级工会及其工作人员的合法权益", .must⟩
theorem rule_62a0a78be093_17 (e : Evidence) :
    review check_62a0a78be093_17 e = .met ↔ complete check_62a0a78be093_17 e :=
  met_iff check_62a0a78be093_17 e
example : tests check_62a0a78be093_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十七条（节选）　工会应当尊重企业及其投资者的合法权益，支持企业搞好生产和经营管理；
并列行动分别核对
-/
def check_62a0a78be093_27 : Rule :=
  ⟨"工会应当", "尊重企业及其投资者的合法权益", "", "支持企业搞好生产和经营管理", .must⟩
theorem rule_62a0a78be093_27 (e : Evidence) :
    review check_62a0a78be093_27 e = .met ↔ complete check_62a0a78be093_27 e :=
  met_iff check_62a0a78be093_27 e
example : tests check_62a0a78be093_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十五条（节选）　企业、事业单位、机关逾期拨缴或者未足额拨缴工会经费的，应当及时补缴，并按日加收逾期拨缴或者未足额拨缴工会经费万分之五的滞纳金。
同案两步履行核对
-/
def check_62a0a78be093_35 : Rule :=
  ⟨"企业、事业单位、机关逾期拨缴或者未足额拨缴工会经费的，应当", "及时补缴", "并", "按日加收逾期拨缴或者未足额拨缴工会经费万分之五的滞纳金", .must⟩
theorem rule_62a0a78be093_35 (e : Evidence) :
    review check_62a0a78be093_35 e = .met ↔ complete check_62a0a78be093_35 e :=
  met_iff check_62a0a78be093_35 e
example : tests check_62a0a78be093_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三十条（节选）　各级人民政府以及用人单位等应当保障职业学校学生在升学、落户、就业、职称评审、晋升等方面与同层次普通学校学生享有平等机会，落实优秀技能人才技能资格破格申报制度。
并列行动分别核对
-/
def check_43547675e9f6_30 : Rule :=
  ⟨"各级人民政府以及用人单位等应当", "保障职业学校学生在升学、落户、就业、职称评审、晋升等方面与同层次普通学校学生享有平等机会", "", "落实优秀技能人才技能资格破格申报制度", .must⟩
theorem rule_43547675e9f6_30 (e : Evidence) :
    review check_43547675e9f6_30 e = .met ↔ complete check_43547675e9f6_30 e :=
  met_iff check_43547675e9f6_30 e
example : tests check_43547675e9f6_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十五条（节选）　在高速公路上行驶的车辆，除因车辆出现故障、发生交通事故等紧急情况必须停车外，不得停车、停车上下人员或者装卸货物。
同案履行及禁止核对
-/
def check_aef7a980b8d3_45 : Rule :=
  ⟨"在高速公路上行驶的车辆，除因车辆出现故障、发生交通事故等紧急情况必须", "停车外", "不得", "停车、停车上下人员或者装卸货物", .mustNot⟩
theorem rule_aef7a980b8d3_45 (e : Evidence) :
    review check_aef7a980b8d3_45 e = .met ↔ complete check_aef7a980b8d3_45 e :=
  met_iff check_aef7a980b8d3_45 e
example : tests check_aef7a980b8d3_45 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当支持、配合有关部门、学校、村民委员会、居民委员会以及相关组织对未成年人进行管理教育，协助开展预防未成年人犯罪相关工作。
并列行动分别核对
-/
def check_fc1e13203ac4_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "支持、配合有关部门、学校、村民委员会、居民委员会以及相关组织对未成年人进行管理教育", "", "协助开展预防未成年人犯罪相关工作", .must⟩
theorem rule_fc1e13203ac4_10 (e : Evidence) :
    review check_fc1e13203ac4_10 e = .met ↔ complete check_fc1e13203ac4_10 e :=
  met_iff check_fc1e13203ac4_10 e
example : tests check_fc1e13203ac4_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十八条（节选）　从事家庭教育指导服务的机构应当依法办理登记，并接受有关部门的监督管理；
同案两步履行核对
-/
def check_129b2d25c469_38 : Rule :=
  ⟨"从事家庭教育指导服务的机构应当", "依法办理登记", "并", "接受有关部门的监督管理", .must⟩
theorem rule_129b2d25c469_38 (e : Evidence) :
    review check_129b2d25c469_38 e = .met ↔ complete check_129b2d25c469_38 e :=
  met_iff check_129b2d25c469_38 e
example : tests check_129b2d25c469_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十四条（节选）　从事广播电视节目传送业务的机构应当向广播电视监测台（站）提供所传送节目的完整信号，不得干扰、阻碍监测活动。
同案履行及禁止核对
-/
def check_a6fb4b4326b4_14 : Rule :=
  ⟨"从事广播电视节目传送业务的机构应当", "向广播电视监测台（站）提供所传送节目的完整信号", "不得", "干扰、阻碍监测活动", .mustNot⟩
theorem rule_a6fb4b4326b4_14 (e : Evidence) :
    review check_a6fb4b4326b4_14 e = .met ↔ complete check_a6fb4b4326b4_14 e :=
  met_iff check_a6fb4b4326b4_14 e
example : tests check_a6fb4b4326b4_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十五条（节选）　技术广告内容必须真实、合法，不得夸大其技术性能和经济效益。
同案履行及禁止核对
-/
def check_ddacd40fa304_15 : Rule :=
  ⟨"技术广告内容必须", "真实、合法", "不得", "夸大其技术性能和经济效益", .mustNot⟩
theorem rule_ddacd40fa304_15 (e : Evidence) :
    review check_ddacd40fa304_15 e = .met ↔ complete check_ddacd40fa304_15 e :=
  met_iff check_ddacd40fa304_15 e
example : tests check_ddacd40fa304_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第十四条（节选）　新建、改建、扩建建设项目，应当配套建设节水设施，并与主体工程同时设计、同时施工、同时投产。
同案两步履行核对
-/
def check_38276d6bed22_14 : Rule :=
  ⟨"新建、改建、扩建建设项目，应当", "配套建设节水设施", "并", "与主体工程同时设计、同时施工、同时投产", .must⟩
theorem rule_38276d6bed22_14 (e : Evidence) :
    review check_38276d6bed22_14 e = .met ↔ complete check_38276d6bed22_14 e :=
  met_iff check_38276d6bed22_14 e
example : tests check_38276d6bed22_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十九条（节选）　研制、生产、销售和维修大功率无线电发射设备，应当采取措施有效抑制电波发射，不得对依法设置、使用的无线电台（站）产生有害干扰。
同案履行及禁止核对
-/
def check_679c8df46a00_29 : Rule :=
  ⟨"研制、生产、销售和维修大功率无线电发射设备，应当", "采取措施有效抑制电波发射", "不得", "对依法设置、使用的无线电台（站）产生有害干扰", .mustNot⟩
theorem rule_679c8df46a00_29 (e : Evidence) :
    review check_679c8df46a00_29 e = .met ↔ complete check_679c8df46a00_29 e :=
  met_iff check_679c8df46a00_29 e
example : tests check_679c8df46a00_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当尊重未成年人受教育的权利，保障适龄未成年人依法接受并完成义务教育。
并列行动分别核对
-/
def check_c64f875be52e_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当", "尊重未成年人受教育的权利", "", "保障适龄未成年人依法接受并完成义务教育", .must⟩
theorem rule_c64f875be52e_12 (e : Evidence) :
    review check_c64f875be52e_12 e = .met ↔ complete check_c64f875be52e_12 e :=
  met_iff check_c64f875be52e_12 e
example : tests check_c64f875be52e_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第六条（节选）　各级人民政府及其相关行政部门、海事管理机构，船舶、浮动设施、渡口所有人或者经营人应当制定相应的水上交通安全应急预案，并开展应急演练。
同案两步履行核对
-/
def check_43af8a84b3e8_6 : Rule :=
  ⟨"各级人民政府及其相关行政部门、海事管理机构，船舶、浮动设施、渡口所有人或者经营人应当", "制定相应的水上交通安全应急预案", "并", "开展应急演练", .must⟩
theorem rule_43af8a84b3e8_6 (e : Evidence) :
    review check_43af8a84b3e8_6 e = .met ↔ complete check_43af8a84b3e8_6 e :=
  met_iff check_43af8a84b3e8_6 e
example : tests check_43af8a84b3e8_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第二十六条（节选）　船员、浮动设施上的工作人员或者其他人员发现或者获悉其他船舶、浮动设施及其人员遇险，应当救助遇险人员，并报告遇险地海事管理机构。
同案两步履行核对
-/
def check_43af8a84b3e8_26 : Rule :=
  ⟨"船员、浮动设施上的工作人员或者其他人员发现或者获悉其他船舶、浮动设施及其人员遇险，应当", "救助遇险人员", "并", "报告遇险地海事管理机构", .must⟩
theorem rule_43af8a84b3e8_26 (e : Evidence) :
    review check_43af8a84b3e8_26 e = .met ↔ complete check_43af8a84b3e8_26 e :=
  met_iff check_43af8a84b3e8_26 e
example : tests check_43af8a84b3e8_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第三条（节选）　消费者合法权益的保护应当遵循国家保护、经营者自律和社会监督相结合的原则，保障和方便消费者行使权利。
并列行动分别核对
-/
def check_eb3019d1c5c5_3 : Rule :=
  ⟨"消费者合法权益的保护应当", "遵循国家保护、经营者自律和社会监督相结合的原则", "", "保障和方便消费者行使权利", .must⟩
theorem rule_eb3019d1c5c5_3 (e : Evidence) :
    review check_eb3019d1c5c5_3 e = .met ↔ complete check_eb3019d1c5c5_3 e :=
  met_iff check_eb3019d1c5c5_3 e
example : tests check_eb3019d1c5c5_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第二十九条（节选）　商业特许经营的特许人在与被特许人订立的合同中，应当明确商品或者服务的质量要求、质量保障措施、消费者权益保护、赔偿责任承担等内容，并对被特许人的经营活动进行指导、监督。
同案两步履行核对
-/
def check_eb3019d1c5c5_29 : Rule :=
  ⟨"商业特许经营的特许人在与被特许人订立的合同中，应当", "明确商品或者服务的质量要求、质量保障措施、消费者权益保护、赔偿责任承担等内容", "并", "对被特许人的经营活动进行指导、监督", .must⟩
theorem rule_eb3019d1c5c5_29 (e : Evidence) :
    review check_eb3019d1c5c5_29 e = .met ↔ complete check_eb3019d1c5c5_29 e :=
  met_iff check_eb3019d1c5c5_29 e
example : tests check_eb3019d1c5c5_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第三十三条（节选）　提供快递服务的经营者对免除或者限制经营者责任及涉及快件（邮件）损失赔偿的条款，应当在快递运单上以醒目的方式列出，并予以特别说明。
同案两步履行核对
-/
def check_eb3019d1c5c5_33 : Rule :=
  ⟨"提供快递服务的经营者对免除或者限制经营者责任及涉及快件（邮件）损失赔偿的条款，应当", "在快递运单上以醒目的方式列出", "并", "予以特别说明", .must⟩
theorem rule_eb3019d1c5c5_33 (e : Evidence) :
    review check_eb3019d1c5c5_33 e = .met ↔ complete check_eb3019d1c5c5_33 e :=
  met_iff check_eb3019d1c5c5_33 e
example : tests check_eb3019d1c5c5_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十条（节选）　水污染防治设施应当保持正常运行，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_4cf22a455649_30 : Rule :=
  ⟨"水污染防治设施应当", "保持正常运行", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_4cf22a455649_30 (e : Evidence) :
    review check_4cf22a455649_30 e = .met ↔ complete check_4cf22a455649_30 e :=
  met_iff check_4cf22a455649_30 e
example : tests check_4cf22a455649_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十九条（节选）　未经法律、法规授权或者行政执法部门合法委托，从事行政执法活动的，有关部门应当责令改正，并给予直接负责的主管人员或者其他直接责任人员行政处分。
同案两步履行核对
-/
def check_8caffbd33df9_19 : Rule :=
  ⟨"未经法律、法规授权或者行政执法部门合法委托，从事行政执法活动的，有关部门应当", "责令改正", "并", "给予直接负责的主管人员或者其他直接责任人员行政处分", .must⟩
theorem rule_8caffbd33df9_19 (e : Evidence) :
    review check_8caffbd33df9_19 e = .met ↔ complete check_8caffbd33df9_19 e :=
  met_iff check_8caffbd33df9_19 e
example : tests check_8caffbd33df9_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十条（节选）　从事船舶打捞、污染清除、修造、拆解以及利用船舶进行其他水上水下作业活动中产生的污染物，应当及时清除，不得投弃入水。
同案履行及禁止核对
-/
def check_a0207cd7bf41_40 : Rule :=
  ⟨"从事船舶打捞、污染清除、修造、拆解以及利用船舶进行其他水上水下作业活动中产生的污染物，应当", "及时清除", "不得", "投弃入水", .mustNot⟩
theorem rule_a0207cd7bf41_40 (e : Evidence) :
    review check_a0207cd7bf41_40 e = .met ↔ complete check_a0207cd7bf41_40 e :=
  met_iff check_a0207cd7bf41_40 e
example : tests check_a0207cd7bf41_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第十六条（节选）　受托方应当查验委托方的营业执照等相关证明材料，并按照法律、法规、食品安全标准以及合同约定组织生产。
同案两步履行核对
-/
def check_fc44524b33ec_16 : Rule :=
  ⟨"受托方应当", "查验委托方的营业执照等相关证明材料", "并", "按照法律、法规、食品安全标准以及合同约定组织生产", .must⟩
theorem rule_fc44524b33ec_16 (e : Evidence) :
    review check_fc44524b33ec_16 e = .met ↔ complete check_fc44524b33ec_16 e :=
  met_iff check_fc44524b33ec_16 e
example : tests check_fc44524b33ec_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十条（节选）　食品摊贩从事食品经营活动，应当保持经营区域周边环境卫生整洁，不得影响道路通畅、交通安全和周边居民正常生产生活。
同案履行及禁止核对
-/
def check_fc44524b33ec_50 : Rule :=
  ⟨"食品摊贩从事食品经营活动，应当", "保持经营区域周边环境卫生整洁", "不得", "影响道路通畅、交通安全和周边居民正常生产生活", .mustNot⟩
theorem rule_fc44524b33ec_50 (e : Evidence) :
    review check_fc44524b33ec_50 e = .met ↔ complete check_fc44524b33ec_50 e :=
  met_iff check_fc44524b33ec_50 e
example : tests check_fc44524b33ec_50 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
