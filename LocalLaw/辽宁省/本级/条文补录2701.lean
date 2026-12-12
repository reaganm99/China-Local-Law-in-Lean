import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十七条（节选）　自贸试验区应当按照国际惯例实施更加积极的人才引进和激励政策，
遵照依据核对
-/
def check_717d784f77f3_57 : Rule := ⟨"自贸试验区", .source, "按照", "国际惯例", "实施更加积极的人才引进和激励政策"⟩
theorem rule_717d784f77f3_57 (e : Evidence) :
    review check_717d784f77f3_57 e = .met ↔ fulfilled check_717d784f77f3_57 e :=
  met_iff check_717d784f77f3_57 e
example : tests check_717d784f77f3_57 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第十三条（节选）　省、市、县人民政府及其有关部门应当采取措施，组织人力资源服务机构和人力资源服务产业园收集需求，
明示途径核对
-/
def check_7dddee3249dd_13 : Rule := ⟨"省、市、县人民政府及其有关部门", .means, "采取", "措施", "组织人力资源服务机构和人力资源服务产业园收集需求"⟩
theorem rule_7dddee3249dd_13 (e : Evidence) :
    review check_7dddee3249dd_13 e = .met ↔ fulfilled check_7dddee3249dd_13 e :=
  met_iff check_7dddee3249dd_13 e
example : tests check_7dddee3249dd_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十一条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_98337048664b_71 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_98337048664b_71 (e : Evidence) :
    review check_98337048664b_71 e = .met ↔ fulfilled check_98337048664b_71 e :=
  met_iff check_98337048664b_71 e
example : tests check_98337048664b_71 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二十八条（节选）　工程建设项目审批应当按照统一审批流程、统一信息数据平台、统一审批管理体系、统一监管方式的要求，减少从立项、开工到验收的办理环节和申请材料，
遵照依据核对
-/
def check_40647c718fb4_28 : Rule := ⟨"工程建设项目审批", .source, "按照", "统一审批流程、统一信息数据平台、统一审批管理体系、统一监管方式的要求", "减少从立项、开工到验收的办理环节和申请材料"⟩
theorem rule_40647c718fb4_28 (e : Evidence) :
    review check_40647c718fb4_28 e = .met ↔ fulfilled check_40647c718fb4_28 e :=
  met_iff check_40647c718fb4_28 e
example : tests check_40647c718fb4_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十条（节选）　海关、边检、交通运输、商务以及口岸管理等部门应当采用现代化科技手段，建立信息互换、监管互认、执法互助工作机制，
明示途径核对
-/
def check_40647c718fb4_30 : Rule := ⟨"海关、边检、交通运输、商务以及口岸管理等部门", .means, "采用", "现代化科技手段", "建立信息互换、监管互认、执法互助工作机制"⟩
theorem rule_40647c718fb4_30 (e : Evidence) :
    review check_40647c718fb4_30 e = .met ↔ fulfilled check_40647c718fb4_30 e :=
  met_iff check_40647c718fb4_30 e
example : tests check_40647c718fb4_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十九条（节选）　体育类社团组织应当结合自身特点，定期对学校体育活动给予免费指导。
结合情形核对
-/
def check_8524f5f043c9_29 : Rule := ⟨"体育类社团组织", .circumstance, "结合", "自身特点", "定期对学校体育活动给予免费指导"⟩
theorem rule_8524f5f043c9_29 (e : Evidence) :
    review check_8524f5f043c9_29 e = .met ↔ fulfilled check_8524f5f043c9_29 e :=
  met_iff check_8524f5f043c9_29 e
example : tests check_8524f5f043c9_29 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第七十三条（节选）　财政、审计等部门应当按照各自职责和有关规定，对政府投资举办以及接受政府补贴、补助的养老服务机构的财务状况、政府补贴资金使用情况进行监督。
遵照依据核对
-/
def check_a83ad8cdf931_73 : Rule := ⟨"财政、审计等部门", .source, "按照", "各自职责和有关规定", "对政府投资举办以及接受政府补贴、补助的养老服务机构的财务状况、政府补贴资金使用情况进行监督"⟩
theorem rule_a83ad8cdf931_73 (e : Evidence) :
    review check_a83ad8cdf931_73 e = .met ↔ fulfilled check_a83ad8cdf931_73 e :=
  met_iff check_a83ad8cdf931_73 e
