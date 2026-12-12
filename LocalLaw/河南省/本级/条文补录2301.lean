import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第九条（节选）　依法需要申请的集会、游行、示威，其负责人必须持本人居民身份证或其他有效身份证明，在举行日期的五日前向主管机关递交书面申请，并填写有关申请表格，
并列行为核对
-/
def check_8fdd60fcc0de_9 : Rule := ⟨"依法需要申请的集会、游行、示威，其负责人", "持本人居民身份证或其他有效身份证明，在举行日期的五日前向主管机关递交书面申请", .none, "填写有关申请表格"⟩
theorem rule_8fdd60fcc0de_9 (e : Evidence) :
    review check_8fdd60fcc0de_9 e = .met ↔ fulfilled check_8fdd60fcc0de_9 e :=
  met_iff check_8fdd60fcc0de_9 e
example : tests check_8fdd60fcc0de_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十条（节选）　机关、团体、企业、事业单位每年应当将本单位参加义务植树的人数如实上报当地县级绿化委员会办公室，并按照绿化委员会的安排组织本单位人员参加义务植树劳动。
并列行为核对
-/
def check_cc9f9c34a959_10 : Rule := ⟨"机关、团体、企业、事业单位每年", "将本单位参加义务植树的人数如实上报当地县级绿化委员会办公室", .none, "按照绿化委员会的安排组织本单位人员参加义务植树劳动"⟩
theorem rule_cc9f9c34a959_10 (e : Evidence) :
    review check_cc9f9c34a959_10 e = .met ↔ fulfilled check_cc9f9c34a959_10 e :=
  met_iff check_cc9f9c34a959_10 e
example : tests check_cc9f9c34a959_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第四条（节选）　主席团在乡镇人民代表大会闭会期间的工作，应当向本级人民代表大会报告，并接受上级人大常委会的指导。
并列行为核对
-/
def check_5e05bcc8fbce_4 : Rule := ⟨"主席团在乡镇人民代表大会闭会期间的工作，", "向本级人民代表大会报告", .none, "接受上级人大常委会的指导"⟩
theorem rule_5e05bcc8fbce_4 (e : Evidence) :
    review check_5e05bcc8fbce_4 e = .met ↔ fulfilled check_5e05bcc8fbce_4 e :=
  met_iff check_5e05bcc8fbce_4 e
example : tests check_5e05bcc8fbce_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第十条（节选）　已有的有碍景观的建筑物、构筑物，当地人民政府应当责令限期整改或拆除，并依法给予补偿，
并列依据核对
-/
def check_9d14d090eaf7_10 : Rule := ⟨"已有的有碍景观的建筑物、构筑物，当地人民政府", "责令限期整改或拆除", .legalBasis "依法", "给予补偿"⟩
theorem rule_9d14d090eaf7_10 (e : Evidence) :
    review check_9d14d090eaf7_10 e = .met ↔ fulfilled check_9d14d090eaf7_10 e :=
  met_iff check_9d14d090eaf7_10 e
example : tests check_9d14d090eaf7_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第二十六条（节选）　进入云台山景区的机动车辆，应当按照指定线路行驶，并在规定地点停放。
并列行为核对
-/
def check_9d14d090eaf7_26 : Rule := ⟨"进入云台山景区的机动车辆，", "按照指定线路行驶", .none, "在规定地点停放"⟩
theorem rule_9d14d090eaf7_26 (e : Evidence) :
    review check_9d14d090eaf7_26 e = .met ↔ fulfilled check_9d14d090eaf7_26 e :=
  met_iff check_9d14d090eaf7_26 e
example : tests check_9d14d090eaf7_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第二十一条（节选）　承办单位答复代表建议、批评和意见，应当按照统一格式行文，经单位主要负责人签发后答复代表，同时报送省人大常委会代表工作机构，并将答复意见及时上传代表建议、批评和意见网上处理系统。
并列行为核对
-/
def check_399f28a2a29b_21 : Rule := ⟨"承办单位答复代表建议、批评和意见，", "按照统一格式行文，经单位主要负责人签发后答复代表，同时报送省人大常委会代表工作机构", .none, "将答复意见及时上传代表建议、批评和意见网上处理系统"⟩
theorem rule_399f28a2a29b_21 (e : Evidence) :
    review check_399f28a2a29b_21 e = .met ↔ fulfilled check_399f28a2a29b_21 e :=
  met_iff check_399f28a2a29b_21 e
example : tests check_399f28a2a29b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第六十四条（节选）　确需依法采取普遍停产停业等措施的，应当合理确定实施范围和期限，至少提前三日向社会公告并书面通知经营主体。
并列方式核对
-/
def check_691b26ad3739_64 : Rule := ⟨"确需依法采取普遍停产停业等措施的，", "合理确定实施范围和期限，至少提前三日向社会公告", .form "书面", "通知经营主体"⟩
theorem rule_691b26ad3739_64 (e : Evidence) :
    review check_691b26ad3739_64 e = .met ↔ fulfilled check_691b26ad3739_64 e :=
  met_iff check_691b26ad3739_64 e
example : tests check_691b26ad3739_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十条（节选）　供销合作社应当依法制定章程，并按照章程开展各项活动。
并列行为核对
-/
def check_c61d383ebe2d_10 : Rule := ⟨"供销合作社", "依法制定章程", .none, "按照章程开展各项活动"⟩
theorem rule_c61d383ebe2d_10 (e : Evidence) :
    review check_c61d383ebe2d_10 e = .met ↔ fulfilled check_c61d383ebe2d_10 e :=
  met_iff check_c61d383ebe2d_10 e
example : tests check_c61d383ebe2d_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第十二条（节选）　从事计算机信息系统工程的设计、施工、监理的单位，应当按照国家规定取得相应的资质，并在其资质等级范围内开展业务。
并列行为核对
-/
def check_87e005b3f4a7_12 : Rule := ⟨"从事计算机信息系统工程的设计、施工、监理的单位，", "按照国家规定取得相应的资质", .none, "在其资质等级范围内开展业务"⟩
theorem rule_87e005b3f4a7_12 (e : Evidence) :
    review check_87e005b3f4a7_12 e = .met ↔ fulfilled check_87e005b3f4a7_12 e :=
  met_iff check_87e005b3f4a7_12 e
