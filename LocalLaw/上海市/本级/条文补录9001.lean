import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第八条（节选）　常委会工作机构加强对区人大常委会规范性文件备案审查工作的联系和指导，采取召开备案审查工作座谈会、举办备案审查工作培训、开展备案审查案例交流和理论研究等措施，推动区人大常委会提高备案审查工作能力和质量。
列明手段与对应事项核对
-/
def check_5b5b877011dc_8 : Rule :=
  ⟨"常委会工作机构加强对区人大常委会规范性文件备案审查工作的联系和指导，采取", ["召开备案审查工作座谈会", "举办备案审查工作培训", "开展备案审查案例交流和理论研究"], "措施", "推动区人大常委会提高备案审查工作能力和质量"⟩
theorem rule_5b5b877011dc_8 (e : Evidence) :
    review check_5b5b877011dc_8 e = .listed ↔ matched check_5b5b877011dc_8 e :=
  listed_iff check_5b5b877011dc_8 e
example : tests check_5b5b877011dc_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二十五条（节选）　对规范性文件进行审查研究，可以通过座谈会、听证会、论证会、委托第三方研究等方式，听取有关国家机关、社会团体、企业事业组织、人大代表、专家学者以及利益相关方的意见。
可选手段及所属事项核对
-/
def check_5b5b877011dc_25 : Rule :=
  ⟨"对规范性文件进行审查研究，可以通过", ["座谈会", "听证会", "论证会", "委托第三方研究"], "方式", "听取有关国家机关、社会团体、企业事业组织、人大代表、专家学者以及利益相关方的意见"⟩
theorem rule_5b5b877011dc_25 (e : Evidence) :
    review check_5b5b877011dc_25 e = .listed ↔ matched check_5b5b877011dc_25 e :=
  listed_iff check_5b5b877011dc_25 e
example : tests check_5b5b877011dc_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第十七条（节选）　广播、电视、报刊、网站等媒体应当坚持正确的舆论导向，通过新闻报道、开设专栏等方式，加大人民建议征集宣传力度，
列明手段与对应事项核对
-/
def check_0235666387e4_17 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当坚持正确的舆论导向，通过", ["新闻报道", "开设专栏"], "方式", "加大人民建议征集宣传力度"⟩
theorem rule_0235666387e4_17 (e : Evidence) :
    review check_0235666387e4_17 e = .listed ↔ matched check_0235666387e4_17 e :=
  listed_iff check_0235666387e4_17 e
example : tests check_0235666387e4_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第十三条（节选）　经营者改善管理，实现技术进步和依法以拍卖、竞价、招标等形式取得的收益，
列明手段与对应事项核对
-/
def check_af5ba4684db7_13 : Rule :=
  ⟨"经营者改善管理，实现技术进步和依法以", ["拍卖", "竞价", "招标"], "形式", "取得的收益"⟩
theorem rule_af5ba4684db7_13 (e : Evidence) :
    review check_af5ba4684db7_13 e = .listed ↔ matched check_af5ba4684db7_13 e :=
  listed_iff check_af5ba4684db7_13 e
example : tests check_af5ba4684db7_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十条（节选）　（五）采取创业指导、信息咨询、技术服务等措施，扶持中小企业通过电子商务平台开展经营活动。
列明手段与对应事项核对
-/
def check_22cbefb63cac_10 : Rule :=
  ⟨"（五）采取", ["创业指导", "信息咨询", "技术服务"], "措施", "扶持中小企业通过电子商务平台开展经营活动"⟩
theorem rule_22cbefb63cac_10 (e : Evidence) :
    review check_22cbefb63cac_10 e = .listed ↔ matched check_22cbefb63cac_10 e :=
  listed_iff check_22cbefb63cac_10 e
example : tests check_22cbefb63cac_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第十三条（节选）　本市通过设立创业投资引导基金、风险补偿等方式，引导和支持天使投资机构、创业投资机构投资初创期科技企业和高投入、高风险、高产出的科技成果转化项目。
列明手段与对应事项核对
-/
def check_b064a02fb8d5_13 : Rule :=
  ⟨"本市通过", ["设立创业投资引导基金", "风险补偿"], "方式", "引导和支持天使投资机构、创业投资机构投资初创期科技企业和高投入、高风险、高产出的科技成果转化项目"⟩
theorem rule_b064a02fb8d5_13 (e : Evidence) :
    review check_b064a02fb8d5_13 e = .listed ↔ matched check_b064a02fb8d5_13 e :=
  listed_iff check_b064a02fb8d5_13 e