example : tests check_a83ad8cdf931_73 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第五条（节选）　国民经济和社会发展规划以及城市总体规划的编制、重大生产建设项目的布局，应当与当地的地下水资源条件相适应，
适应关系核对
-/
def check_696461d51eb4_5 : Rule := ⟨"国民经济和社会发展规划以及城市总体规划的编制、重大生产建设项目的布局，", .relation, "与", "当地的地下水资源条件", "相适应"⟩
theorem rule_696461d51eb4_5 (e : Evidence) :
    review check_696461d51eb4_5 e = .met ↔ fulfilled check_696461d51eb4_5 e :=
  met_iff check_696461d51eb4_5 e
example : tests check_696461d51eb4_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第二十七条（节选）　工商、城市管理行政执法等行政部门应当按照各自职责，对在学校周边摆摊设点、堆放杂物，
遵照依据核对
-/
def check_343cf70ce6f5_27 : Rule := ⟨"工商、城市管理行政执法等行政部门", .source, "按照", "各自职责", "对在学校周边摆摊设点、堆放杂物"⟩
theorem rule_343cf70ce6f5_27 (e : Evidence) :
    review check_343cf70ce6f5_27 e = .met ↔ fulfilled check_343cf70ce6f5_27 e :=
  met_iff check_343cf70ce6f5_27 e
example : tests check_343cf70ce6f5_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第二十四条（节选）　实施行政处罚，应当按照《中华人民共和国行政处罚法》的有关规定执行。
遵照依据核对
-/
def check_20e410d2e192_24 : Rule := ⟨"实施行政处罚，", .source, "按照", "《中华人民共和国行政处罚法》的有关规定", "执行"⟩
theorem rule_20e410d2e192_24 (e : Evidence) :
    review check_20e410d2e192_24 e = .met ↔ fulfilled check_20e410d2e192_24 e :=
  met_iff check_20e410d2e192_24 e
example : tests check_20e410d2e192_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十二条（节选）　运动员跨省流动，应当按国家有关规定办理，
遵照依据核对
-/
def check_2b8f86fdb8d7_12 : Rule := ⟨"运动员跨省流动，", .source, "按", "国家有关规定", "办理"⟩
theorem rule_2b8f86fdb8d7_12 (e : Evidence) :
    review check_2b8f86fdb8d7_12 e = .met ↔ fulfilled check_2b8f86fdb8d7_12 e :=
  met_iff check_2b8f86fdb8d7_12 e
example : tests check_2b8f86fdb8d7_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十六条（节选）　推广农业技术必须根据当地实际情况制定农业技术推广项目，
遵照依据核对
-/
def check_32defba479e6_16 : Rule := ⟨"推广农业技术", .source, "根据", "当地实际情况", "制定农业技术推广项目"⟩
theorem rule_32defba479e6_16 (e : Evidence) :
    review check_32defba479e6_16 e = .met ↔ fulfilled check_32defba479e6_16 e :=
  met_iff check_32defba479e6_16 e
example : tests check_32defba479e6_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第三十条（节选）　商品流通主管部门和供销合作社应当采取扶持措施，帮助农民专业合作社设立农产品专营店和在大型超市、连锁超市设立专营柜台，
明示途径核对
-/
def check_7ce4974ab7a9_30 : Rule := ⟨"商品流通主管部门和供销合作社", .means, "采取", "扶持措施", "帮助农民专业合作社设立农产品专营店和在大型超市、连锁超市设立专营柜台"⟩
theorem rule_7ce4974ab7a9_30 (e : Evidence) :
    review check_7ce4974ab7a9_30 e = .met ↔ fulfilled check_7ce4974ab7a9_30 e :=
  met_iff check_7ce4974ab7a9_30 e
example : tests check_7ce4974ab7a9_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十五条（节选）　市、县（区）人民政府应当根据国民经济和社会发展规划、国土空间规划、城市建设发展和土地市场调控需要，编制土地储备计划。
遵照依据核对
-/
def check_95eea9813571_25 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "国民经济和社会发展规划、国土空间规划、城市建设发展和土地市场调控需要", "编制土地储备计划"⟩
theorem rule_95eea9813571_25 (e : Evidence) :
    review check_95eea9813571_25 e = .met ↔ fulfilled check_95eea9813571_25 e :=
  met_iff check_95eea9813571_25 e
example : tests check_95eea9813571_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十条（节选）　省、市、县人民政府应当采取措施，对已经完成规定义务教育未再升学的未成年人进行职业教育、职业技能培训和就业指导。
明示途径核对
-/
def check_af323d6bc0c2_20 : Rule := ⟨"省、市、县人民政府", .means, "采取", "措施", "对已经完成规定义务教育未再升学的未成年人进行职业教育、职业技能培训和就业指导"⟩
theorem rule_af323d6bc0c2_20 (e : Evidence) :
    review check_af323d6bc0c2_20 e = .met ↔ fulfilled check_af323d6bc0c2_20 e :=
  met_iff check_af323d6bc0c2_20 e