example : tests check_87e005b3f4a7_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二十二条（节选）　市生态环境主管部门应当对南湾水库和汇入南湾水库的河流断面的水质状况进行动态监测，并定期向社会发布水环境状况的公报；
并列时效核对
-/
def check_396681e8ad0c_22 : Rule := ⟨"市生态环境主管部门", "对南湾水库和汇入南湾水库的河流断面的水质状况进行动态监测", .timing "定期", "向社会发布水环境状况的公报"⟩
theorem rule_396681e8ad0c_22 (e : Evidence) :
    review check_396681e8ad0c_22 e = .met ↔ fulfilled check_396681e8ad0c_22 e :=
  met_iff check_396681e8ad0c_22 e
example : tests check_396681e8ad0c_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二十五条（节选）　浉河区人民政府和南湾水库饮用水水源保护所涉及的乡（镇）人民政府以及南湾湖风景区管理委员会、鸡公山管理区管理委员会应当对汇水区域内居民的生活垃圾实行无害化处理，并逐步建设生活污水和工业废水集中处理设施。
并列行为核对
-/
def check_396681e8ad0c_25 : Rule := ⟨"浉河区人民政府和南湾水库饮用水水源保护所涉及的乡（镇）人民政府以及南湾湖风景区管理委员会、鸡公山管理区管理委员会", "对汇水区域内居民的生活垃圾实行无害化处理", .none, "逐步建设生活污水和工业废水集中处理设施"⟩
theorem rule_396681e8ad0c_25 (e : Evidence) :
    review check_396681e8ad0c_25 e = .met ↔ fulfilled check_396681e8ad0c_25 e :=
  met_iff check_396681e8ad0c_25 e
example : tests check_396681e8ad0c_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十一条（节选）　利用商业、办公、工业、仓储存量房屋以及社区用房等举办养老机构的，按照国家规定享受有关优惠政策，有关部门应当简化程序，及时办理相关手续,并加强监督管理。
并列行为核对
-/
def check_6c7ad6bbc85f_21 : Rule := ⟨"利用商业、办公、工业、仓储存量房屋以及社区用房等举办养老机构的，按照国家规定享受有关优惠政策，有关部门", "简化程序，及时办理相关手续,", .none, "加强监督管理"⟩
theorem rule_6c7ad6bbc85f_21 (e : Evidence) :
    review check_6c7ad6bbc85f_21 e = .met ↔ fulfilled check_6c7ad6bbc85f_21 e :=
  met_iff check_6c7ad6bbc85f_21 e
example : tests check_6c7ad6bbc85f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第七十三条（节选）　县级以上人民政府应当加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露，并将信用信息作为享受扶持保障政策的参考依据；
并列行为核对
-/
def check_6c7ad6bbc85f_73 : Rule := ⟨"县级以上人民政府", "加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露", .none, "将信用信息作为享受扶持保障政策的参考依据"⟩
theorem rule_6c7ad6bbc85f_73 (e : Evidence) :
    review check_6c7ad6bbc85f_73 e = .met ↔ fulfilled check_6c7ad6bbc85f_73 e :=
  met_iff check_6c7ad6bbc85f_73 e
example : tests check_6c7ad6bbc85f_73 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第七条（节选）　省农业机械行政主管部门应当会同省财政、发展改革部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布省人民政府支持推广的先进适用的农业机械产品目录，并定期调整。
并列时效核对
-/
def check_479d8f8e07ee_7 : Rule := ⟨"省农业机械行政主管部门", "会同省财政、发展改革部门，根据促进农业结构调整、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布省人民政府支持推广的先进适用的农业机械产品目录", .timing "定期", "调整"⟩
theorem rule_479d8f8e07ee_7 (e : Evidence) :
    review check_479d8f8e07ee_7 e = .met ↔ fulfilled check_479d8f8e07ee_7 e :=
  met_iff check_479d8f8e07ee_7 e
example : tests check_479d8f8e07ee_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1fd1f31c7
原文节选
第十四条（节选）　农业机械生产者、销售者应当对其生产、销售的农业机械产品质量负责，并按照国家有关规定提供售后服务。
并列行为核对
-/
def check_479d8f8e07ee_14 : Rule := ⟨"农业机械生产者、销售者", "对其生产、销售的农业机械产品质量负责", .none, "按照国家有关规定提供售后服务"⟩
theorem rule_479d8f8e07ee_14 (e : Evidence) :
    review check_479d8f8e07ee_14 e = .met ↔ fulfilled check_479d8f8e07ee_14 e :=
  met_iff check_479d8f8e07ee_14 e
example : tests check_479d8f8e07ee_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第三十二条（节选）　各级人民政府安排的农村公路建设、养护财政性资金应当按照财政预算管理程序加强管理，并按照国库支付制度及时拨付。
并列行为核对
-/
def check_9104310cc12f_32 : Rule := ⟨"各级人民政府安排的农村公路建设、养护财政性资金", "按照财政预算管理程序加强管理", .none, "按照国库支付制度及时拨付"⟩
theorem rule_9104310cc12f_32 (e : Evidence) :
    review check_9104310cc12f_32 e = .met ↔ fulfilled check_9104310cc12f_32 e :=
  met_iff check_9104310cc12f_32 e
example : tests check_9104310cc12f_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第十二条（节选）　劳动保障行政部门执行劳动保障监察公务，应当由两名以上劳动保障监察人员共同进行，佩戴执法标志，出示执法证件，并告知被检查单位监察的内容、要求和法律、法规依据。
并列行为核对
-/
def check_693524add130_12 : Rule := ⟨"劳动保障行政部门执行劳动保障监察公务，", "由两名以上劳动保障监察人员共同进行，佩戴执法标志，出示执法证件", .none, "告知被检查单位监察的内容、要求和法律、法规依据"⟩
theorem rule_693524add130_12 (e : Evidence) :
    review check_693524add130_12 e = .met ↔ fulfilled check_693524add130_12 e :=
  met_iff check_693524add130_12 e