example : tests check_b064a02fb8d5_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第五条（节选）　本市会同江苏省、浙江省通过规划统筹、标准统一、平台共建、资源共享、资质互认、数据互通等方式，畅通要素流动，
列明手段与对应事项核对
-/
def check_5179785fa92b_5 : Rule :=
  ⟨"本市会同江苏省、浙江省通过", ["规划统筹", "标准统一", "平台共建", "资源共享", "资质互认", "数据互通"], "方式", "畅通要素流动"⟩
theorem rule_5179785fa92b_5 (e : Evidence) :
    review check_5179785fa92b_5 e = .listed ↔ matched check_5179785fa92b_5 e :=
  listed_iff check_5179785fa92b_5 e
example : tests check_5179785fa92b_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第二十一条（节选）　市人大常委会通过听取和审议专项工作报告、开展执法检查等方式，加强对本条例落实情况的监督。
列明手段与对应事项核对
-/
def check_6922a75821e5_21 : Rule :=
  ⟨"市人大常委会通过", ["听取和审议专项工作报告", "开展执法检查"], "方式", "加强对本条例落实情况的监督"⟩
theorem rule_6922a75821e5_21 (e : Evidence) :
    review check_6922a75821e5_21 e = .listed ↔ matched check_6922a75821e5_21 e :=
  listed_iff check_6922a75821e5_21 e
example : tests check_6922a75821e5_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十五条（节选）　市、区人民代表大会及其常务委员会通过听取和审议专项工作报告、询问和质询、特定问题调查、专题调研等方式，加强对发展规划实施情况的监督。
列明手段与对应事项核对
-/
def check_0cdb7b1f3301_35 : Rule :=
  ⟨"市、区人民代表大会及其常务委员会通过", ["听取和审议专项工作报告", "询问和质询", "特定问题调查", "专题调研"], "方式", "加强对发展规划实施情况的监督"⟩
theorem rule_0cdb7b1f3301_35 (e : Evidence) :
    review check_0cdb7b1f3301_35 e = .listed ↔ matched check_0cdb7b1f3301_35 e :=
  listed_iff check_0cdb7b1f3301_35 e
example : tests check_0cdb7b1f3301_35 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第八条（节选）　市台胞服务中心通过法律咨询、政策咨询、投诉和纠纷协调处理等方式，为台湾同胞和台湾同胞投资企业提供公共事务服务。
列明手段与对应事项核对
-/
def check_be7c0a20b66a_8 : Rule :=
  ⟨"市台胞服务中心通过", ["法律咨询", "政策咨询", "投诉和纠纷协调处理"], "方式", "为台湾同胞和台湾同胞投资企业提供公共事务服务"⟩
theorem rule_be7c0a20b66a_8 (e : Evidence) :
    review check_be7c0a20b66a_8 e = .listed ↔ matched check_be7c0a20b66a_8 e :=
  listed_iff check_be7c0a20b66a_8 e
example : tests check_be7c0a20b66a_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十一条（节选）　幼儿园应当以游戏为基本活动，帮助学前儿童通过亲近自然、实际操作、亲身体验等方式，获得有益于身心发展的经验，
列明手段与对应事项核对
-/
def check_c1af9d7fab8a_31 : Rule :=
  ⟨"幼儿园应当以游戏为基本活动，帮助学前儿童通过", ["亲近自然", "实际操作", "亲身体验"], "方式", "获得有益于身心发展的经验"⟩
theorem rule_c1af9d7fab8a_31 (e : Evidence) :
    review check_c1af9d7fab8a_31 e = .listed ↔ matched check_c1af9d7fab8a_31 e :=
  listed_iff check_c1af9d7fab8a_31 e
example : tests check_c1af9d7fab8a_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十六条（节选）　本市开发建设移动客户端、网站等家庭科学育儿指导信息化平台，通过在线咨询、宣传培训等方式开展线上指导服务，
列明手段与对应事项核对
-/
def check_c1af9d7fab8a_46 : Rule :=
  ⟨"本市开发建设移动客户端、网站等家庭科学育儿指导信息化平台，通过", ["在线咨询", "宣传培训"], "方式", "开展线上指导服务"⟩
theorem rule_c1af9d7fab8a_46 (e : Evidence) :
    review check_c1af9d7fab8a_46 e = .listed ↔ matched check_c1af9d7fab8a_46 e :=
  listed_iff check_c1af9d7fab8a_46 e
example : tests check_c1af9d7fab8a_46 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三十三条（节选）　代表参加视察、专题调研活动时，可以通过现场察看和同群众座谈、个别交谈等方式，了解情况，
可选手段及所属事项核对
-/
def check_862463fa6200_33 : Rule :=
  ⟨"代表参加视察、专题调研活动时，可以通过", ["现场察看和同群众座谈", "个别交谈"], "方式", "了解情况"⟩