example : tests check_af323d6bc0c2_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第八条（节选）　核发残疾人证，应当按照国家有关规定执行，
遵照依据核对
-/
def check_2bc7a145b9b5_8 : Rule := ⟨"核发残疾人证，", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_2bc7a145b9b5_8 (e : Evidence) :
    review check_2bc7a145b9b5_8 e = .met ↔ fulfilled check_2bc7a145b9b5_8 e :=
  met_iff check_2bc7a145b9b5_8 e
example : tests check_2bc7a145b9b5_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十三条（节选）　文化、广播电视、新闻出版等部门和单位，应当通过多种形式宣传残疾人事业，
明示途径核对
-/
def check_2bc7a145b9b5_23 : Rule := ⟨"文化、广播电视、新闻出版等部门和单位，", .means, "通过", "多种形式", "宣传残疾人事业"⟩
theorem rule_2bc7a145b9b5_23 (e : Evidence) :
    review check_2bc7a145b9b5_23 e = .met ↔ fulfilled check_2bc7a145b9b5_23 e :=
  met_iff check_2bc7a145b9b5_23 e
example : tests check_2bc7a145b9b5_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第三十二条（节选）　省、市的人事、教育部门应当采取定向招生、委托培养等措施，培养自治县少数民族干部和各种专业技术及管理人才。
明示途径核对
-/
def check_4d8ffbd0de34_32 : Rule := ⟨"省、市的人事、教育部门", .means, "采取", "定向招生、委托培养等措施", "培养自治县少数民族干部和各种专业技术及管理人才"⟩
theorem rule_4d8ffbd0de34_32 (e : Evidence) :
    review check_4d8ffbd0de34_32 e = .met ↔ fulfilled check_4d8ffbd0de34_32 e :=
  met_iff check_4d8ffbd0de34_32 e
example : tests check_4d8ffbd0de34_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十四条（节选）　在水库周围和河流两岸从事采矿和其他生产建设活动的单位和个人，必须采取有效措施，防止污染水体和损坏水工程。
明示途径核对
-/
def check_4f3523a4c652_14 : Rule := ⟨"在水库周围和河流两岸从事采矿和其他生产建设活动的单位和个人，", .means, "采取", "有效措施", "防止污染水体和损坏水工程"⟩
theorem rule_4f3523a4c652_14 (e : Evidence) :
    review check_4f3523a4c652_14 e = .met ↔ fulfilled check_4f3523a4c652_14 e :=
  met_iff check_4f3523a4c652_14 e
example : tests check_4f3523a4c652_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十六条（节选）　对超采的地区，应当采取回灌措施，严格控制取水量。
明示途径核对
-/
def check_4f3523a4c652_16 : Rule := ⟨"对超采的地区，", .means, "采取", "回灌措施", "严格控制取水量"⟩
theorem rule_4f3523a4c652_16 (e : Evidence) :
    review check_4f3523a4c652_16 e = .met ↔ fulfilled check_4f3523a4c652_16 e :=
  met_iff check_4f3523a4c652_16 e
example : tests check_4f3523a4c652_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十八条（节选）　开采石油天然气应当根据地质条件和作业环境编制井控程序和措施。
遵照依据核对
-/
def check_8b7aaf407bf8_28 : Rule := ⟨"开采石油天然气", .source, "根据", "地质条件和作业环境", "编制井控程序和措施"⟩
theorem rule_8b7aaf407bf8_28 (e : Evidence) :
    review check_8b7aaf407bf8_28 e = .met ↔ fulfilled check_8b7aaf407bf8_28 e :=
  met_iff check_8b7aaf407bf8_28 e
example : tests check_8b7aaf407bf8_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第六条（节选）　广播、电视、报刊等新闻单位应当采取多种形式宣传红十字会开展的公益和救助活动。
明示途径核对
-/
def check_1a986b50da23_6 : Rule := ⟨"广播、电视、报刊等新闻单位", .means, "采取", "多种形式", "宣传红十字会开展的公益和救助活动"⟩
theorem rule_1a986b50da23_6 (e : Evidence) :
    review check_1a986b50da23_6 e = .met ↔ fulfilled check_1a986b50da23_6 e :=
  met_iff check_1a986b50da23_6 e
example : tests check_1a986b50da23_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十九条（节选）　省、市、县人民政府应当按照国家和省简政放权的规定，将有关的建设、立项、审批管理和行政处罚等相关权限，
遵照依据核对
-/
def check_520b224087ac_29 : Rule := ⟨"省、市、县人民政府", .source, "按照", "国家和省简政放权的规定", "将有关的建设、立项、审批管理和行政处罚等相关权限"⟩
theorem rule_520b224087ac_29 (e : Evidence) :
    review check_520b224087ac_29 e = .met ↔ fulfilled check_520b224087ac_29 e :=
  met_iff check_520b224087ac_29 e
