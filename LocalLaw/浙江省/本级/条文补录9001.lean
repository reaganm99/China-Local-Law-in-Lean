import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第三十四条（节选）　建立健全农业农村工作队伍的培养、配备、使用、管理机制，加大优秀村干部选拔录用为乡镇公务员和事业编制人员的力度，落实农村基层干部相关待遇保障，采取培训轮训、实地考察、跟班实训等措施提高农村基层干部的政治素质、法治意识和治理能力。
列明手段与对应事项核对
-/
def check_5ed8b659626d_34 : Rule :=
  ⟨"建立健全农业农村工作队伍的培养、配备、使用、管理机制，加大优秀村干部选拔录用为乡镇公务员和事业编制人员的力度，落实农村基层干部相关待遇保障，采取", ["培训轮训", "实地考察", "跟班实训"], "措施", "提高农村基层干部的政治素质、法治意识和治理能力"⟩
theorem rule_5ed8b659626d_34 (e : Evidence) :
    review check_5ed8b659626d_34 e = .listed ↔ matched check_5ed8b659626d_34 e :=
  listed_iff check_5ed8b659626d_34 e
example : tests check_5ed8b659626d_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第四十八条（节选）　建立健全绿水青山转化为金山银山的机制，发挥森林、水等资源优势，通过生态补偿、水资源交易、公益林补偿、天然商品林补助和发展生态旅游、养生养老产业等方式，增加山区县、海岛县农村集体资产收益和农民收入。
列明手段与对应事项核对
-/
def check_5ed8b659626d_48 : Rule :=
  ⟨"建立健全绿水青山转化为金山银山的机制，发挥森林、水等资源优势，通过", ["生态补偿", "水资源交易", "公益林补偿", "天然商品林补助和发展生态旅游", "养生养老产业"], "方式", "增加山区县、海岛县农村集体资产收益和农民收入"⟩
theorem rule_5ed8b659626d_48 (e : Evidence) :
    review check_5ed8b659626d_48 e = .listed ↔ matched check_5ed8b659626d_48 e :=
  listed_iff check_5ed8b659626d_48 e
example : tests check_5ed8b659626d_48 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第十九条（节选）　政府设立的研究开发机构、高等院校通过在技术交易市场挂牌交易、拍卖等方式确定科技成果价格，
列明手段与对应事项核对
-/
def check_5ba7229fe39b_19 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校通过", ["在技术交易市场挂牌交易", "拍卖"], "方式", "确定科技成果价格"⟩
theorem rule_5ba7229fe39b_19 (e : Evidence) :
    review check_5ba7229fe39b_19 e = .listed ↔ matched check_5ba7229fe39b_19 e :=
  listed_iff check_5ba7229fe39b_19 e
example : tests check_5ba7229fe39b_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第五条（节选）　本省会同上海市、江苏省通过规划统筹、标准统一、平台共建、资源共享、资质互认、数据互通等方式，畅通要素流动，
列明手段与对应事项核对
-/
def check_e6b96dfa6709_5 : Rule :=
  ⟨"本省会同上海市、江苏省通过", ["规划统筹", "标准统一", "平台共建", "资源共享", "资质互认", "数据互通"], "方式", "畅通要素流动"⟩
theorem rule_e6b96dfa6709_5 (e : Evidence) :
    review check_e6b96dfa6709_5 e = .listed ↔ matched check_e6b96dfa6709_5 e :=
  listed_iff check_e6b96dfa6709_5 e
example : tests check_e6b96dfa6709_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第十九条（节选）　占用公共场地、公共设施设置户外商业广告，应当通过招标、拍卖等方式有偿取得利用公共场地、公共设施设置广告的使用权。
办理要求中的列举方式核对
-/
def check_6d2c6d399ac6_19 : Rule :=
  ⟨"占用公共场地、公共设施设置户外商业广告，应当通过", ["招标", "拍卖"], "方式", "有偿取得利用公共场地、公共设施设置广告的使用权"⟩
theorem rule_6d2c6d399ac6_19 (e : Evidence) :
    review check_6d2c6d399ac6_19 e = .listed ↔ matched check_6d2c6d399ac6_19 e :=
  listed_iff check_6d2c6d399ac6_19 e
example : tests check_6d2c6d399ac6_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第六条（节选）　设区的市、县（市、区）人民政府及其有关部门依托全省城镇社区更新信息系统，通过信息共享、协同监管等方式，实现城镇社区更新项目的全周期管理。
列明手段与对应事项核对
-/
def check_a369c3f6ba6e_6 : Rule :=
  ⟨"设区的市、县（市、区）人民政府及其有关部门依托全省城镇社区更新信息系统，通过", ["信息共享", "协同监管"], "方式", "实现城镇社区更新项目的全周期管理"⟩