example : tests check_693524add130_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第三十三条（节选）　排放水污染物的企业事业单位和其他生产经营者，应当严格执行水污染物排放标准，配套建设与其排放量相适应的治理设施，并保证正常运行。
并列行为核对
-/
def check_8c4887704ab6_33 : Rule := ⟨"排放水污染物的企业事业单位和其他生产经营者，", "严格执行水污染物排放标准，配套建设与其排放量相适应的治理设施", .none, "保证正常运行"⟩
theorem rule_8c4887704ab6_33 (e : Evidence) :
    review check_8c4887704ab6_33 e = .met ↔ fulfilled check_8c4887704ab6_33 e :=
  met_iff check_8c4887704ab6_33 e
example : tests check_8c4887704ab6_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第九条（节选）　发展规划草案提请县级以上人民代表大会审查批准的前一年，县级以上人民代表大会常务委员会应当围绕发展规划编制工作开展专题调研，听取调研工作情况的报告，并将调研报告转交本级人民政府。
并列行为核对
-/
def check_d8803f276de1_9 : Rule := ⟨"发展规划草案提请县级以上人民代表大会审查批准的前一年，县级以上人民代表大会常务委员会", "围绕发展规划编制工作开展专题调研，听取调研工作情况的报告", .none, "将调研报告转交本级人民政府"⟩
theorem rule_d8803f276de1_9 (e : Evidence) :
    review check_d8803f276de1_9 e = .met ↔ fulfilled check_d8803f276de1_9 e :=
  met_iff check_d8803f276de1_9 e
example : tests check_d8803f276de1_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第十二条（节选）　建设产生、贮存、利用、处置固体废物的项目，应当依法进行环境影响评价，并遵守国家有关建设项目环境保护管理的规定。
并列行为核对
-/
def check_044d9136fc0b_12 : Rule := ⟨"建设产生、贮存、利用、处置固体废物的项目，", "依法进行环境影响评价", .none, "遵守国家有关建设项目环境保护管理的规定"⟩
theorem rule_044d9136fc0b_12 (e : Evidence) :
    review check_044d9136fc0b_12 e = .met ↔ fulfilled check_044d9136fc0b_12 e :=
  met_iff check_044d9136fc0b_12 e
example : tests check_044d9136fc0b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第四十六条（节选）　装饰装修建筑垃圾的堆放点设置应当方便居民生活，并采取围挡、装袋、覆盖等防治污染的措施。
并列行为核对
-/
def check_044d9136fc0b_46 : Rule := ⟨"装饰装修建筑垃圾的堆放点设置", "方便居民生活", .none, "采取围挡、装袋、覆盖等防治污染的措施"⟩
theorem rule_044d9136fc0b_46 (e : Evidence) :
    review check_044d9136fc0b_46 e = .met ↔ fulfilled check_044d9136fc0b_46 e :=
  met_iff check_044d9136fc0b_46 e
example : tests check_044d9136fc0b_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第十五条（节选）　立法规划、立法计划应当印发有关单位和常务委员会组成人员，并向社会公布。
并列公开核对
-/
def check_8f72b9c1c125_15 : Rule := ⟨"立法规划、立法计划", "印发有关单位和常务委员会组成人员", .audience "向社会", "公布"⟩
theorem rule_8f72b9c1c125_15 (e : Evidence) :
    review check_8f72b9c1c125_15 e = .met ↔ fulfilled check_8f72b9c1c125_15 e :=
  met_iff check_8f72b9c1c125_15 e
example : tests check_8f72b9c1c125_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_8f72b9c1c125_20 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_8f72b9c1c125_20 (e : Evidence) :
    review check_8f72b9c1c125_20 e = .met ↔ fulfilled check_8f72b9c1c125_20 e :=
  met_iff check_8f72b9c1c125_20 e
example : tests check_8f72b9c1c125_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十三条（节选）　省人民代表大会常务委员会会议审议报请批准的地方性法规时，报请批准该地方性法规的设区的市的人民代表大会常务委员会应当作说明，并派人听取意见，
并列行为核对
-/
def check_8f72b9c1c125_73 : Rule := ⟨"省人民代表大会常务委员会会议审议报请批准的地方性法规时，报请批准该地方性法规的设区的市的人民代表大会常务委员会", "作说明", .none, "派人听取意见"⟩
theorem rule_8f72b9c1c125_73 (e : Evidence) :
    review check_8f72b9c1c125_73 e = .met ↔ fulfilled check_8f72b9c1c125_73 e :=
  met_iff check_8f72b9c1c125_73 e
example : tests check_8f72b9c1c125_73 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十四条（节选）　开采地下水、地热水、矿泉水资源的单位，应当依法经过批准，并按照有关技术规范开展水位、水质、水量、水温动态监测，
并列行为核对
-/
def check_c9dd69faef50_14 : Rule := ⟨"开采地下水、地热水、矿泉水资源的单位，", "依法经过批准", .none, "按照有关技术规范开展水位、水质、水量、水温动态监测"⟩
theorem rule_c9dd69faef50_14 (e : Evidence) :
    review check_c9dd69faef50_14 e = .met ↔ fulfilled check_c9dd69faef50_14 e :=
  met_iff check_c9dd69faef50_14 e
example : tests check_c9dd69faef50_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第九条（节选）　易发生内涝的城镇，还应当按照安全、系统、高效、生态的原则编制城镇内涝防治专项规划，并纳入本行政区域的城镇排水与污水处理规划。
并列行为核对
-/
def check_3cca5c803ff5_9 : Rule := ⟨"易发生内涝的城镇，还", "按照安全、系统、高效、生态的原则编制城镇内涝防治专项规划", .none, "纳入本行政区域的城镇排水与污水处理规划"⟩
theorem rule_3cca5c803ff5_9 (e : Evidence) :
    review check_3cca5c803ff5_9 e = .met ↔ fulfilled check_3cca5c803ff5_9 e :=
  met_iff check_3cca5c803ff5_9 e
example : tests check_3cca5c803ff5_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十七条（节选）　县级以上人民政府城镇排水与污水处理主管部门委托的排水监测机构，应当对排水户排放污水的水质和水量进行如实监测，并建立排水监测档案。
并列行为核对
-/
def check_3cca5c803ff5_17 : Rule := ⟨"县级以上人民政府城镇排水与污水处理主管部门委托的排水监测机构，", "对排水户排放污水的水质和水量进行如实监测", .none, "建立排水监测档案"⟩
theorem rule_3cca5c803ff5_17 (e : Evidence) :
    review check_3cca5c803ff5_17 e = .met ↔ fulfilled check_3cca5c803ff5_17 e :=
  met_iff check_3cca5c803ff5_17 e