example : tests check_520b224087ac_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十二条（节选）　志愿服务组织安排志愿者参与志愿服务活动，应当与志愿者的年龄、知识、技能和身体状况相适应，
适应关系核对
-/
def check_64cbf5323ab4_22 : Rule := ⟨"志愿服务组织安排志愿者参与志愿服务活动，", .relation, "与", "志愿者的年龄、知识、技能和身体状况", "相适应"⟩
theorem rule_64cbf5323ab4_22 (e : Evidence) :
    review check_64cbf5323ab4_22 e = .met ↔ fulfilled check_64cbf5323ab4_22 e :=
  met_iff check_64cbf5323ab4_22 e
example : tests check_64cbf5323ab4_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第二十六条（节选）　实施行政处罚，应当依照《中华人民共和国行政处罚法》的有关规定执行。
遵照依据核对
-/
def check_808fd3eea8c1_26 : Rule := ⟨"实施行政处罚，", .source, "依照", "《中华人民共和国行政处罚法》的有关规定", "执行"⟩
theorem rule_808fd3eea8c1_26 (e : Evidence) :
    review check_808fd3eea8c1_26 e = .met ↔ fulfilled check_808fd3eea8c1_26 e :=
  met_iff check_808fd3eea8c1_26 e
example : tests check_808fd3eea8c1_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第九条（节选）　省、市、县人民政府应当结合本省路网规划，统筹安排通往旅游景区的交通项目，
结合情形核对
-/
def check_590508e1bd80_9 : Rule := ⟨"省、市、县人民政府", .circumstance, "结合", "本省路网规划", "统筹安排通往旅游景区的交通项目"⟩
theorem rule_590508e1bd80_9 (e : Evidence) :
    review check_590508e1bd80_9 e = .met ↔ fulfilled check_590508e1bd80_9 e :=
  met_iff check_590508e1bd80_9 e
example : tests check_590508e1bd80_9 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第八条（节选）　市人民政府应当根据城乡规划和机动车污染物排放总量情况，合理控制本行政区域的机动车保有量。
遵照依据核对
-/
def check_0d77b392756f_8 : Rule := ⟨"市人民政府", .source, "根据", "城乡规划和机动车污染物排放总量情况", "合理控制本行政区域的机动车保有量"⟩
theorem rule_0d77b392756f_8 (e : Evidence) :
    review check_0d77b392756f_8 e = .met ↔ fulfilled check_0d77b392756f_8 e :=
  met_iff check_0d77b392756f_8 e
example : tests check_0d77b392756f_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十一条（节选）　水土保持总体规划应当与土地利用总体规划、水资源规划、城乡建设规划和环境保护规划等相协调。
协调关系核对
-/
def check_f7223c0aa50d_11 : Rule := ⟨"水土保持总体规划", .relation, "与", "土地利用总体规划、水资源规划、城乡建设规划和环境保护规划等", "相协调"⟩
theorem rule_f7223c0aa50d_11 (e : Evidence) :
    review check_f7223c0aa50d_11 e = .met ↔ fulfilled check_f7223c0aa50d_11 e :=
  met_iff check_f7223c0aa50d_11 e
example : tests check_f7223c0aa50d_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第六条（节选）　省水文机构应当根据全省水文事业发展规划以及国家水文技术标准、规范和规程，组织编制全省水文站网建设、水文基础设施建设、水文信息化建设等水文专业规划，
遵照依据核对
-/
def check_5448d1d67fce_6 : Rule := ⟨"省水文机构", .source, "根据", "全省水文事业发展规划以及国家水文技术标准、规范和规程", "组织编制全省水文站网建设、水文基础设施建设、水文信息化建设等水文专业规划"⟩
theorem rule_5448d1d67fce_6 (e : Evidence) :
    review check_5448d1d67fce_6 e = .met ↔ fulfilled check_5448d1d67fce_6 e :=
  met_iff check_5448d1d67fce_6 e
example : tests check_5448d1d67fce_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第八条（节选）　省人民政府应当通过受益者（资源开发者）付费、资源有偿使用、财政转移支付、对口协作、产业转移、人才培训、共建园区等方式，建立健全对位于饮用水水源保护区，
明示途径核对
-/
def check_759fe2726129_8 : Rule := ⟨"省人民政府", .means, "通过", "受益者（资源开发者）付费、资源有偿使用、财政转移支付、对口协作、产业转移、人才培训、共建园区等方式", "建立健全对位于饮用水水源保护区"⟩
theorem rule_759fe2726129_8 (e : Evidence) :
    review check_759fe2726129_8 e = .met ↔ fulfilled check_759fe2726129_8 e :=
  met_iff check_759fe2726129_8 e
