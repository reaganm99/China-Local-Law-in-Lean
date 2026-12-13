import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十一条（节选）　省人大专门委员会结合常委会立法、监督等重点工作，通过开展专题调研、专题工作会议、召开委员会会议等形式，听取承办单位关于重点督办的代表建议、批评和意见办理工作情况汇报和代表对办理工作的意见，
列明手段与对应事项核对
-/
def check_94d34cf9a1e6_31 : Rule :=
  ⟨"省人大专门委员会结合常委会立法、监督等重点工作，通过", ["开展专题调研", "专题工作会议", "召开委员会会议"], "形式", "听取承办单位关于重点督办的代表建议、批评和意见办理工作情况汇报和代表对办理工作的意见"⟩
theorem rule_94d34cf9a1e6_31 (e : Evidence) :
    review check_94d34cf9a1e6_31 e = .listed ↔ matched check_94d34cf9a1e6_31 e :=
  listed_iff check_94d34cf9a1e6_31 e
example : tests check_94d34cf9a1e6_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第十八条（节选）　加快发展资本市场，引导有条件的中小企业，通过境内外上市挂牌、债券融资、股权投资基金、资产证券化等方式，依法开展直接融资。
列明手段与对应事项核对
-/
def check_29f2b5dcb97a_18 : Rule :=
  ⟨"加快发展资本市场，引导有条件的中小企业，通过", ["境内外上市挂牌", "债券融资", "股权投资基金", "资产证券化"], "方式", "依法开展直接融资"⟩
theorem rule_29f2b5dcb97a_18 (e : Evidence) :
    review check_29f2b5dcb97a_18 e = .listed ↔ matched check_29f2b5dcb97a_18 e :=
  listed_iff check_29f2b5dcb97a_18 e
example : tests check_29f2b5dcb97a_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十条（节选）　公共图书馆通过提供文献信息查询、借阅和公共空间设施场地开放等服务，举办公益性讲座、培训、展览等活动，
列明手段与对应事项核对
-/
def check_e2c4a707c4fe_10 : Rule :=
  ⟨"公共图书馆通过", ["提供文献信息查询", "借阅和公共空间设施场地开放"], "服务", "举办公益性讲座、培训、展览等活动"⟩
theorem rule_e2c4a707c4fe_10 (e : Evidence) :
    review check_e2c4a707c4fe_10 e = .listed ↔ matched check_e2c4a707c4fe_10 e :=
  listed_iff check_e2c4a707c4fe_10 e
example : tests check_e2c4a707c4fe_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十二条（节选）　博物馆可以通过区域协同创新、跨界合作、互联网传播等方式，举办陈列展览、社会教育、特色人文、互动交流等活动，
可选手段及所属事项核对
-/
def check_c585ace03d55_42 : Rule :=
  ⟨"博物馆可以通过", ["区域协同创新", "跨界合作", "互联网传播"], "方式", "举办陈列展览、社会教育、特色人文、互动交流等活动"⟩
theorem rule_c585ace03d55_42 (e : Evidence) :
    review check_c585ace03d55_42 e = .listed ↔ matched check_c585ace03d55_42 e :=
  listed_iff check_c585ace03d55_42 e
example : tests check_c585ace03d55_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第六条（节选）　鼓励企业、事业单位、社会团体和个人通过捐赠、投资、提供技术支持、开展志愿服务等方式，参与历史文化名城、名镇、名村的保护利用工作。
列明手段与对应事项核对
-/
def check_cb72b751a051_6 : Rule :=
  ⟨"鼓励企业、事业单位、社会团体和个人通过", ["捐赠", "投资", "提供技术支持", "开展志愿服务"], "方式", "参与历史文化名城、名镇、名村的保护利用工作"⟩
theorem rule_cb72b751a051_6 (e : Evidence) :
    review check_cb72b751a051_6 e = .listed ↔ matched check_cb72b751a051_6 e :=
  listed_iff check_cb72b751a051_6 e
example : tests check_cb72b751a051_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第十三条（节选）　（四）针对其他经营者的实际控制人、法定代表人、股东、董事、监事或者高级管理人员的健康状况、信用状况、能力、品质等利用公开发布评论、律师函、警示函等方式进行诋毁；
列明手段与对应事项核对
-/
def check_308f8be9c30e_13 : Rule :=
  ⟨"（四）针对其他经营者的实际控制人、法定代表人、股东、董事、监事或者高级管理人员的健康状况、信用状况、能力、品质等利用", ["公开发布评论", "律师函", "警示函"], "方式", "进行诋毁"⟩
theorem rule_308f8be9c30e_13 (e : Evidence) :
    review check_308f8be9c30e_13 e = .listed ↔ matched check_308f8be9c30e_13 e :=
  listed_iff check_308f8be9c30e_13 e
example : tests check_308f8be9c30e_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第二十一条（节选）　新时代文明实践中心（所、站）、融媒体中心、党群服务中心、社区服务中心等应当发挥自身优势，通过理论宣讲、文化展演、志愿服务等形式，开展哲学社会科学普及活动。
列明手段与对应事项核对
-/
def check_1496b6826732_21 : Rule :=
  ⟨"新时代文明实践中心（所、站）、融媒体中心、党群服务中心、社区服务中心等应当发挥自身优势，通过", ["理论宣讲", "文化展演", "志愿服务"], "形式", "开展哲学社会科学普及活动"⟩
theorem rule_1496b6826732_21 (e : Evidence) :
    review check_1496b6826732_21 e = .listed ↔ matched check_1496b6826732_21 e :=
  listed_iff check_1496b6826732_21 e
