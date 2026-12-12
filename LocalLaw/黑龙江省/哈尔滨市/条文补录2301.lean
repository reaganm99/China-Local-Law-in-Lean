import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第七十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_bfd4409ecff7_72 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_bfd4409ecff7_72 (e : Evidence) :
    review check_bfd4409ecff7_72 e = .met ↔ fulfilled check_bfd4409ecff7_72 e :=
  met_iff check_bfd4409ecff7_72 e
example : tests check_bfd4409ecff7_72 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第十二条（节选）　新发现的旧址，需要划入保护区域的，应当经依法批准公布，并对旧址保护规划做相应调整。
并列行为核对
-/
def check_5b477d01b66e_12 : Rule := ⟨"新发现的旧址，需要划入保护区域的，", "经依法批准公布", .none, "对旧址保护规划做相应调整"⟩
theorem rule_5b477d01b66e_12 (e : Evidence) :
    review check_5b477d01b66e_12 e = .met ↔ fulfilled check_5b477d01b66e_12 e :=
  met_iff check_5b477d01b66e_12 e
example : tests check_5b477d01b66e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文节选
第二十二条（节选）　任何单位和个人发现旧址文物，应当采取措施保护现场并立即报告文物行政主管部门，
并列时效核对
-/
def check_5b477d01b66e_22 : Rule := ⟨"任何单位和个人发现旧址文物，", "采取措施保护现场", .timing "立即", "报告文物行政主管部门"⟩
theorem rule_5b477d01b66e_22 (e : Evidence) :
    review check_5b477d01b66e_22 e = .met ↔ fulfilled check_5b477d01b66e_22 e :=
  met_iff check_5b477d01b66e_22 e
example : tests check_5b477d01b66e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第六条（节选）　市、县（市）和乡、镇人民政府应当制定城乡规划编制计划并组织实施，
并列行为核对
-/
def check_74a9f6ad62ef_6 : Rule := ⟨"市、县（市）和乡、镇人民政府", "制定城乡规划编制计划", .none, "组织实施"⟩
theorem rule_74a9f6ad62ef_6 (e : Evidence) :
    review check_74a9f6ad62ef_6 e = .met ↔ fulfilled check_74a9f6ad62ef_6 e :=
  met_iff check_74a9f6ad62ef_6 e
example : tests check_74a9f6ad62ef_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第十条（节选）　在居民居住区内排放污染物的单位，应当到环保部门申请领取排污许可证并按照排污许可证的规定排放污染物。
并列行为核对
-/
def check_bc0254bd9d34_10 : Rule := ⟨"在居民居住区内排放污染物的单位，", "到环保部门申请领取排污许可证", .none, "按照排污许可证的规定排放污染物"⟩
theorem rule_bc0254bd9d34_10 (e : Evidence) :
    review check_bc0254bd9d34_10 e = .met ↔ fulfilled check_bc0254bd9d34_10 e :=
  met_iff check_bc0254bd9d34_10 e
example : tests check_bc0254bd9d34_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第九条（节选）　市、区、县（市）人民政府在制定公共政策时，对涉及妇女权益的重大问题，应当听取妇女联合会的意见，并公开征求各界妇女意见。
并列行为核对
-/
def check_7cb2c352e524_9 : Rule := ⟨"市、区、县（市）人民政府在制定公共政策时，对涉及妇女权益的重大问题，", "听取妇女联合会的意见", .none, "公开征求各界妇女意见"⟩
theorem rule_7cb2c352e524_9 (e : Evidence) :
    review check_7cb2c352e524_9 e = .met ↔ fulfilled check_7cb2c352e524_9 e :=
  met_iff check_7cb2c352e524_9 e
example : tests check_7cb2c352e524_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第三十九条（节选）　评价结果应当向社会公开，并按照有关规定将信用信息纳入公共信用信息管理系统。
并列行为核对
-/
def check_cde91cab2cd8_39 : Rule := ⟨"评价结果", "向社会公开", .none, "按照有关规定将信用信息纳入公共信用信息管理系统"⟩
theorem rule_cde91cab2cd8_39 (e : Evidence) :
    review check_cde91cab2cd8_39 e = .met ↔ fulfilled check_cde91cab2cd8_39 e :=
  met_iff check_cde91cab2cd8_39 e
example : tests check_cde91cab2cd8_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第二十七条（节选）　中介服务委托方应当依法委托具有相应资质的中介服务机构承担中介服务业务，并签订书面委托合同。
并列行为核对
-/
def check_8b7cb6ae18ec_27 : Rule := ⟨"中介服务委托方", "依法委托具有相应资质的中介服务机构承担中介服务业务", .none, "签订书面委托合同"⟩
theorem rule_8b7cb6ae18ec_27 (e : Evidence) :
    review check_8b7cb6ae18ec_27 e = .met ↔ fulfilled check_8b7cb6ae18ec_27 e :=
  met_iff check_8b7cb6ae18ec_27 e
example : tests check_8b7cb6ae18ec_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第十七条（节选）　房地产经纪机构应当通过房地产经纪网上管理和服务平台进行房源核验，实地查勘委托交易房屋的自然状况、周边基础设施状况，并编制房屋状况说明书。
并列行为核对
-/
def check_149080b38a14_17 : Rule := ⟨"房地产经纪机构", "通过房地产经纪网上管理和服务平台进行房源核验，实地查勘委托交易房屋的自然状况、周边基础设施状况", .none, "编制房屋状况说明书"⟩
theorem rule_149080b38a14_17 (e : Evidence) :
    review check_149080b38a14_17 e = .met ↔ fulfilled check_149080b38a14_17 e :=
  met_iff check_149080b38a14_17 e
