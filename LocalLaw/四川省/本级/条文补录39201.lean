import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第五十六条（节选）　自贸试验区与丝绸之路经济带和二十一世纪海上丝绸之路沿线国家共建多元化经贸合作平台，开展海关、认证认可、标准计量、运输安全、环境保护等方面的合作。
地方制度涉及的职责范围与受益对象
-/
-- 仅判定与原文沿线国家共建经贸平台时的合作范围。第一项取「自贸试验区」这类主体或条件，第二项取「海关」这类对应事项。
def listedPair_ad3144615eaa_56 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["海关", "认证认可", "标准计量", "运输安全", "环境保护"] : List String).contains item
theorem rule_ad3144615eaa_56 (s i : String) :
    listedPair_ad3144615eaa_56 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["海关", "认证认可", "标准计量", "运输安全", "环境保护"] : List String) := by
  simp only [listedPair_ad3144615eaa_56, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_56 "自贸试验区" "海关" = true := by decide
example : listedPair_ad3144615eaa_56 "自贸试验区" "环境保护" = true := by decide
example : listedPair_ad3144615eaa_56 "自贸试验区" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_56 "未列对象" "环境保护" = false := by decide

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十七条（节选）　县、乡（镇）、村农业技术推广工作的专业技术人员的业务水平和工作实绩纳入职称评价体系。
地方制度涉及的职责范围与受益对象
-/
-- 限各级农业技术推广专业人员纳入职称评价的指标。第一项取「县」这类主体或条件，第二项取「业务水平」这类对应事项。
def listedPair_ad07597c7608_27 (scope item : String) : Bool :=
  (["县", "乡（镇）", "村"] : List String).contains scope && (["业务水平", "工作实绩"] : List String).contains item
theorem rule_ad07597c7608_27 (s i : String) :
    listedPair_ad07597c7608_27 s i = true ↔ s ∈ (["县", "乡（镇）", "村"] : List String) ∧ i ∈ (["业务水平", "工作实绩"] : List String) := by
  simp only [listedPair_ad07597c7608_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad07597c7608_27 "县" "业务水平" = true := by decide
example : listedPair_ad07597c7608_27 "村" "工作实绩" = true := by decide
example : listedPair_ad07597c7608_27 "县" "未列事项" = false := by decide
example : listedPair_ad07597c7608_27 "未列对象" "工作实绩" = false := by decide

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二条（节选）　妇女在政治权利、文化教育权益、劳动和社会保障权益、人身权利、婚姻家庭财产权益等方面，与男子一律平等。
地方制度涉及的职责范围与受益对象
-/
-- 限与男子平等的各项权益。第一项取「妇女」这类主体或条件，第二项取「政治权利」这类对应事项。
def listedPair_b7a8eaecd83d_2 (scope item : String) : Bool :=
  (["妇女"] : List String).contains scope && (["政治权利", "文化教育权益", "劳动和社会保障权益", "人身权利", "婚姻家庭财产权益"] : List String).contains item
theorem rule_b7a8eaecd83d_2 (s i : String) :
    listedPair_b7a8eaecd83d_2 s i = true ↔ s ∈ (["妇女"] : List String) ∧ i ∈ (["政治权利", "文化教育权益", "劳动和社会保障权益", "人身权利", "婚姻家庭财产权益"] : List String) := by
  simp only [listedPair_b7a8eaecd83d_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b7a8eaecd83d_2 "妇女" "政治权利" = true := by decide
example : listedPair_b7a8eaecd83d_2 "妇女" "婚姻家庭财产权益" = true := by decide
example : listedPair_b7a8eaecd83d_2 "妇女" "未列事项" = false := by decide
example : listedPair_b7a8eaecd83d_2 "未列对象" "婚姻家庭财产权益" = false := by decide

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十三条（节选）　社会力量所办学校教师工资待遇，由举办者予以保障。
地方制度涉及的职责范围与受益对象
-/
-- 限社会力量所办学校的保障主体。第一项取「教师工资待遇」这类主体或条件，第二项取「举办者」这类对应事项。
def listedPair_76e25cb8a3bc_23 (scope item : String) : Bool :=
  (["教师工资待遇"] : List String).contains scope && (["举办者"] : List String).contains item
theorem rule_76e25cb8a3bc_23 (s i : String) :
    listedPair_76e25cb8a3bc_23 s i = true ↔ s ∈ (["教师工资待遇"] : List String) ∧ i ∈ (["举办者"] : List String) := by
  simp only [listedPair_76e25cb8a3bc_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_76e25cb8a3bc_23 "教师工资待遇" "举办者" = true := by decide
example : listedPair_76e25cb8a3bc_23 "教师工资待遇" "举办者" = true := by decide
example : listedPair_76e25cb8a3bc_23 "教师工资待遇" "未列事项" = false := by decide
example : listedPair_76e25cb8a3bc_23 "未列对象" "举办者" = false := by decide

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十九条（节选）　县、乡两级人民政府为农村中小学教师解决住房提供方便。
地方制度涉及的职责范围与受益对象
-/
-- 限两级人民政府为解决住房提供方便的对象。第一项取「县」这类主体或条件，第二项取「农村中小学教师」这类对应事项。
def listedPair_76e25cb8a3bc_29 (scope item : String) : Bool :=
  (["县", "乡"] : List String).contains scope && (["农村中小学教师"] : List String).contains item
theorem rule_76e25cb8a3bc_29 (s i : String) :
    listedPair_76e25cb8a3bc_29 s i = true ↔ s ∈ (["县", "乡"] : List String) ∧ i ∈ (["农村中小学教师"] : List String) := by
  simp only [listedPair_76e25cb8a3bc_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_76e25cb8a3bc_29 "县" "农村中小学教师" = true := by decide
example : listedPair_76e25cb8a3bc_29 "乡" "农村中小学教师" = true := by decide
example : listedPair_76e25cb8a3bc_29 "县" "未列事项" = false := by decide
example : listedPair_76e25cb8a3bc_29 "未列对象" "农村中小学教师" = false := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十四条（节选）　农村扶贫开发资金用于培育和壮大特色优势产业，改善农村贫困地区基本生产生活条件，提高农村扶贫对象就业和生产能力，帮助农村扶贫对象缓解生产性资金短缺困难以及项目规划和项目管理等方面。
地方制度涉及的职责范围与受益对象
-/
-- 核对明列的资金用途。第一项取「农村扶贫开发资金」这类主体或条件，第二项取「培育和壮大特色优势产业」这类对应事项。
def listedPair_e3cbfb10407a_44 (scope item : String) : Bool :=
  (["农村扶贫开发资金"] : List String).contains scope && (["培育和壮大特色优势产业", "改善农村贫困地区基本生产生活条件"] : List String).contains item
theorem rule_e3cbfb10407a_44 (s i : String) :
    listedPair_e3cbfb10407a_44 s i = true ↔ s ∈ (["农村扶贫开发资金"] : List String) ∧ i ∈ (["培育和壮大特色优势产业", "改善农村贫困地区基本生产生活条件"] : List String) := by
  simp only [listedPair_e3cbfb10407a_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e3cbfb10407a_44 "农村扶贫开发资金" "培育和壮大特色优势产业" = true := by decide
example : listedPair_e3cbfb10407a_44 "农村扶贫开发资金" "改善农村贫困地区基本生产生活条件" = true := by decide
example : listedPair_e3cbfb10407a_44 "农村扶贫开发资金" "未列事项" = false := by decide
example : listedPair_e3cbfb10407a_44 "未列对象" "改善农村贫困地区基本生产生活条件" = false := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十四条（节选）　移民安置规划大纲应当包括：工程建设征地范围，实物调查结果，移民安置任务、去向、标准和农村移民生产安置方式，移民生活水平评价和搬迁后生活水平预测，移民后期扶持政策，淹没线以上受影响范围确定原则，移民安置规划编制原则和先移民后建设安排等内容。
地方制度涉及的职责范围与受益对象
-/
-- 仅译应包含的部分事项。第一项取「移民安置规划大纲」这类主体或条件，第二项取「工程建设征地范围」这类对应事项。
def listedPair_eec87d4dc73c_14 (scope item : String) : Bool :=
  (["移民安置规划大纲"] : List String).contains scope && (["工程建设征地范围", "实物调查结果", "移民安置任务"] : List String).contains item
theorem rule_eec87d4dc73c_14 (s i : String) :
    listedPair_eec87d4dc73c_14 s i = true ↔ s ∈ (["移民安置规划大纲"] : List String) ∧ i ∈ (["工程建设征地范围", "实物调查结果", "移民安置任务"] : List String) := by
  simp only [listedPair_eec87d4dc73c_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eec87d4dc73c_14 "移民安置规划大纲" "工程建设征地范围" = true := by decide
example : listedPair_eec87d4dc73c_14 "移民安置规划大纲" "移民安置任务" = true := by decide
example : listedPair_eec87d4dc73c_14 "移民安置规划大纲" "未列事项" = false := by decide
example : listedPair_eec87d4dc73c_14 "未列对象" "移民安置任务" = false := by decide

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十六条（节选）　人大街道工委的工作经费，纳入市辖区、不设区的市的预算予以保障。
地方制度涉及的职责范围与受益对象
-/
-- 工作经费纳入对应行政区划的预算。第一项取「人大街道工委」这类主体或条件，第二项取「市辖区」这类对应事项。
def listedPair_ea068b789041_16 (scope item : String) : Bool :=
  (["人大街道工委"] : List String).contains scope && (["市辖区", "不设区的市"] : List String).contains item
theorem rule_ea068b789041_16 (s i : String) :
    listedPair_ea068b789041_16 s i = true ↔ s ∈ (["人大街道工委"] : List String) ∧ i ∈ (["市辖区", "不设区的市"] : List String) := by
  simp only [listedPair_ea068b789041_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea068b789041_16 "人大街道工委" "市辖区" = true := by decide
example : listedPair_ea068b789041_16 "人大街道工委" "不设区的市" = true := by decide
example : listedPair_ea068b789041_16 "人大街道工委" "未列事项" = false := by decide
example : listedPair_ea068b789041_16 "未列对象" "不设区的市" = false := by decide

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第十三条（节选）　省广播电视传输覆盖网，由传输广播电视信号的发射台、转播台（含差转台、收转台，下同）、卫星上行站、卫星收转站、微波站、监测台（站）及有线广播电视传输网络等构成。
地方制度涉及的职责范围与受益对象
-/
-- 限传输广播电视信号的台站类别。第一项取「省广播电视传输覆盖网」这类主体或条件，第二项取「发射台」这类对应事项。
def listedPair_e334d9eded5e_13 (scope item : String) : Bool :=
  (["省广播电视传输覆盖网"] : List String).contains scope && (["发射台", "转播台", "差转台", "收转台"] : List String).contains item
theorem rule_e334d9eded5e_13 (s i : String) :
    listedPair_e334d9eded5e_13 s i = true ↔ s ∈ (["省广播电视传输覆盖网"] : List String) ∧ i ∈ (["发射台", "转播台", "差转台", "收转台"] : List String) := by
  simp only [listedPair_e334d9eded5e_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e334d9eded5e_13 "省广播电视传输覆盖网" "发射台" = true := by decide
example : listedPair_e334d9eded5e_13 "省广播电视传输覆盖网" "收转台" = true := by decide
example : listedPair_e334d9eded5e_13 "省广播电视传输覆盖网" "未列事项" = false := by decide
example : listedPair_e334d9eded5e_13 "未列对象" "收转台" = false := by decide

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第十二条（节选）　督学受教育督导机构指派实施教育督导，参加教育督导机构组织的评估监测，完成教育督导机构指派的其他工作。
地方制度涉及的职责范围与受益对象
-/
-- 仅核对受指派的督导工作和原文明列的评估监测任务。第一项取「督学」这类主体或条件，第二项取「实施教育督导」这类对应事项。
def listedPair_caffaa55116a_12 (scope item : String) : Bool :=
  (["督学"] : List String).contains scope && (["实施教育督导", "参加教育督导机构组织的评估监测"] : List String).contains item
theorem rule_caffaa55116a_12 (s i : String) :
    listedPair_caffaa55116a_12 s i = true ↔ s ∈ (["督学"] : List String) ∧ i ∈ (["实施教育督导", "参加教育督导机构组织的评估监测"] : List String) := by
  simp only [listedPair_caffaa55116a_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_caffaa55116a_12 "督学" "实施教育督导" = true := by decide
example : listedPair_caffaa55116a_12 "督学" "参加教育督导机构组织的评估监测" = true := by decide
example : listedPair_caffaa55116a_12 "督学" "未列事项" = false := by decide
example : listedPair_caffaa55116a_12 "未列对象" "参加教育督导机构组织的评估监测" = false := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第九条（节选）　根据自然保护区的典型意义、科学上的重大影响和特殊研究价值，分为国家级、省级、市（地、州）级和县（市）级自然保护区。
地方制度涉及的职责范围与受益对象
-/
-- 核对法定分级类别，具体级别由外部认定。第一项取「自然保护区」这类主体或条件，第二项取「国家级」这类对应事项。
def listedPair_b90efb018fd0_9 (scope item : String) : Bool :=
  (["自然保护区"] : List String).contains scope && (["国家级", "省级", "市（地", "州）级", "县（市）级"] : List String).contains item
theorem rule_b90efb018fd0_9 (s i : String) :
    listedPair_b90efb018fd0_9 s i = true ↔ s ∈ (["自然保护区"] : List String) ∧ i ∈ (["国家级", "省级", "市（地", "州）级", "县（市）级"] : List String) := by
  simp only [listedPair_b90efb018fd0_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b90efb018fd0_9 "自然保护区" "国家级" = true := by decide
example : listedPair_b90efb018fd0_9 "自然保护区" "县（市）级" = true := by decide
example : listedPair_b90efb018fd0_9 "自然保护区" "未列事项" = false := by decide
example : listedPair_b90efb018fd0_9 "未列对象" "县（市）级" = false := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十一条（节选）　监督重大行政执法决定法制审核制度落实情况，主要包括明确法制审核主体、范围、内容、程序、责任等情况，对执法主体、执法权限、执法程序、事实认定、法律适用、执法文书等进行法制审核的情况。
地方制度涉及的职责范围与受益对象
-/
-- 限监督法制审核制度时需明确的事项。第一项取「重大行政执法决定」这类主体或条件，第二项取「法制审核主体」这类对应事项。
def listedPair_1f564556526d_21 (scope item : String) : Bool :=
  (["重大行政执法决定"] : List String).contains scope && (["法制审核主体", "范围", "内容", "程序", "责任"] : List String).contains item
theorem rule_1f564556526d_21 (s i : String) :
    listedPair_1f564556526d_21 s i = true ↔ s ∈ (["重大行政执法决定"] : List String) ∧ i ∈ (["法制审核主体", "范围", "内容", "程序", "责任"] : List String) := by
  simp only [listedPair_1f564556526d_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1f564556526d_21 "重大行政执法决定" "法制审核主体" = true := by decide
example : listedPair_1f564556526d_21 "重大行政执法决定" "责任" = true := by decide
example : listedPair_1f564556526d_21 "重大行政执法决定" "未列事项" = false := by decide
example : listedPair_1f564556526d_21 "未列对象" "责任" = false := by decide

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十八条（节选）　地震应急救援工作遵从指挥机构统一领导、综合协调、分级负责、属地为主的原则。
地方制度涉及的职责范围与受益对象
-/
-- 核对指挥机构统一领导等原文原则。第一项取「地震应急救援工作」这类主体或条件，第二项取「统一领导」这类对应事项。
def listedPair_e6dde9287e30_48 (scope item : String) : Bool :=
  (["地震应急救援工作"] : List String).contains scope && (["统一领导", "综合协调", "分级负责", "属地为主"] : List String).contains item
theorem rule_e6dde9287e30_48 (s i : String) :
    listedPair_e6dde9287e30_48 s i = true ↔ s ∈ (["地震应急救援工作"] : List String) ∧ i ∈ (["统一领导", "综合协调", "分级负责", "属地为主"] : List String) := by
  simp only [listedPair_e6dde9287e30_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e6dde9287e30_48 "地震应急救援工作" "统一领导" = true := by decide
example : listedPair_e6dde9287e30_48 "地震应急救援工作" "属地为主" = true := by decide
example : listedPair_e6dde9287e30_48 "地震应急救援工作" "未列事项" = false := by decide
example : listedPair_e6dde9287e30_48 "未列对象" "属地为主" = false := by decide

end LocalLaw.Supplement