example : tests check_1496b6826732_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十一条（节选）　代表调研应当深入基层，采取座谈、走访、现场考察等形式，广泛听取各方面意见。
列明手段与对应事项核对
-/
def check_1ff4c66268bc_31 : Rule :=
  ⟨"代表调研应当深入基层，采取", ["座谈", "走访", "现场考察"], "形式", "广泛听取各方面意见"⟩
theorem rule_1ff4c66268bc_31 (e : Evidence) :
    review check_1ff4c66268bc_31 e = .listed ↔ matched check_1ff4c66268bc_31 e :=
  listed_iff check_1ff4c66268bc_31 e
example : tests check_1ff4c66268bc_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十九条（节选）　（三）代表应将联系方式告知选民，并采取走访、召开座谈会、发征求意见表、问卷调查等形式联系群众，
列明手段与对应事项核对
-/
def check_1ff4c66268bc_49 : Rule :=
  ⟨"（三）代表应将联系方式告知选民，并采取", ["走访", "召开座谈会", "发征求意见表", "问卷调查"], "形式", "联系群众"⟩
theorem rule_1ff4c66268bc_49 (e : Evidence) :
    review check_1ff4c66268bc_49 e = .listed ↔ matched check_1ff4c66268bc_49 e :=
  listed_iff check_1ff4c66268bc_49 e
example : tests check_1ff4c66268bc_49 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十八条（节选）　采取政策扶持、安排专项资金投入等措施，鼓励和支持各类人才到民族自治地方发展、创业。
列明手段与对应事项核对
-/
def check_a412bed22c86_28 : Rule :=
  ⟨"采取", ["政策扶持", "安排专项资金投入"], "措施", "鼓励和支持各类人才到民族自治地方发展、创业"⟩
theorem rule_a412bed22c86_28 (e : Evidence) :
    review check_a412bed22c86_28 e = .listed ↔ matched check_a412bed22c86_28 e :=
  listed_iff check_a412bed22c86_28 e
example : tests check_a412bed22c86_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十八条（节选）　各级人民政府及其有关部门在项目推介对接、前期工作和报建审批事项办理、要素获取和政府投资支持等方面，通过优化流程、限时办结等方式，为民营经济组织投资提供规范高效便利的服务。
列明手段与对应事项核对
-/
def check_18a634f3a76b_18 : Rule :=
  ⟨"各级人民政府及其有关部门在项目推介对接、前期工作和报建审批事项办理、要素获取和政府投资支持等方面，通过", ["优化流程", "限时办结"], "方式", "为民营经济组织投资提供规范高效便利的服务"⟩
theorem rule_18a634f3a76b_18 (e : Evidence) :
    review check_18a634f3a76b_18 e = .listed ↔ matched check_18a634f3a76b_18 e :=
  listed_iff check_18a634f3a76b_18 e
example : tests check_18a634f3a76b_18 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十六条（节选）　行政执法监督实行日常监督和专项监督相结合的方式，可以通过抽查、暗访等手段，增强监督实效。
可选手段及所属事项核对
-/
def check_bf93147cfd79_16 : Rule :=
  ⟨"行政执法监督实行日常监督和专项监督相结合的方式，可以通过", ["抽查", "暗访"], "手段", "增强监督实效"⟩
theorem rule_bf93147cfd79_16 (e : Evidence) :
    review check_bf93147cfd79_16 e = .listed ↔ matched check_bf93147cfd79_16 e :=
  listed_iff check_bf93147cfd79_16 e
example : tests check_bf93147cfd79_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第十四条（节选）　对具有生产性技艺和社会需求，能够借助生产、流通、销售等手段转化为文化产品的代表性项目，
列明手段与对应事项核对
-/
def check_fbe185460fad_14 : Rule :=
  ⟨"对具有生产性技艺和社会需求，能够借助", ["生产", "流通", "销售"], "手段", "转化为文化产品的代表性项目"⟩
theorem rule_fbe185460fad_14 (e : Evidence) :
    review check_fbe185460fad_14 e = .listed ↔ matched check_fbe185460fad_14 e :=
  listed_iff check_fbe185460fad_14 e
example : tests check_fbe185460fad_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十条（节选）　鼓励个人和社会组织以志愿服务、捐赠等形式依法参与、支持保护区保护和管理工作。
列明手段与对应事项核对
-/
def check_9c86af92abd7_10 : Rule :=
  ⟨"鼓励个人和社会组织以", ["志愿服务", "捐赠"], "形式", "依法参与、支持保护区保护和管理工作"⟩
theorem rule_9c86af92abd7_10 (e : Evidence) :
    review check_9c86af92abd7_10 e = .listed ↔ matched check_9c86af92abd7_10 e :=
  listed_iff check_9c86af92abd7_10 e
example : tests check_9c86af92abd7_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第二十九条（节选）　涉及保护区环境利益的重大决策，应当通过召开座谈会、专家咨询会、论证会、听证会等方式广泛听取社会公众的意见。
办理要求中的列举方式核对
-/
def check_9c86af92abd7_29 : Rule :=
  ⟨"涉及保护区环境利益的重大决策，应当通过", ["召开座谈会", "专家咨询会", "论证会", "听证会"], "方式", "广泛听取社会公众的意见"⟩
theorem rule_9c86af92abd7_29 (e : Evidence) :
    review check_9c86af92abd7_29 e = .listed ↔ matched check_9c86af92abd7_29 e :=
  listed_iff check_9c86af92abd7_29 e
example : tests check_9c86af92abd7_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