example : tests check_759fe2726129_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十条（节选）　沿河湖土地开发利用和产业布局，应当与岸线分区管控要求相衔接。
衔接关系核对
-/
def check_5f86fcfe0080_20 : Rule := ⟨"沿河湖土地开发利用和产业布局，", .relation, "与", "岸线分区管控要求", "相衔接"⟩
theorem rule_5f86fcfe0080_20 (e : Evidence) :
    review check_5f86fcfe0080_20 e = .met ↔ fulfilled check_5f86fcfe0080_20 e :=
  met_iff check_5f86fcfe0080_20 e
example : tests check_5f86fcfe0080_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第二十五条（节选）　对本行政区域内拟开采的采区，县水行政主管部门应当根据河道采砂规划制定年度河道采砂实施方案，报制定采砂规划的水行政主管部门批准后实施。
遵照依据核对
-/
def check_5f86fcfe0080_25 : Rule := ⟨"对本行政区域内拟开采的采区，县水行政主管部门", .source, "根据", "河道采砂规划制定年度河道采砂实施方案", "报制定采砂规划的水行政主管部门批准后实施"⟩
theorem rule_5f86fcfe0080_25 (e : Evidence) :
    review check_5f86fcfe0080_25 e = .met ↔ fulfilled check_5f86fcfe0080_25 e :=
  met_iff check_5f86fcfe0080_25 e
example : tests check_5f86fcfe0080_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第七条（节选）　省、市、县人民政府及其有关部门应当按照国家有关规定，对在法治宣传教育工作中做出显著成绩的单位和个人予以表彰。
遵照依据核对
-/
def check_5723ff26baf8_7 : Rule := ⟨"省、市、县人民政府及其有关部门", .source, "按照", "国家有关规定", "对在法治宣传教育工作中做出显著成绩的单位和个人予以表彰"⟩
theorem rule_5723ff26baf8_7 (e : Evidence) :
    review check_5723ff26baf8_7 e = .met ↔ fulfilled check_5723ff26baf8_7 e :=
  met_iff check_5723ff26baf8_7 e
example : tests check_5723ff26baf8_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第二十七条（节选）　工会、共青团、妇联、残联等人民团体和其他群众组织应当结合工作实际和特点，对职工、青少年、妇女儿童、残疾人等群体有针对性地开展法治宣传教育。
结合情形核对
-/
def check_5723ff26baf8_27 : Rule := ⟨"工会、共青团、妇联、残联等人民团体和其他群众组织", .circumstance, "结合", "工作实际和特点", "对职工、青少年、妇女儿童、残疾人等群体有针对性地开展法治宣传教育"⟩
theorem rule_5723ff26baf8_27 (e : Evidence) :
    review check_5723ff26baf8_27 e = .met ↔ fulfilled check_5723ff26baf8_27 e :=
  met_iff check_5723ff26baf8_27 e
example : tests check_5723ff26baf8_27 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第三十一条（节选）　省、市、县人民代表大会及其常务委员会应当通过执法检查、听取和审议专项工作报告、询问、组织代表视察等方式，加强对法治宣传教育的监督检查。
明示途径核对
-/
def check_5723ff26baf8_31 : Rule := ⟨"省、市、县人民代表大会及其常务委员会", .means, "通过", "执法检查、听取和审议专项工作报告、询问、组织代表视察等方式", "加强对法治宣传教育的监督检查"⟩
theorem rule_5723ff26baf8_31 (e : Evidence) :
    review check_5723ff26baf8_31 e = .met ↔ fulfilled check_5723ff26baf8_31 e :=
  met_iff check_5723ff26baf8_31 e
example : tests check_5723ff26baf8_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第二十八条（节选）　实施行政处罚，应当按照《中华人民共和国行政处罚法》的有关规定执行。
遵照依据核对
-/
def check_e67428e3329d_28 : Rule := ⟨"实施行政处罚，", .source, "按照", "《中华人民共和国行政处罚法》的有关规定", "执行"⟩
theorem rule_e67428e3329d_28 (e : Evidence) :
    review check_e67428e3329d_28 e = .met ↔ fulfilled check_e67428e3329d_28 e :=
  met_iff check_e67428e3329d_28 e