example : tests check_3cca5c803ff5_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十三条（节选）　城镇污水处理设施维护运营单位应当保证出水水质符合国家和地方规定的排放标准，按照国家有关规定检测进出水水质并向市、县级人民政府城镇排水与污水处理主管部门和生态环境主管部门报送进出水水质和水量、主要污染物削减量等信息，
并列行为核对
-/
def check_3cca5c803ff5_33 : Rule := ⟨"城镇污水处理设施维护运营单位", "保证出水水质符合国家和地方规定的排放标准，按照国家有关规定检测进出水水质", .none, "向市、县级人民政府城镇排水与污水处理主管部门和生态环境主管部门报送进出水水质和水量、主要污染物削减量等信息"⟩
theorem rule_3cca5c803ff5_33 (e : Evidence) :
    review check_3cca5c803ff5_33 e = .met ↔ fulfilled check_3cca5c803ff5_33 e :=
  met_iff check_3cca5c803ff5_33 e
example : tests check_3cca5c803ff5_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十二条（节选）　乡级人民政府应当登记造册，建立档案，并报县级人民政府土地行政主管部门备案；
并列行为核对
-/
def check_f35c2731f1ab_12 : Rule := ⟨"乡级人民政府", "登记造册，建立档案", .none, "报县级人民政府土地行政主管部门备案"⟩
theorem rule_f35c2731f1ab_12 (e : Evidence) :
    review check_f35c2731f1ab_12 e = .met ↔ fulfilled check_f35c2731f1ab_12 e :=
  met_iff check_f35c2731f1ab_12 e
example : tests check_f35c2731f1ab_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十九条（节选）　生态环境监测机构、实行排污许可管理和其他负有法定监测义务的企业事业单位、其他生产经营者及其负责人应当对监测数据的真实性、准确性和完整性负责，并承担相应法律责任。
并列行为核对
-/
def check_770015c23e98_19 : Rule := ⟨"生态环境监测机构、实行排污许可管理和其他负有法定监测义务的企业事业单位、其他生产经营者及其负责人", "对监测数据的真实性、准确性和完整性负责", .none, "承担相应法律责任"⟩
theorem rule_770015c23e98_19 (e : Evidence) :
    review check_770015c23e98_19 e = .met ↔ fulfilled check_770015c23e98_19 e :=
  met_iff check_770015c23e98_19 e
example : tests check_770015c23e98_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十二条（节选）　省人民政府应当依法划定并公布安阳殷墟保护范围；
并列行为核对
-/
def check_76fb7f13717f_12 : Rule := ⟨"省人民政府", "依法划定", .none, "公布安阳殷墟保护范围"⟩
theorem rule_76fb7f13717f_12 (e : Evidence) :
    review check_76fb7f13717f_12 e = .met ↔ fulfilled check_76fb7f13717f_12 e :=
  met_iff check_76fb7f13717f_12 e
example : tests check_76fb7f13717f_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十五条（节选）　不属于本部门职责的，应当移送其他有关部门并记录备案，
并列行为核对
-/
def check_76fb7f13717f_25 : Rule := ⟨"不属于本部门职责的，", "移送其他有关部门", .none, "记录备案"⟩
theorem rule_76fb7f13717f_25 (e : Evidence) :
    review check_76fb7f13717f_25 e = .met ↔ fulfilled check_76fb7f13717f_25 e :=
  met_iff check_76fb7f13717f_25 e
example : tests check_76fb7f13717f_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第四条（节选）　台湾同胞投资者必须遵守国家的法律、法规，并接受当地人民政府的依法监督。
并列行为核对
-/
def check_2ff30bc3e53e_4 : Rule := ⟨"台湾同胞投资者", "遵守国家的法律、法规", .none, "接受当地人民政府的依法监督"⟩
theorem rule_2ff30bc3e53e_4 (e : Evidence) :
    review check_2ff30bc3e53e_4 e = .met ↔ fulfilled check_2ff30bc3e53e_4 e :=
  met_iff check_2ff30bc3e53e_4 e
example : tests check_2ff30bc3e53e_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第四十四条（节选）　采用货币补偿方式的，应当评估宅基地和住宅的价值，一并作出补偿。
并列行为核对
-/
def check_c587b7d92cc5_44 : Rule := ⟨"采用货币补偿方式的，", "评估宅基地和住宅的价值，一", .none, "作出补偿"⟩
theorem rule_c587b7d92cc5_44 (e : Evidence) :
    review check_c587b7d92cc5_44 e = .met ↔ fulfilled check_c587b7d92cc5_44 e :=
  met_iff check_c587b7d92cc5_44 e
example : tests check_c587b7d92cc5_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第六十七条（节选）　省辖市的区人民政府及街道办事处对本辖区内的违法建设行为应当予以制止，并配合城乡规划主管部门、市人民政府确定的有关执法部门予以处理。
并列行为核对
-/
def check_dfa23be1148e_67 : Rule := ⟨"省辖市的区人民政府及街道办事处对本辖区内的违法建设行为", "予以制止", .none, "配合城乡规划主管部门、市人民政府确定的有关执法部门予以处理"⟩
theorem rule_dfa23be1148e_67 (e : Evidence) :
    review check_dfa23be1148e_67 e = .met ↔ fulfilled check_dfa23be1148e_67 e :=
  met_iff check_dfa23be1148e_67 e
example : tests check_dfa23be1148e_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第十九条（节选）　各级人民政府应当采取措施，保证落实《中华人民共和国教师法》规定的教师工资待遇，使国家支付工资的教师的平均工资水平不低于或高于当地国家公务员的平均工资水平，并逐步提高；
并列行为核对
-/
def check_4b1068a9293d_19 : Rule := ⟨"各级人民政府", "采取措施，保证落实《中华人民共和国教师法》规定的教师工资待遇，使国家支付工资的教师的平均工资水平不低于或高于当地国家公务员的平均工资水平", .none, "逐步提高"⟩
theorem rule_4b1068a9293d_19 (e : Evidence) :
    review check_4b1068a9293d_19 e = .met ↔ fulfilled check_4b1068a9293d_19 e :=
  met_iff check_4b1068a9293d_19 e