example : tests check_149080b38a14_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十一条（节选）　房屋安全鉴定机构应当按照法律、法规和技术规范对房屋进行安全鉴定并对出具的鉴定报告、检测数据的客观性、真实性和准确性负责，
并列行为核对
-/
def check_5c720787244a_21 : Rule := ⟨"房屋安全鉴定机构", "按照法律、法规和技术规范对房屋进行安全鉴定", .none, "对出具的鉴定报告、检测数据的客观性、真实性和准确性负责"⟩
theorem rule_5c720787244a_21 (e : Evidence) :
    review check_5c720787244a_21 e = .met ↔ fulfilled check_5c720787244a_21 e :=
  met_iff check_5c720787244a_21 e
example : tests check_5c720787244a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二十二条（节选）　市住房和城乡建设主管部门应当将房屋安全鉴定机构备案名录定期向社会公布，并建立完善信用评价体系，
并列行为核对
-/
def check_5c720787244a_22 : Rule := ⟨"市住房和城乡建设主管部门", "将房屋安全鉴定机构备案名录定期向社会公布", .none, "建立完善信用评价体系"⟩
theorem rule_5c720787244a_22 (e : Evidence) :
    review check_5c720787244a_22 e = .met ↔ fulfilled check_5c720787244a_22 e :=
  met_iff check_5c720787244a_22 e
example : tests check_5c720787244a_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第十条（节选）　技术交易当事人进行技术交易活动，应当依照《中华人民共和国合同法》的规定订立技术合同，统一使用黑龙江省地方税务局监制的《黑龙江省其他经营发票》，并按照国家和省有关规定享受技术交易方面的优惠待遇。
并列行为核对
-/
def check_4bb0702fabce_10 : Rule := ⟨"技术交易当事人进行技术交易活动，", "依照《中华人民共和国合同法》的规定订立技术合同，统一使用黑龙江省地方税务局监制的《黑龙江省其他经营发票》", .none, "按照国家和省有关规定享受技术交易方面的优惠待遇"⟩
theorem rule_4bb0702fabce_10 (e : Evidence) :
    review check_4bb0702fabce_10 e = .met ↔ fulfilled check_4bb0702fabce_10 e :=
  met_iff check_4bb0702fabce_10 e
example : tests check_4bb0702fabce_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第七条（节选）　生态环境等有关部门应当公布举报电话，及时调查处理举报案件，并将处理情况反馈实名举报人。
并列行为核对
-/
def check_56d712278cb2_7 : Rule := ⟨"生态环境等有关部门", "公布举报电话，及时调查处理举报案件", .none, "将处理情况反馈实名举报人"⟩
theorem rule_56d712278cb2_7 (e : Evidence) :
    review check_56d712278cb2_7 e = .met ↔ fulfilled check_56d712278cb2_7 e :=
  met_iff check_56d712278cb2_7 e
example : tests check_56d712278cb2_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第二十七条（节选）　委托物业服务企业管理的电梯，电梯费中包含综合保险费的，物业服务企业应当投保电梯安全责任保险，并将投保的相关情况进行公示。
并列行为核对
-/
def check_7772e4cc1411_27 : Rule := ⟨"委托物业服务企业管理的电梯，电梯费中包含综合保险费的，物业服务企业", "投保电梯安全责任保险", .none, "将投保的相关情况进行公示"⟩
theorem rule_7772e4cc1411_27 (e : Evidence) :
    review check_7772e4cc1411_27 e = .met ↔ fulfilled check_7772e4cc1411_27 e :=
  met_iff check_7772e4cc1411_27 e
example : tests check_7772e4cc1411_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第十九条（节选）　强制拆除决定作出后，防控查处机关应当依法送达，并在违法建设所在地显著位置、本级人民政府官方网站发布强制拆除公告，
并列行为核对
-/
def check_348b32b5451e_19 : Rule := ⟨"强制拆除决定作出后，防控查处机关", "依法送达", .none, "在违法建设所在地显著位置、本级人民政府官方网站发布强制拆除公告"⟩
theorem rule_348b32b5451e_19 (e : Evidence) :
    review check_348b32b5451e_19 e = .met ↔ fulfilled check_348b32b5451e_19 e :=
  met_iff check_348b32b5451e_19 e
example : tests check_348b32b5451e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第十八条（节选）　雷电灾害应急响应启动后，市、区县（市）气象主管机构所属气象台站应当加强雷电灾害监测，及时更新预警信息并通报市、区县（市）人民政府及其有关主管部门。
并列行为核对
-/
def check_3f0691cf53a6_18 : Rule := ⟨"雷电灾害应急响应启动后，市、区县（市）气象主管机构所属气象台站", "加强雷电灾害监测，及时更新预警信息", .none, "通报市、区县（市）人民政府及其有关主管部门"⟩
theorem rule_3f0691cf53a6_18 (e : Evidence) :
    review check_3f0691cf53a6_18 e = .met ↔ fulfilled check_3f0691cf53a6_18 e :=
  met_iff check_3f0691cf53a6_18 e
example : tests check_3f0691cf53a6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