example : tests check_e67428e3329d_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第十二条（节选）　电信业务经营者和专用电信网单位必须按照《统计法》及国家有关规定，如实按期向省电信管理机构报送统计资料，
遵照依据核对
-/
def check_d7c453eee350_12 : Rule := ⟨"电信业务经营者和专用电信网单位", .source, "按照", "《统计法》及国家有关规定", "如实按期向省电信管理机构报送统计资料"⟩
theorem rule_d7c453eee350_12 (e : Evidence) :
    review check_d7c453eee350_12 e = .met ↔ fulfilled check_d7c453eee350_12 e :=
  met_iff check_d7c453eee350_12 e
example : tests check_d7c453eee350_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十八条（节选）　畜禽定点屠宰厂、点应当按照国家肉品品质检验规程进行肉品品质检验。
遵照依据核对
-/
def check_c7178334f4ab_18 : Rule := ⟨"畜禽定点屠宰厂、点", .source, "按照", "国家肉品品质检验规程", "进行肉品品质检验"⟩
theorem rule_c7178334f4ab_18 (e : Evidence) :
    review check_c7178334f4ab_18 e = .met ↔ fulfilled check_c7178334f4ab_18 e :=
  met_iff check_c7178334f4ab_18 e
example : tests check_c7178334f4ab_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第二十二条（节选）　工会、共青团、妇联、残联等人民团体和其他组织应当结合行业特点和特定群体的法律需求，因地制宜开展经常性有特点的法治宣传教育，
结合情形核对
-/
def check_6eb7027b236e_22 : Rule := ⟨"工会、共青团、妇联、残联等人民团体和其他组织", .circumstance, "结合", "行业特点和特定群体的法律需求", "因地制宜开展经常性有特点的法治宣传教育"⟩
theorem rule_6eb7027b236e_22 (e : Evidence) :
    review check_6eb7027b236e_22 e = .met ↔ fulfilled check_6eb7027b236e_22 e :=
  met_iff check_6eb7027b236e_22 e
example : tests check_6eb7027b236e_22 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第五十一条（节选）　省、市、县人民代表大会及其常务委员会应当通过执法检查、听取和审议专项工作报告、询问和质询、组织代表视察等方式，加强对矛盾纠纷多元预防化解工作的监督检查。
明示途径核对
-/
def check_6eb7027b236e_51 : Rule := ⟨"省、市、县人民代表大会及其常务委员会", .means, "通过", "执法检查、听取和审议专项工作报告、询问和质询、组织代表视察等方式", "加强对矛盾纠纷多元预防化解工作的监督检查"⟩
theorem rule_6eb7027b236e_51 (e : Evidence) :
    review check_6eb7027b236e_51 e = .met ↔ fulfilled check_6eb7027b236e_51 e :=
  met_iff check_6eb7027b236e_51 e
example : tests check_6eb7027b236e_51 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第九条（节选）　省知识产权主管部门应当按照国家有关规定，为重点发展产业和战略性新兴产业提供专利优先审查通道。
遵照依据核对
-/
def check_250f920bf3a6_9 : Rule := ⟨"省知识产权主管部门", .source, "按照", "国家有关规定", "为重点发展产业和战略性新兴产业提供专利优先审查通道"⟩
theorem rule_250f920bf3a6_9 (e : Evidence) :
    review check_250f920bf3a6_9 e = .met ↔ fulfilled check_250f920bf3a6_9 e :=
  met_iff check_250f920bf3a6_9 e
example : tests check_250f920bf3a6_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第七条（节选）　工会、共青团、妇联应当结合各自工作对象的特点，重点加强对青少年群体的禁毒宣传教育。
结合情形核对
-/
def check_cb6b65fc9be5_7 : Rule := ⟨"工会、共青团、妇联", .circumstance, "结合", "各自工作对象的特点", "重点加强对青少年群体的禁毒宣传教育"⟩
theorem rule_cb6b65fc9be5_7 (e : Evidence) :
    review check_cb6b65fc9be5_7 e = .met ↔ fulfilled check_cb6b65fc9be5_7 e :=
  met_iff check_cb6b65fc9be5_7 e
example : tests check_cb6b65fc9be5_7 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十二条（节选）　学会、协会、研究会应当按照其章程开展活动，
遵照依据核对
-/
def check_a273af02f0cb_22 : Rule := ⟨"学会、协会、研究会", .source, "按照", "其章程", "开展活动"⟩
theorem rule_a273af02f0cb_22 (e : Evidence) :
    review check_a273af02f0cb_22 e = .met ↔ fulfilled check_a273af02f0cb_22 e :=
  met_iff check_a273af02f0cb_22 e