example : tests check_4b1068a9293d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十九条（节选）　平原造林应当统一规划，并按照规划营造农田防护林、防风固沙林，
并列行为核对
-/
def check_e22dfacb51db_29 : Rule := ⟨"平原造林", "统一规划", .none, "按照规划营造农田防护林、防风固沙林"⟩
theorem rule_e22dfacb51db_29 (e : Evidence) :
    review check_e22dfacb51db_29 e = .met ↔ fulfilled check_e22dfacb51db_29 e :=
  met_iff check_e22dfacb51db_29 e
example : tests check_e22dfacb51db_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十一条（节选）　对残疾职工作出辞退、除名等决定，应当征求其所在单位工会的意见，并告知当地残疾人联合会。
并列行为核对
-/
def check_69a281abd2c7_31 : Rule := ⟨"对残疾职工作出辞退、除名等决定，", "征求其所在单位工会的意见", .none, "告知当地残疾人联合会"⟩
theorem rule_69a281abd2c7_31 (e : Evidence) :
    review check_69a281abd2c7_31 e = .met ↔ fulfilled check_69a281abd2c7_31 e :=
  met_iff check_69a281abd2c7_31 e
example : tests check_69a281abd2c7_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第三十八条（节选）　公共交通工具应当配置无障碍设备，并标明残疾人专用座椅，
并列行为核对
-/
def check_69a281abd2c7_38 : Rule := ⟨"公共交通工具", "配置无障碍设备", .none, "标明残疾人专用座椅"⟩
theorem rule_69a281abd2c7_38 (e : Evidence) :
    review check_69a281abd2c7_38 e = .met ↔ fulfilled check_69a281abd2c7_38 e :=
  met_iff check_69a281abd2c7_38 e
example : tests check_69a281abd2c7_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十六条（节选）　不能综合利用，确需废弃的，应当堆放在水土保持方案确定的专门存放地，并采取措施保证不产生新的危害。
并列行为核对
-/
def check_2b68b592b27e_26 : Rule := ⟨"不能综合利用，确需废弃的，", "堆放在水土保持方案确定的专门存放地", .none, "采取措施保证不产生新的危害"⟩
theorem rule_2b68b592b27e_26 (e : Evidence) :
    review check_2b68b592b27e_26 e = .met ↔ fulfilled check_2b68b592b27e_26 e :=
  met_iff check_2b68b592b27e_26 e
example : tests check_2b68b592b27e_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第十四条（节选）　在河道、水库管理范围内采砂，应当报有管辖权的水行政主管部门批准，并按照批准的范围、作业方式等要求开采。
并列行为核对
-/
def check_2c856d295ec0_14 : Rule := ⟨"在河道、水库管理范围内采砂，", "报有管辖权的水行政主管部门批准", .none, "按照批准的范围、作业方式等要求开采"⟩
theorem rule_2c856d295ec0_14 (e : Evidence) :
    review check_2c856d295ec0_14 e = .met ↔ fulfilled check_2c856d295ec0_14 e :=
  met_iff check_2c856d295ec0_14 e
example : tests check_2c856d295ec0_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十条（节选）　上级地质矿产管理部门，接到采矿登记申请后，应当了解申请的矿区范围内的探矿权、采矿权的设置情况，并征求下级地质矿产管理部门的意见。
并列行为核对
-/
def check_82a48a07c49f_30 : Rule := ⟨"上级地质矿产管理部门，接到采矿登记申请后，", "了解申请的矿区范围内的探矿权、采矿权的设置情况", .none, "征求下级地质矿产管理部门的意见"⟩
theorem rule_82a48a07c49f_30 (e : Evidence) :
    review check_82a48a07c49f_30 e = .met ↔ fulfilled check_82a48a07c49f_30 e :=
  met_iff check_82a48a07c49f_30 e
example : tests check_82a48a07c49f_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十五条（节选）　工会应当根据经费独立原则，依法在银行开设独立账户，按照有关规定上缴和使用经费，并接受监督。
并列行为核对
-/
def check_7ed7c9915be5_35 : Rule := ⟨"工会", "根据经费独立原则，依法在银行开设独立账户，按照有关规定上缴和使用经费", .none, "接受监督"⟩
theorem rule_7ed7c9915be5_35 (e : Evidence) :
    review check_7ed7c9915be5_35 e = .met ↔ fulfilled check_7ed7c9915be5_35 e :=
  met_iff check_7ed7c9915be5_35 e
example : tests check_7ed7c9915be5_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第二十条（节选）　使用广播电视专用频率和频道，应当由广播电视行政部门指配，按规定领取广播电视频率、频道执照，并按照核准的内容发射、转播广播电视节目。
并列行为核对
-/
def check_ea0cb3dc4372_20 : Rule := ⟨"使用广播电视专用频率和频道，", "由广播电视行政部门指配，按规定领取广播电视频率、频道执照", .none, "按照核准的内容发射、转播广播电视节目"⟩
theorem rule_ea0cb3dc4372_20 (e : Evidence) :
    review check_ea0cb3dc4372_20 e = .met ↔ fulfilled check_ea0cb3dc4372_20 e :=
  met_iff check_ea0cb3dc4372_20 e
example : tests check_ea0cb3dc4372_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第十九条（节选）　接受委托的社会中介机构应当向审计机关出具审计结果，并对审计结果的真实性、完整性负责。
并列行为核对
-/
def check_53c7c4463d2e_19 : Rule := ⟨"接受委托的社会中介机构", "向审计机关出具审计结果", .none, "对审计结果的真实性、完整性负责"⟩
theorem rule_53c7c4463d2e_19 (e : Evidence) :
    review check_53c7c4463d2e_19 e = .met ↔ fulfilled check_53c7c4463d2e_19 e :=
  met_iff check_53c7c4463d2e_19 e