theorem rule_a369c3f6ba6e_6 (e : Evidence) :
    review check_a369c3f6ba6e_6 e = .listed ↔ matched check_a369c3f6ba6e_6 e :=
  listed_iff check_a369c3f6ba6e_6 e
example : tests check_a369c3f6ba6e_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第二十七条（节选）　通过招标、拍卖、公开协商等方式承包农村土地，
列明手段与对应事项核对
-/
def check_368ae3638870_27 : Rule :=
  ⟨"通过", ["招标", "拍卖", "公开协商"], "方式", "承包农村土地"⟩
theorem rule_368ae3638870_27 (e : Evidence) :
    review check_368ae3638870_27 e = .listed ↔ matched check_368ae3638870_27 e :=
  listed_iff check_368ae3638870_27 e
example : tests check_368ae3638870_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第二十二条（节选）　省人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对本省推进长三角一卡通相关情况的监督。
列明手段与对应事项核对
-/
def check_5b730631ccdc_22 : Rule :=
  ⟨"省人民代表大会常务委员会通过", ["听取和审议专项工作报告", "开展执法检查"], "方式", "加强对本省推进长三角一卡通相关情况的监督"⟩
theorem rule_5b730631ccdc_22 (e : Evidence) :
    review check_5b730631ccdc_22 e = .listed ↔ matched check_5b730631ccdc_22 e :=
  listed_iff check_5b730631ccdc_22 e
example : tests check_5b730631ccdc_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第十五条（节选）　（四）加强工业文化旅游资源的开发，支持利用工业遗产等发展工业旅游，鼓励符合条件的企业通过开放生产车间、设立用户体验中心等形式开发工业旅游项目；
列明手段与对应事项核对
-/
def check_41aaf2065c3f_15 : Rule :=
  ⟨"（四）加强工业文化旅游资源的开发，支持利用工业遗产等发展工业旅游，鼓励符合条件的企业通过", ["开放生产车间", "设立用户体验中心"], "形式", "开发工业旅游项目"⟩
theorem rule_41aaf2065c3f_15 (e : Evidence) :
    review check_41aaf2065c3f_15 e = .listed ↔ matched check_41aaf2065c3f_15 e :=
  listed_iff check_41aaf2065c3f_15 e
example : tests check_41aaf2065c3f_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第四十四条（节选）　设区的市、县（市、区）人民政府或者其确定的部门负责在重大节庆、假日、赛事、会展和演出等旅游者集中活动期间，对旅游者数量进行监测和公告，并通过限制进入、分流疏导等措施控制进入开放式景区的旅游者数量。
列明手段与对应事项核对
-/
def check_41aaf2065c3f_44 : Rule :=
  ⟨"设区的市、县（市、区）人民政府或者其确定的部门负责在重大节庆、假日、赛事、会展和演出等旅游者集中活动期间，对旅游者数量进行监测和公告，并通过", ["限制进入", "分流疏导"], "措施", "控制进入开放式景区的旅游者数量"⟩
theorem rule_41aaf2065c3f_44 (e : Evidence) :
    review check_41aaf2065c3f_44 e = .listed ↔ matched check_41aaf2065c3f_44 e :=
  listed_iff check_41aaf2065c3f_44 e
example : tests check_41aaf2065c3f_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三十二条（节选）　具有公益宣传责任的报刊、广播、电视、网站、新媒体等应当坚持正确舆论导向，通过新闻专栏、公益广告、短视频等方式，弘扬红色文化，
列明手段与对应事项核对
-/
def check_a0a93f3d2fce_32 : Rule :=
  ⟨"具有公益宣传责任的报刊、广播、电视、网站、新媒体等应当坚持正确舆论导向，通过", ["新闻专栏", "公益广告", "短视频"], "方式", "弘扬红色文化"⟩
theorem rule_a0a93f3d2fce_32 (e : Evidence) :
    review check_a0a93f3d2fce_32 e = .listed ↔ matched check_a0a93f3d2fce_32 e :=
  listed_iff check_a0a93f3d2fce_32 e
example : tests check_a0a93f3d2fce_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十三条（节选）　本省推进能源资源节约集约高效利用，推动企业通过节能降碳、非化石能源消费、供应链合作减排等方式，减少能源资源消耗和碳足迹。
列明手段与对应事项核对
-/
def check_d7b78ac9e847_23 : Rule :=
  ⟨"本省推进能源资源节约集约高效利用，推动企业通过", ["节能降碳", "非化石能源消费", "供应链合作减排"], "方式", "减少能源资源消耗和碳足迹"⟩
theorem rule_d7b78ac9e847_23 (e : Evidence) :
    review check_d7b78ac9e847_23 e = .listed ↔ matched check_d7b78ac9e847_23 e :=
  listed_iff check_d7b78ac9e847_23 e
example : tests check_d7b78ac9e847_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