example : tests check_a273af02f0cb_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第二十六条（节选）　省、市、县人民政府及其有关部门应当通过购买服务等方式支持科技服务机构发展。
明示途径核对
-/
def check_7cb127f765c1_26 : Rule := ⟨"省、市、县人民政府及其有关部门", .means, "通过", "购买服务等方式", "支持科技服务机构发展"⟩
theorem rule_7cb127f765c1_26 (e : Evidence) :
    review check_7cb127f765c1_26 e = .met ↔ fulfilled check_7cb127f765c1_26 e :=
  met_iff check_7cb127f765c1_26 e
example : tests check_7cb127f765c1_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十四条（节选）　新闻媒体应当按照相关规定，对突发事件进行及时、客观、真实的报道。
遵照依据核对
-/
def check_d8ce8b1f2201_34 : Rule := ⟨"新闻媒体", .source, "按照", "相关规定", "对突发事件进行及时、客观、真实的报道"⟩
theorem rule_d8ce8b1f2201_34 (e : Evidence) :
    review check_d8ce8b1f2201_34 e = .met ↔ fulfilled check_d8ce8b1f2201_34 e :=
  met_iff check_d8ce8b1f2201_34 e
example : tests check_d8ce8b1f2201_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第三十六条（节选）　省、市、县人民政府应当结合本地实际，制定支持绿色建筑建设、购买及运营扶持奖励政策。
结合情形核对
-/
def check_bed2fa4b6c06_36 : Rule := ⟨"省、市、县人民政府", .circumstance, "结合", "本地实际", "制定支持绿色建筑建设、购买及运营扶持奖励政策"⟩
theorem rule_bed2fa4b6c06_36 (e : Evidence) :
    review check_bed2fa4b6c06_36 e = .met ↔ fulfilled check_bed2fa4b6c06_36 e :=
  met_iff check_bed2fa4b6c06_36 e
example : tests check_bed2fa4b6c06_36 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十六条（节选）　省、市、县人民政府及其有关部门应当按照国家扶持行业目录，制定发展老龄产业的扶持政策，
遵照依据核对
-/
def check_02b3454c6206_36 : Rule := ⟨"省、市、县人民政府及其有关部门", .source, "按照", "国家扶持行业目录", "制定发展老龄产业的扶持政策"⟩
theorem rule_02b3454c6206_36 (e : Evidence) :
    review check_02b3454c6206_36 e = .met ↔ fulfilled check_02b3454c6206_36 e :=
  met_iff check_02b3454c6206_36 e
example : tests check_02b3454c6206_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十二条（节选）　省、市、县人民政府在制定城乡总体规划和控制性详细规划时，应当按照老年人口数量和分布情况，将养老服务设施纳入城乡社区配套设施建设规划，
遵照依据核对
-/
def check_02b3454c6206_42 : Rule := ⟨"省、市、县人民政府在制定城乡总体规划和控制性详细规划时，", .source, "按照", "老年人口数量和分布情况", "将养老服务设施纳入城乡社区配套设施建设规划"⟩
theorem rule_02b3454c6206_42 (e : Evidence) :
    review check_02b3454c6206_42 e = .met ↔ fulfilled check_02b3454c6206_42 e :=
  met_iff check_02b3454c6206_42 e
example : tests check_02b3454c6206_42 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十七条（节选）　用工单位应当按照同工同酬原则，对被派遣职工与本单位同类岗位的职工实行相同的劳动报酬分配办法。
遵照依据核对
-/
def check_8c9a21e0286c_27 : Rule := ⟨"用工单位", .source, "按照", "同工同酬原则", "对被派遣职工与本单位同类岗位的职工实行相同的劳动报酬分配办法"⟩
theorem rule_8c9a21e0286c_27 (e : Evidence) :
    review check_8c9a21e0286c_27 e = .met ↔ fulfilled check_8c9a21e0286c_27 e :=
  met_iff check_8c9a21e0286c_27 e
example : tests check_8c9a21e0286c_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十九条（节选）　劳务派遣单位跨地区派遣职工的，被派遣职工享有的劳动报酬和劳动条件，应当按照用工单位所在地的标准执行。
遵照依据核对
-/
def check_8c9a21e0286c_29 : Rule := ⟨"劳务派遣单位跨地区派遣职工的，被派遣职工享有的劳动报酬和劳动条件，", .source, "按照", "用工单位所在地的标准", "执行"⟩
theorem rule_8c9a21e0286c_29 (e : Evidence) :
    review check_8c9a21e0286c_29 e = .met ↔ fulfilled check_8c9a21e0286c_29 e :=
  met_iff check_8c9a21e0286c_29 e