example : tests check_53c7c4463d2e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十九条（节选）　国库、财政专户和财政汇缴结算账户的开设银行，应当按照规定及时收纳、清算、划转政府非税收入，向同级财政部门和征收单位提供政府非税收入收缴信息，并接受财政、审计和银行监管部门的监督。
并列行为核对
-/
def check_f9862573d194_19 : Rule := ⟨"国库、财政专户和财政汇缴结算账户的开设银行，", "按照规定及时收纳、清算、划转政府非税收入，向同级财政部门和征收单位提供政府非税收入收缴信息", .none, "接受财政、审计和银行监管部门的监督"⟩
theorem rule_f9862573d194_19 (e : Evidence) :
    review check_f9862573d194_19 e = .met ↔ fulfilled check_f9862573d194_19 e :=
  met_iff check_f9862573d194_19 e
example : tests check_f9862573d194_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十六条（节选）　潞简王墓保护、维修经费和资金应当严格管理，专款专用，并接受财政、审计部门的监督。
并列行为核对
-/
def check_380f58847a3a_16 : Rule := ⟨"潞简王墓保护、维修经费和资金", "严格管理，专款专用", .none, "接受财政、审计部门的监督"⟩
theorem rule_380f58847a3a_16 (e : Evidence) :
    review check_380f58847a3a_16 e = .met ↔ fulfilled check_380f58847a3a_16 e :=
  met_iff check_380f58847a3a_16 e
example : tests check_380f58847a3a_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十八条（节选）　旅行社应当租用具有合法资质的客运车、船，并签订合同。
并列行为核对
-/
def check_3a12a0ee0679_78 : Rule := ⟨"旅行社", "租用具有合法资质的客运车、船", .none, "签订合同"⟩
theorem rule_3a12a0ee0679_78 (e : Evidence) :
    review check_3a12a0ee0679_78 e = .met ↔ fulfilled check_3a12a0ee0679_78 e :=
  met_iff check_3a12a0ee0679_78 e
example : tests check_3a12a0ee0679_78 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第二十条（节选）　各级机关应当充分利用机关内部场所和电视电话、网络视频等方式举办会议和活动，并按照国家和本省有关规定，
并列行为核对
-/
def check_adac27b83a11_20 : Rule := ⟨"各级机关", "充分利用机关内部场所和电视电话、网络视频等方式举办会议和活动", .none, "按照国家和本省有关规定"⟩
theorem rule_adac27b83a11_20 (e : Evidence) :
    review check_adac27b83a11_20 e = .met ↔ fulfilled check_adac27b83a11_20 e :=
  met_iff check_adac27b83a11_20 e
example : tests check_adac27b83a11_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第二十六条（节选）　政策性职工住房分配应当统一政策标准，坚持公开、公平、透明、均衡的原则，并定期征求同级机关及其工作人员的意见建议。
并列时效核对
-/
def check_adac27b83a11_26 : Rule := ⟨"政策性职工住房分配", "统一政策标准，坚持公开、公平、透明、均衡的原则", .timing "定期", "征求同级机关及其工作人员的意见建议"⟩
theorem rule_adac27b83a11_26 (e : Evidence) :
    review check_adac27b83a11_26 e = .met ↔ fulfilled check_adac27b83a11_26 e :=
  met_iff check_adac27b83a11_26 e
example : tests check_adac27b83a11_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第二十五条（节选）　森林防火紧要期内，通过林区和在林区作业的各种机动车辆、机械等，应当安装防火装置，配备灭火器材，并采取其他有效措施，
并列行为核对
-/
def check_af5eaa2da33e_25 : Rule := ⟨"森林防火紧要期内，通过林区和在林区作业的各种机动车辆、机械等，", "安装防火装置，配备灭火器材", .none, "采取其他有效措施"⟩
theorem rule_af5eaa2da33e_25 (e : Evidence) :
    review check_af5eaa2da33e_25 e = .met ↔ fulfilled check_af5eaa2da33e_25 e :=
  met_iff check_af5eaa2da33e_25 e
example : tests check_af5eaa2da33e_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十四条（节选）　预备役人员的政治教育、国防教育和应付突发事件的教育，应当纳入教育计划，并保证人员、时间、内容的落实。
并列行为核对
-/
def check_94404d7f15c9_14 : Rule := ⟨"预备役人员的政治教育、国防教育和应付突发事件的教育，", "纳入教育计划", .none, "保证人员、时间、内容的落实"⟩
theorem rule_94404d7f15c9_14 (e : Evidence) :
    review check_94404d7f15c9_14 e = .met ↔ fulfilled check_94404d7f15c9_14 e :=
  met_iff check_94404d7f15c9_14 e
example : tests check_94404d7f15c9_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十条（节选）　民用航空管理机构和机场所在地人民政府，应当按照国家有关规定划定机场净空保护区域，并向社会公布。
并列公开核对
-/
def check_4f52c375c26f_10 : Rule := ⟨"民用航空管理机构和机场所在地人民政府，", "按照国家有关规定划定机场净空保护区域", .audience "向社会", "公布"⟩
theorem rule_4f52c375c26f_10 (e : Evidence) :
    review check_4f52c375c26f_10 e = .met ↔ fulfilled check_4f52c375c26f_10 e :=
  met_iff check_4f52c375c26f_10 e
example : tests check_4f52c375c26f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十五条（节选）　无线电管理部门应当会同民用航空管理机构、民航空管机构、机场管理机构，按照国家规定和技术标准，划定和调整机场电磁环境保护区域，并向社会公布。
并列公开核对
-/
def check_4f52c375c26f_15 : Rule := ⟨"无线电管理部门", "会同民用航空管理机构、民航空管机构、机场管理机构，按照国家规定和技术标准，划定和调整机场电磁环境保护区域", .audience "向社会", "公布"⟩
theorem rule_4f52c375c26f_15 (e : Evidence) :
    review check_4f52c375c26f_15 e = .met ↔ fulfilled check_4f52c375c26f_15 e :=
  met_iff check_4f52c375c26f_15 e
example : tests check_4f52c375c26f_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第十一条（节选）　现有探测资料不能满足需要、确需新建探测站（点）的，应当在投入运行后三个月内，将探测站（点）的地理位置、经纬度坐标、探测时段、探测要素、仪器设备、资料传输、存储方式和目的用途等相关信息报省气象主管机构备案，并在备案范围内进行探测。
并列行为核对
-/
def check_aa763e748043_11 : Rule := ⟨"现有探测资料不能满足需要、确需新建探测站（点）的，", "在投入运行后三个月内，将探测站（点）的地理位置、经纬度坐标、探测时段、探测要素、仪器设备、资料传输、存储方式和目的用途等相关信息报省气象主管机构备案", .none, "在备案范围内进行探测"⟩
theorem rule_aa763e748043_11 (e : Evidence) :
    review check_aa763e748043_11 e = .met ↔ fulfilled check_aa763e748043_11 e :=
  met_iff check_aa763e748043_11 e