theorem rule_862463fa6200_33 (e : Evidence) :
    review check_862463fa6200_33 e = .listed ↔ matched check_862463fa6200_33 e :=
  listed_iff check_862463fa6200_33 e
example : tests check_862463fa6200_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十九条（节选）　本市通过标准制定、政策支持等方式，支持数据基础研究和关键核心技术攻关，
列明手段与对应事项核对
-/
def check_73ae098bb7c2_59 : Rule :=
  ⟨"本市通过", ["标准制定", "政策支持"], "方式", "支持数据基础研究和关键核心技术攻关"⟩
theorem rule_73ae098bb7c2_59 (e : Evidence) :
    review check_73ae098bb7c2_59 e = .listed ↔ matched check_73ae098bb7c2_59 e :=
  listed_iff check_73ae098bb7c2_59 e
example : tests check_73ae098bb7c2_59 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十二条（节选）　档案主管部门、档案馆应当与宣传、文化旅游、教育等部门以及党史研究、党校、高校、博物馆、图书馆、纪念馆等机构，通过组织开展红色档案课题研究、学术研讨等方式，加强红色档案交流合作，
列明手段与对应事项核对
-/
def check_d5645e67f5b6_42 : Rule :=
  ⟨"档案主管部门、档案馆应当与宣传、文化旅游、教育等部门以及党史研究、党校、高校、博物馆、图书馆、纪念馆等机构，通过", ["组织开展红色档案课题研究", "学术研讨"], "方式", "加强红色档案交流合作"⟩
theorem rule_d5645e67f5b6_42 (e : Evidence) :
    review check_d5645e67f5b6_42 e = .listed ↔ matched check_d5645e67f5b6_42 e :=
  listed_iff check_d5645e67f5b6_42 e
example : tests check_d5645e67f5b6_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第九条（节选）　市、区人民代表大会常务委员会通过听取和审议专项工作报告、组织执法检查等方式，加强对促进民营经济发展工作的监督。
列明手段与对应事项核对
-/
def check_c452535b2b0c_9 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过", ["听取和审议专项工作报告", "组织执法检查"], "方式", "加强对促进民营经济发展工作的监督"⟩
theorem rule_c452535b2b0c_9 (e : Evidence) :
    review check_c452535b2b0c_9 e = .listed ↔ matched check_c452535b2b0c_9 e :=
  listed_iff check_c452535b2b0c_9 e
example : tests check_c452535b2b0c_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第二十一条（节选）　本市各级人民政府及其有关部门在项目推介对接、前期工作和报建审批事项办理、要素获取和政府投资支持等方面，通过优化流程、限时办结等方式，为民营经济组织投资提供规范高效便利的服务。
列明手段与对应事项核对
-/
def check_c452535b2b0c_21 : Rule :=
  ⟨"本市各级人民政府及其有关部门在项目推介对接、前期工作和报建审批事项办理、要素获取和政府投资支持等方面，通过", ["优化流程", "限时办结"], "方式", "为民营经济组织投资提供规范高效便利的服务"⟩
theorem rule_c452535b2b0c_21 (e : Evidence) :
    review check_c452535b2b0c_21 e = .listed ↔ matched check_c452535b2b0c_21 e :=
  listed_iff check_c452535b2b0c_21 e
example : tests check_c452535b2b0c_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第五十九条（节选）　本市优化审批环节，提高服务效率，鼓励民营经济组织在符合规划的前提下，通过厂区改造、开发地下空间等途径提高自有工业用地利用率和增加容积率。
列明手段与对应事项核对
-/
def check_c452535b2b0c_59 : Rule :=
  ⟨"本市优化审批环节，提高服务效率，鼓励民营经济组织在符合规划的前提下，通过", ["厂区改造", "开发地下空间"], "途径", "提高自有工业用地利用率和增加容积率"⟩
theorem rule_c452535b2b0c_59 (e : Evidence) :
    review check_c452535b2b0c_59 e = .listed ↔ matched check_c452535b2b0c_59 e :=
  listed_iff check_c452535b2b0c_59 e
example : tests check_c452535b2b0c_59 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第十条（节选）　本市通过经济、金融、技术等措施，支持和推进环境保护科学技术研究、开发和应用，
列明手段与对应事项核对
-/
def check_5065a928fc91_10 : Rule :=
  ⟨"本市通过", ["经济", "金融", "技术"], "措施", "支持和推进环境保护科学技术研究、开发和应用"⟩