example : tests check_8c9a21e0286c_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第十五条（节选）　行政执法机关行使自由裁量权时，对当事人的处罚应当与其过错相适应，
适应关系核对
-/
def check_3c0159d4cd24_15 : Rule := ⟨"行政执法机关行使自由裁量权时，对当事人的处罚", .relation, "与", "其过错", "相适应"⟩
theorem rule_3c0159d4cd24_15 (e : Evidence) :
    review check_3c0159d4cd24_15 e = .met ↔ fulfilled check_3c0159d4cd24_15 e :=
  met_iff check_3c0159d4cd24_15 e
example : tests check_3c0159d4cd24_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第四十三条（节选）　行政执法机关及其行政执法人员在行政执法活动中侵犯公民、法人和其他组织合法权益，给公民、法人和其他组织的人身权、财产权造成损害的，应当按照《中华人民共和国国家赔偿法》予以赔偿。
遵照依据核对
-/
def check_3c0159d4cd24_43 : Rule := ⟨"行政执法机关及其行政执法人员在行政执法活动中侵犯公民、法人和其他组织合法权益，给公民、法人和其他组织的人身权、财产权造成损害的，", .source, "按照", "《中华人民共和国国家赔偿法》", "予以赔偿"⟩
theorem rule_3c0159d4cd24_43 (e : Evidence) :
    review check_3c0159d4cd24_43 e = .met ↔ fulfilled check_3c0159d4cd24_43 e :=
  met_iff check_3c0159d4cd24_43 e
example : tests check_3c0159d4cd24_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第九条（节选）　防沙治沙规划应当与土地利用总体规划、水资源综合规划、生态建设规划相衔接。
衔接关系核对
-/
def check_d260a09f575a_9 : Rule := ⟨"防沙治沙规划", .relation, "与", "土地利用总体规划、水资源综合规划、生态建设规划", "相衔接"⟩
theorem rule_d260a09f575a_9 (e : Evidence) :
    review check_d260a09f575a_9 e = .met ↔ fulfilled check_d260a09f575a_9 e :=
  met_iff check_d260a09f575a_9 e
example : tests check_d260a09f575a_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第二十二条（节选）　省及沙化土地所在地区的县以上人民政府应当采取有效措施，鼓励发展替代燃料，
明示途径核对
-/
def check_d260a09f575a_22 : Rule := ⟨"省及沙化土地所在地区的县以上人民政府", .means, "采取", "有效措施", "鼓励发展替代燃料"⟩
theorem rule_d260a09f575a_22 (e : Evidence) :
    review check_d260a09f575a_22 e = .met ↔ fulfilled check_d260a09f575a_22 e :=
  met_iff check_d260a09f575a_22 e
example : tests check_d260a09f575a_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第三十条（节选）　报刊、广播、电视和网络等媒体应当通过专题、专栏和公益广告等形式，宣传、普及非物质文化遗产相关知识，
明示途径核对
-/
def check_2465e5b3a339_30 : Rule := ⟨"报刊、广播、电视和网络等媒体", .means, "通过", "专题、专栏和公益广告等形式", "宣传、普及非物质文化遗产相关知识"⟩
theorem rule_2465e5b3a339_30 (e : Evidence) :
    review check_2465e5b3a339_30 e = .met ↔ fulfilled check_2465e5b3a339_30 e :=
  met_iff check_2465e5b3a339_30 e
example : tests check_2465e5b3a339_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第三十一条（节选）　对有效发挥传承、展示、研究、传播作用的组织和场所，文化主管部门应当采取命名、挂牌等方式给予表彰。
明示途径核对
-/
def check_2465e5b3a339_31 : Rule := ⟨"对有效发挥传承、展示、研究、传播作用的组织和场所，文化主管部门", .means, "采取", "命名、挂牌等方式", "给予表彰"⟩
theorem rule_2465e5b3a339_31 (e : Evidence) :
    review check_2465e5b3a339_31 e = .met ↔ fulfilled check_2465e5b3a339_31 e :=
  met_iff check_2465e5b3a339_31 e
example : tests check_2465e5b3a339_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十条（节选）　省、市、县人民政府审计部门应当按照真实、合法和效益的要求，对本级预算执行和其他财政收支情况以及决算草案进行审计监督，
遵照依据核对
-/
def check_1310e570443d_40 : Rule := ⟨"省、市、县人民政府审计部门", .source, "按照", "真实、合法和效益的要求", "对本级预算执行和其他财政收支情况以及决算草案进行审计监督"⟩
theorem rule_1310e570443d_40 (e : Evidence) :
    review check_1310e570443d_40 e = .met ↔ fulfilled check_1310e570443d_40 e :=
  met_iff check_1310e570443d_40 e
example : tests check_1310e570443d_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