example : tests check_aa763e748043_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十条（节选）　大型水库、重点中型水库和重要水利枢纽的建设单位应当设立水文测站，并纳入全省水文站网管理，
并列行为核对
-/
def check_458597ad7836_10 : Rule := ⟨"大型水库、重点中型水库和重要水利枢纽的建设单位", "设立水文测站", .none, "纳入全省水文站网管理"⟩
theorem rule_458597ad7836_10 (e : Evidence) :
    review check_458597ad7836_10 e = .met ↔ fulfilled check_458597ad7836_10 e :=
  met_iff check_458597ad7836_10 e
example : tests check_458597ad7836_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十八条（节选）　高速公路服务区、机场等相对封闭区域未接入城镇污水管网的，应当建设相应的污水处理设施，并保证污水设施正常运行，
并列行为核对
-/
def check_59572cad7cb7_48 : Rule := ⟨"高速公路服务区、机场等相对封闭区域未接入城镇污水管网的，", "建设相应的污水处理设施", .none, "保证污水设施正常运行"⟩
theorem rule_59572cad7cb7_48 (e : Evidence) :
    review check_59572cad7cb7_48 e = .met ↔ fulfilled check_59572cad7cb7_48 e :=
  met_iff check_59572cad7cb7_48 e
example : tests check_59572cad7cb7_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第三十三条（节选）　法律援助专项资金应当专款专用，并接受财政、审计部门的监督。
并列行为核对
-/
def check_72ee10df47e5_33 : Rule := ⟨"法律援助专项资金", "专款专用", .none, "接受财政、审计部门的监督"⟩
theorem rule_72ee10df47e5_33 (e : Evidence) :
    review check_72ee10df47e5_33 e = .met ↔ fulfilled check_72ee10df47e5_33 e :=
  met_iff check_72ee10df47e5_33 e
example : tests check_72ee10df47e5_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第十九条（节选）　造成衣物损坏、串色、染色、遗失的，经营者应当退还所收费用，并依法承担赔偿责任。
并列依据核对
-/
def check_c45a9b0f604d_19 : Rule := ⟨"造成衣物损坏、串色、染色、遗失的，经营者", "退还所收费用", .legalBasis "依法", "承担赔偿责任"⟩
theorem rule_c45a9b0f604d_19 (e : Evidence) :
    review check_c45a9b0f604d_19 e = .met ↔ fulfilled check_c45a9b0f604d_19 e :=
  met_iff check_c45a9b0f604d_19 e
example : tests check_c45a9b0f604d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十一条（节选）　烟叶收购站点应当公开符合国家标准的烟叶实物标样并对样收购，
并列行为核对
-/
def check_c80d7d012819_11 : Rule := ⟨"烟叶收购站点", "公开符合国家标准的烟叶实物标样", .none, "对样收购"⟩
theorem rule_c80d7d012819_11 (e : Evidence) :
    review check_c80d7d012819_11 e = .met ↔ fulfilled check_c80d7d012819_11 e :=
  met_iff check_c80d7d012819_11 e
example : tests check_c80d7d012819_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十一条（节选）　经营烟草制品零售业务，应当依法取得营业执照和烟草专卖零售许可证，并按照许可范围和核定地址经营。
并列行为核对
-/
def check_c80d7d012819_21 : Rule := ⟨"经营烟草制品零售业务，", "依法取得营业执照和烟草专卖零售许可证", .none, "按照许可范围和核定地址经营"⟩
theorem rule_c80d7d012819_21 (e : Evidence) :
    review check_c80d7d012819_21 e = .met ↔ fulfilled check_c80d7d012819_21 e :=
  met_iff check_c80d7d012819_21 e
example : tests check_c80d7d012819_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第九条（节选）　开发盐资源、开办制盐企业（含非制盐企业开发盐资源，下同），必须经省盐业行政主管部门审核，报省人民政府批准，并按照有关法律、法规及规定办理有关手续。
并列行为核对
-/
def check_8dffd0848354_9 : Rule := ⟨"开发盐资源、开办制盐企业（含非制盐企业开发盐资源，下同），", "经省盐业行政主管部门审核，报省人民政府批准", .none, "按照有关法律、法规及规定办理有关手续"⟩
theorem rule_8dffd0848354_9 (e : Evidence) :
    review check_8dffd0848354_9 e = .met ↔ fulfilled check_8dffd0848354_9 e :=
  met_iff check_8dffd0848354_9 e
example : tests check_8dffd0848354_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第四十八条（节选）　商贸、餐饮、维修、供水、供电、供热、燃气、有线电视、电信、邮政、快递等各类服务行业，应当为老年人提供便利服务并给予优待。
并列行为核对
-/
def check_74d5716a033c_48 : Rule := ⟨"商贸、餐饮、维修、供水、供电、供热、燃气、有线电视、电信、邮政、快递等各类服务行业，", "为老年人提供便利服务", .none, "给予优待"⟩
theorem rule_74d5716a033c_48 (e : Evidence) :
    review check_74d5716a033c_48 e = .met ↔ fulfilled check_74d5716a033c_48 e :=
  met_iff check_74d5716a033c_48 e
example : tests check_74d5716a033c_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第二十五条（节选）　举办职业学校和职业培训机构，应当具备法定条件，符合当地职业教育的统筹规划和布局，并按照国家和本省有关规定办理审批手续。
并列行为核对
-/
def check_c0c90a627d25_25 : Rule := ⟨"举办职业学校和职业培训机构，", "具备法定条件，符合当地职业教育的统筹规划和布局", .none, "按照国家和本省有关规定办理审批手续"⟩
theorem rule_c0c90a627d25_25 (e : Evidence) :
    review check_c0c90a627d25_25 e = .met ↔ fulfilled check_c0c90a627d25_25 e :=
  met_iff check_c0c90a627d25_25 e