theorem rule_5065a928fc91_10 (e : Evidence) :
    review check_5065a928fc91_10 e = .listed ↔ matched check_5065a928fc91_10 e :=
  listed_iff check_5065a928fc91_10 e
example : tests check_5065a928fc91_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第三十条（节选）　本市鼓励发展社会化、专业化、规范化、市场化的节水服务产业，支持节水服务机构创新节水服务模式，引导和推动节水服务机构与用水单位或者个人签订节水管理合同，提供节水服务并以节水效益分享、节水效果保证、用水费用托管等方式获得合理收益。
列明手段与对应事项核对
-/
def check_00e95d6e8d64_30 : Rule :=
  ⟨"本市鼓励发展社会化、专业化、规范化、市场化的节水服务产业，支持节水服务机构创新节水服务模式，引导和推动节水服务机构与用水单位或者个人签订节水管理合同，提供节水服务并以", ["节水效益分享", "节水效果保证", "用水费用托管"], "方式", "获得合理收益"⟩
theorem rule_00e95d6e8d64_30 (e : Evidence) :
    review check_00e95d6e8d64_30 e = .listed ↔ matched check_00e95d6e8d64_30 e :=
  listed_iff check_00e95d6e8d64_30 e
example : tests check_00e95d6e8d64_30 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第二十条（节选）　对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，市和区、县文化行政管理部门可以通过认定代表性传承人、培养后继人才、扶持传承基地等方式，实行传承性保护。
可选手段及所属事项核对
-/
def check_866ab8169fa6_20 : Rule :=
  ⟨"对受众较为广泛、活态传承基础较好的非物质文化遗产代表性项目，市和区、县文化行政管理部门可以通过", ["认定代表性传承人", "培养后继人才", "扶持传承基地"], "方式", "实行传承性保护"⟩
theorem rule_866ab8169fa6_20 (e : Evidence) :
    review check_866ab8169fa6_20 e = .listed ↔ matched check_866ab8169fa6_20 e :=
  listed_iff check_866ab8169fa6_20 e
example : tests check_866ab8169fa6_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第二十四条（节选）　市和区人大财经委、人大常委会预算工委应当在预算编制阶段，了解本级预算草案和部门预算草案编制情况，通过座谈会、论证会、听证会等方式，听取有关方面对预算安排的意见，
列明手段与对应事项核对
-/
def check_9b22b1f1488f_24 : Rule :=
  ⟨"市和区人大财经委、人大常委会预算工委应当在预算编制阶段，了解本级预算草案和部门预算草案编制情况，通过", ["座谈会", "论证会", "听证会"], "方式", "听取有关方面对预算安排的意见"⟩
theorem rule_9b22b1f1488f_24 (e : Evidence) :
    review check_9b22b1f1488f_24 e = .listed ↔ matched check_9b22b1f1488f_24 e :=
  listed_iff check_9b22b1f1488f_24 e
example : tests check_9b22b1f1488f_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市高等教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01622d74e5f52f88
原文节选
第十二条（节选）　市人民政府通过重点投入、政策支持、资源保障等措施，促进本市一流大学和一流学科建设。
列明手段与对应事项核对
-/
def check_5afeaa5b644d_12 : Rule :=
  ⟨"市人民政府通过", ["重点投入", "政策支持", "资源保障"], "措施", "促进本市一流大学和一流学科建设"⟩
theorem rule_5afeaa5b644d_12 (e : Evidence) :
    review check_5afeaa5b644d_12 e = .listed ↔ matched check_5afeaa5b644d_12 e :=
  listed_iff check_5afeaa5b644d_12 e
example : tests check_5afeaa5b644d_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十二条（节选）　滨水公共空间内应当按照两岸融合、经典传承的要求，根据景观照明规划及其实施方案和技术规范，合理采用泛光照明、内透光照明等方式，推进设置安全美观、智慧节能、层次丰富、与所在区域整体光环境相协调的景观照明设施。
列明手段与对应事项核对
-/
def check_4eb9d9312d05_32 : Rule :=
  ⟨"滨水公共空间内应当按照两岸融合、经典传承的要求，根据景观照明规划及其实施方案和技术规范，合理采用", ["泛光照明", "内透光照明"], "方式", "推进设置安全美观、智慧节能、层次丰富、与所在区域整体光环境相协调的景观照明设施"⟩
theorem rule_4eb9d9312d05_32 (e : Evidence) :
    review check_4eb9d9312d05_32 e = .listed ↔ matched check_4eb9d9312d05_32 e :=
  listed_iff check_4eb9d9312d05_32 e
example : tests check_4eb9d9312d05_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