example : tests check_c0c90a627d25_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第七条（节选）　人大街道工委的年度工作计划、相关工作报告以及其他重要工作事项，应当经人大街道工委会议讨论通过，并报县级人大常委会。
并列行为核对
-/
def check_b24ce65ddeb5_7 : Rule := ⟨"人大街道工委的年度工作计划、相关工作报告以及其他重要工作事项，", "经人大街道工委会议讨论通过", .none, "报县级人大常委会"⟩
theorem rule_b24ce65ddeb5_7 (e : Evidence) :
    review check_b24ce65ddeb5_7 e = .met ↔ fulfilled check_b24ce65ddeb5_7 e :=
  met_iff check_b24ce65ddeb5_7 e
example : tests check_b24ce65ddeb5_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十三条（节选）　属于强制检定的工作计量器具，使用单位或个人必须按照国家和本省的有关规定到县级以上计量行政主管部门登记备案，并申请周期检定。
并列行为核对
-/
def check_12406aee531a_23 : Rule := ⟨"属于强制检定的工作计量器具，使用单位或个人", "按照国家和本省的有关规定到县级以上计量行政主管部门登记备案", .none, "申请周期检定"⟩
theorem rule_12406aee531a_23 (e : Evidence) :
    review check_12406aee531a_23 e = .met ↔ fulfilled check_12406aee531a_23 e :=
  met_iff check_12406aee531a_23 e
example : tests check_12406aee531a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十一条（节选）　出租汽车应当按照规定安装出租标志，并在指定位置载明企业名称和监督电话，
并列行为核对
-/
def check_3964195a0ce9_11 : Rule := ⟨"出租汽车", "按照规定安装出租标志", .none, "在指定位置载明企业名称和监督电话"⟩
theorem rule_3964195a0ce9_11 (e : Evidence) :
    review check_3964195a0ce9_11 e = .met ↔ fulfilled check_3964195a0ce9_11 e :=
  met_iff check_3964195a0ce9_11 e
example : tests check_3964195a0ce9_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十七条（节选）　文物收藏单位对馆藏革命文物，应当按照文物等级设置藏品档案，建立严格的管理制度，并报主管的文物行政部门备案。
并列行为核对
-/
def check_79fafb9e3bc0_27 : Rule := ⟨"文物收藏单位对馆藏革命文物，", "按照文物等级设置藏品档案，建立严格的管理制度", .none, "报主管的文物行政部门备案"⟩
theorem rule_79fafb9e3bc0_27 (e : Evidence) :
    review check_79fafb9e3bc0_27 e = .met ↔ fulfilled check_79fafb9e3bc0_27 e :=
  met_iff check_79fafb9e3bc0_27 e
example : tests check_79fafb9e3bc0_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十六条（节选）　车辆因遇障碍、发生故障、事故等停车后，驾驶员应当立即开启危险报警闪光灯，并在来车方向一百五十米以外设置故障车警告标志牌；
并列行为核对
-/
def check_36a9e4726305_26 : Rule := ⟨"车辆因遇障碍、发生故障、事故等停车后，驾驶员", "立即开启危险报警闪光灯", .none, "在来车方向一百五十米以外设置故障车警告标志牌"⟩
theorem rule_36a9e4726305_26 (e : Evidence) :
    review check_36a9e4726305_26 e = .met ↔ fulfilled check_36a9e4726305_26 e :=
  met_iff check_36a9e4726305_26 e
example : tests check_36a9e4726305_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第十九条（节选）　桥梁的梁底应当高于设计洪水位，并按照防洪和航运的要求，
并列行为核对
-/
def check_af5bc69ebd3e_19 : Rule := ⟨"桥梁的梁底", "高于设计洪水位", .none, "按照防洪和航运的要求"⟩
theorem rule_af5bc69ebd3e_19 (e : Evidence) :
    review check_af5bc69ebd3e_19 e = .met ↔ fulfilled check_af5bc69ebd3e_19 e :=
  met_iff check_af5bc69ebd3e_19 e
example : tests check_af5bc69ebd3e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十六条（节选）　自然保护地建设、管理涉及黄河河道管理范围的，应当统筹考虑黄河河道保护治理需要，满足防洪要求，并保障防汛抢险、防洪工程建设与管理、河道管理、工程监测和水文监测等活动的开展。
并列行为核对
-/
def check_af5bc69ebd3e_26 : Rule := ⟨"自然保护地建设、管理涉及黄河河道管理范围的，", "统筹考虑黄河河道保护治理需要，满足防洪要求", .none, "保障防汛抢险、防洪工程建设与管理、河道管理、工程监测和水文监测等活动的开展"⟩
theorem rule_af5bc69ebd3e_26 (e : Evidence) :
    review check_af5bc69ebd3e_26 e = .met ↔ fulfilled check_af5bc69ebd3e_26 e :=
  met_iff check_af5bc69ebd3e_26 e
example : tests check_af5bc69ebd3e_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第十七条（节选）　通信部门应当为防汛抢险提供通信保障，并制定非常情况下的通信保障预案。
并列行为核对
-/
def check_ae42efeacc0d_17 : Rule := ⟨"通信部门", "为防汛抢险提供通信保障", .none, "制定非常情况下的通信保障预案"⟩
theorem rule_ae42efeacc0d_17 (e : Evidence) :
    review check_ae42efeacc0d_17 e = .met ↔ fulfilled check_ae42efeacc0d_17 e :=
  met_iff check_ae42efeacc0d_17 e
example : tests check_ae42efeacc0d_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十七条（节选）　当洪水威胁群众安全时，当地人民政府应当根据转移安置救护预案及时组织群众转移至安全地带，并做好受灾群众的基本生活保障工作，
并列行为核对
-/
def check_ae42efeacc0d_37 : Rule := ⟨"当洪水威胁群众安全时，当地人民政府", "根据转移安置救护预案及时组织群众转移至安全地带", .none, "做好受灾群众的基本生活保障工作"⟩
theorem rule_ae42efeacc0d_37 (e : Evidence) :
    review check_ae42efeacc0d_37 e = .met ↔ fulfilled check_ae42efeacc0d_37 e :=
  met_iff check_ae42efeacc0d_37 e
example : tests check_ae42efeacc0d_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
