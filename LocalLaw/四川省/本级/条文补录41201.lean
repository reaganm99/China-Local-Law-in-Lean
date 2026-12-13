import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第九条（节选）　自贸试验区片区管理机构推进改革试点具体工作，决定本片区与自贸试验区改革相关的重大问题；
地方机构、程序依据及政策事项
-/
-- 首段工作职责。第一项取「自贸试验区片区管理机构」这类主体或条件，第二项取「推进改革试点具体工作」这类对应事项。
def listedPair_ad3144615eaa_9 (scope item : String) : Bool :=
  (["自贸试验区片区管理机构"] : List String).contains scope && (["推进改革试点具体工作", "决定本片区与自贸试验区改革相关的重大问题"] : List String).contains item
theorem rule_ad3144615eaa_9 (s i : String) :
    listedPair_ad3144615eaa_9 s i = true ↔ s ∈ (["自贸试验区片区管理机构"] : List String) ∧ i ∈ (["推进改革试点具体工作", "决定本片区与自贸试验区改革相关的重大问题"] : List String) := by
  simp only [listedPair_ad3144615eaa_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad3144615eaa_9 "自贸试验区片区管理机构" "推进改革试点具体工作" = true := by decide
example : listedPair_ad3144615eaa_9 "自贸试验区片区管理机构" "决定本片区与自贸试验区改革相关的重大问题" = true := by decide
example : listedPair_ad3144615eaa_9 "自贸试验区片区管理机构" "未列事项" = false := by decide
example : listedPair_ad3144615eaa_9 "未列对象" "决定本片区与自贸试验区改革相关的重大问题" = false := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十八条（节选）　县级和乡级的人民代表大会的代表名额分配到选区，按选区进行选举。
地方机构、程序依据及政策事项
-/
-- 本级人大代表名额分配与进行选举的单位。第一项取「县级」这类主体或条件，第二项取「选区」这类对应事项。
def listedPair_9dd5f7b353fc_18 (scope item : String) : Bool :=
  (["县级", "乡级"] : List String).contains scope && (["选区"] : List String).contains item
theorem rule_9dd5f7b353fc_18 (s i : String) :
    listedPair_9dd5f7b353fc_18 s i = true ↔ s ∈ (["县级", "乡级"] : List String) ∧ i ∈ (["选区"] : List String) := by
  simp only [listedPair_9dd5f7b353fc_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9dd5f7b353fc_18 "县级" "选区" = true := by decide
example : listedPair_9dd5f7b353fc_18 "乡级" "选区" = true := by decide
example : listedPair_9dd5f7b353fc_18 "县级" "未列事项" = false := by decide
example : listedPair_9dd5f7b353fc_18 "未列对象" "选区" = false := by decide

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第八条（节选）　根据县域农业产业特色、森林资源、草资源、水域资源和水利设施分布等情况，科学合理、因地制宜设置县、乡（镇）或者区域性国家农业技术推广机构。
地方机构、程序依据及政策事项
-/
-- 因地制宜设置推广机构的考虑因素。第一项取「县域农业产业特色」这类主体或条件，第二项取「国家农业技术推广机构」这类对应事项。
def listedPair_ad07597c7608_8 (scope item : String) : Bool :=
  (["县域农业产业特色", "森林资源", "草资源", "水域资源", "水利设施分布"] : List String).contains scope && (["国家农业技术推广机构"] : List String).contains item
theorem rule_ad07597c7608_8 (s i : String) :
    listedPair_ad07597c7608_8 s i = true ↔ s ∈ (["县域农业产业特色", "森林资源", "草资源", "水域资源", "水利设施分布"] : List String) ∧ i ∈ (["国家农业技术推广机构"] : List String) := by
  simp only [listedPair_ad07597c7608_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ad07597c7608_8 "县域农业产业特色" "国家农业技术推广机构" = true := by decide
example : listedPair_ad07597c7608_8 "水利设施分布" "国家农业技术推广机构" = true := by decide
example : listedPair_ad07597c7608_8 "县域农业产业特色" "未列事项" = false := by decide
example : listedPair_ad07597c7608_8 "未列对象" "国家农业技术推广机构" = false := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十九条（节选）　《四川省人民代表大会常务委员会关于〈四川省《中华人民共和国土地管理法》实施办法〉第八条第一项的解释》同时废止。
地方机构、程序依据及政策事项
-/
-- 仅指本条列明的四川省人大常委会解释，不废止被解释条款。第一项取「第八条第一项的解释」这类主体或条件，第二项取「同时废止」这类对应事项。
def listedPair_151546df6503_79 (scope item : String) : Bool :=
  (["第八条第一项的解释"] : List String).contains scope && (["同时废止"] : List String).contains item
theorem rule_151546df6503_79 (s i : String) :
    listedPair_151546df6503_79 s i = true ↔ s ∈ (["第八条第一项的解释"] : List String) ∧ i ∈ (["同时废止"] : List String) := by
  simp only [listedPair_151546df6503_79, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_151546df6503_79 "第八条第一项的解释" "同时废止" = true := by decide
example : listedPair_151546df6503_79 "第八条第一项的解释" "同时废止" = true := by decide
example : listedPair_151546df6503_79 "第八条第一项的解释" "未列事项" = false := by decide
example : listedPair_151546df6503_79 "未列对象" "同时废止" = false := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十五条（节选）　养殖生产者应保护水域生态环境，科学确定养殖密度，合理投饵、施肥、使用渔药和渔饲料，不得使用含有毒有害物质的饵料、渔药和渔饲料。
地方机构、程序依据及政策事项
-/
-- 核对保护义务主体及对象。第一项取「养殖生产者」这类主体或条件，第二项取「水域生态环境」这类对应事项。
def listedPair_9fa4ccb2e777_15 (scope item : String) : Bool :=
  (["养殖生产者"] : List String).contains scope && (["水域生态环境"] : List String).contains item
theorem rule_9fa4ccb2e777_15 (s i : String) :
    listedPair_9fa4ccb2e777_15 s i = true ↔ s ∈ (["养殖生产者"] : List String) ∧ i ∈ (["水域生态环境"] : List String) := by
  simp only [listedPair_9fa4ccb2e777_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9fa4ccb2e777_15 "养殖生产者" "水域生态环境" = true := by decide
example : listedPair_9fa4ccb2e777_15 "养殖生产者" "水域生态环境" = true := by decide
example : listedPair_9fa4ccb2e777_15 "养殖生产者" "未列事项" = false := by decide
example : listedPair_9fa4ccb2e777_15 "未列对象" "水域生态环境" = false := by decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第九条（节选）　矿山企业安全工作人员应经矿山企业的主管部门培训合格，具备必要的矿山安全专业知识和矿山安全工作经验，胜任现场安全检查工作。
地方机构、程序依据及政策事项
-/
-- 主管部门培训和知识经验条件。第一项取「矿山企业安全工作人员」这类主体或条件，第二项取「培训合格」这类对应事项。
def listedPair_c96271d04ce1_9 (scope item : String) : Bool :=
  (["矿山企业安全工作人员"] : List String).contains scope && (["培训合格", "矿山安全专业知识", "矿山安全工作经验"] : List String).contains item
theorem rule_c96271d04ce1_9 (s i : String) :
    listedPair_c96271d04ce1_9 s i = true ↔ s ∈ (["矿山企业安全工作人员"] : List String) ∧ i ∈ (["培训合格", "矿山安全专业知识", "矿山安全工作经验"] : List String) := by
  simp only [listedPair_c96271d04ce1_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c96271d04ce1_9 "矿山企业安全工作人员" "培训合格" = true := by decide
example : listedPair_c96271d04ce1_9 "矿山企业安全工作人员" "矿山安全工作经验" = true := by decide
example : listedPair_c96271d04ce1_9 "矿山企业安全工作人员" "未列事项" = false := by decide
example : listedPair_c96271d04ce1_9 "未列对象" "矿山安全工作经验" = false := by decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十六条（节选）　矿山建设工程进行可行性研究和总体设计时，应对矿山开采的安全条件进行论证。
地方机构、程序依据及政策事项
-/
-- 矿山建设工程要求论证的阶段及对象。第一项取「可行性研究」这类主体或条件，第二项取「矿山开采的安全条件」这类对应事项。
def listedPair_c96271d04ce1_16 (scope item : String) : Bool :=
  (["可行性研究", "总体设计"] : List String).contains scope && (["矿山开采的安全条件"] : List String).contains item
theorem rule_c96271d04ce1_16 (s i : String) :
    listedPair_c96271d04ce1_16 s i = true ↔ s ∈ (["可行性研究", "总体设计"] : List String) ∧ i ∈ (["矿山开采的安全条件"] : List String) := by
  simp only [listedPair_c96271d04ce1_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c96271d04ce1_16 "可行性研究" "矿山开采的安全条件" = true := by decide
example : listedPair_c96271d04ce1_16 "总体设计" "矿山开采的安全条件" = true := by decide
example : listedPair_c96271d04ce1_16 "可行性研究" "未列事项" = false := by decide
example : listedPair_c96271d04ce1_16 "未列对象" "矿山开采的安全条件" = false := by decide

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十三条（节选）　损坏草原围栏、牲畜棚圈等设施的，或者破坏人工草地、牧草种子基地和试验示范基地的，应予赔偿。
地方机构、程序依据及政策事项
-/
-- 限损坏对应设施的责任。第一项取「草原围栏」这类主体或条件，第二项取「赔偿」这类对应事项。
def listedPair_ab01a316147c_23 (scope item : String) : Bool :=
  (["草原围栏", "牲畜棚圈"] : List String).contains scope && (["赔偿"] : List String).contains item
theorem rule_ab01a316147c_23 (s i : String) :
    listedPair_ab01a316147c_23 s i = true ↔ s ∈ (["草原围栏", "牲畜棚圈"] : List String) ∧ i ∈ (["赔偿"] : List String) := by
  simp only [listedPair_ab01a316147c_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ab01a316147c_23 "草原围栏" "赔偿" = true := by decide
example : listedPair_ab01a316147c_23 "牲畜棚圈" "赔偿" = true := by decide
example : listedPair_ab01a316147c_23 "草原围栏" "未列事项" = false := by decide
example : listedPair_ab01a316147c_23 "未列对象" "赔偿" = false := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十八条（节选）　高速公路的交通安全管理另行规定。
地方机构、程序依据及政策事项
-/
-- 该类道路交通安全管理的规范安排。第一项取「高速公路」这类主体或条件，第二项取「另行规定」这类对应事项。
def listedPair_89eb25c392be_78 (scope item : String) : Bool :=
  (["高速公路"] : List String).contains scope && (["另行规定"] : List String).contains item
theorem rule_89eb25c392be_78 (s i : String) :
    listedPair_89eb25c392be_78 s i = true ↔ s ∈ (["高速公路"] : List String) ∧ i ∈ (["另行规定"] : List String) := by
  simp only [listedPair_89eb25c392be_78, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_89eb25c392be_78 "高速公路" "另行规定" = true := by decide
example : listedPair_89eb25c392be_78 "高速公路" "另行规定" = true := by decide
example : listedPair_89eb25c392be_78 "高速公路" "未列事项" = false := by decide
example : listedPair_89eb25c392be_78 "未列对象" "另行规定" = false := by decide

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第五条（节选）　使用土地的单位和个人，有防止该土地沙化的义务。
地方机构、程序依据及政策事项
-/
-- 使用土地者承担的一般义务。第一项取「单位」这类主体或条件，第二项取「防止该土地沙化」这类对应事项。
def listedPair_5b0557a60770_5 (scope item : String) : Bool :=
  (["单位", "个人"] : List String).contains scope && (["防止该土地沙化"] : List String).contains item
theorem rule_5b0557a60770_5 (s i : String) :
    listedPair_5b0557a60770_5 s i = true ↔ s ∈ (["单位", "个人"] : List String) ∧ i ∈ (["防止该土地沙化"] : List String) := by
  simp only [listedPair_5b0557a60770_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5b0557a60770_5 "单位" "防止该土地沙化" = true := by decide
example : listedPair_5b0557a60770_5 "个人" "防止该土地沙化" = true := by decide
example : listedPair_5b0557a60770_5 "单位" "未列事项" = false := by decide
example : listedPair_5b0557a60770_5 "未列对象" "防止该土地沙化" = false := by decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第二条（节选）　本条例所称中医药，是包括汉族和少数民族医药在内的我国各民族医药的统称，是反映中华民族对生命、健康和疾病的认识，具有悠久历史传统和独特理论及技术方法的医药学体系。
地方机构、程序依据及政策事项
-/
-- 定义包括的医药来源。第一项取「中医药」这类主体或条件，第二项取「汉族」这类对应事项。
def listedPair_269e820c5cf3_2 (scope item : String) : Bool :=
  (["中医药"] : List String).contains scope && (["汉族", "少数民族"] : List String).contains item
theorem rule_269e820c5cf3_2 (s i : String) :
    listedPair_269e820c5cf3_2 s i = true ↔ s ∈ (["中医药"] : List String) ∧ i ∈ (["汉族", "少数民族"] : List String) := by
  simp only [listedPair_269e820c5cf3_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_269e820c5cf3_2 "中医药" "汉族" = true := by decide
example : listedPair_269e820c5cf3_2 "中医药" "少数民族" = true := by decide
example : listedPair_269e820c5cf3_2 "中医药" "未列事项" = false := by decide
example : listedPair_269e820c5cf3_2 "未列对象" "少数民族" = false := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第七十四条（节选）　省人民代表大会通过的地方性法规，以省人民代表大会公告予以公布。
地方机构、程序依据及政策事项
-/
-- 公布方式。第一项取「省人民代表大会通过的地方性法规」这类主体或条件，第二项取「省人民代表大会公告」这类对应事项。
def listedPair_9e9f764b8b56_74 (scope item : String) : Bool :=
  (["省人民代表大会通过的地方性法规"] : List String).contains scope && (["省人民代表大会公告"] : List String).contains item
theorem rule_9e9f764b8b56_74 (s i : String) :
    listedPair_9e9f764b8b56_74 s i = true ↔ s ∈ (["省人民代表大会通过的地方性法规"] : List String) ∧ i ∈ (["省人民代表大会公告"] : List String) := by
  simp only [listedPair_9e9f764b8b56_74, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9e9f764b8b56_74 "省人民代表大会通过的地方性法规" "省人民代表大会公告" = true := by decide
example : listedPair_9e9f764b8b56_74 "省人民代表大会通过的地方性法规" "省人民代表大会公告" = true := by decide
example : listedPair_9e9f764b8b56_74 "省人民代表大会通过的地方性法规" "未列事项" = false := by decide
example : listedPair_9e9f764b8b56_74 "未列对象" "省人民代表大会公告" = false := by decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十二条（节选）　禁止向耕地、林地、草地等农用地排放、倾倒、堆存重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣、生活垃圾、工业废弃物等。
地方机构、程序依据及政策事项
-/
-- 禁止对所列农用地实施相关行为，限超标污水污泥情形。第一项取「耕地」这类主体或条件，第二项取「排放」这类对应事项。
def listedPair_bc2c28dcaf05_32 (scope item : String) : Bool :=
  (["耕地", "林地", "草地"] : List String).contains scope && (["排放", "倾倒", "堆存"] : List String).contains item
theorem rule_bc2c28dcaf05_32 (s i : String) :
    listedPair_bc2c28dcaf05_32 s i = true ↔ s ∈ (["耕地", "林地", "草地"] : List String) ∧ i ∈ (["排放", "倾倒", "堆存"] : List String) := by
  simp only [listedPair_bc2c28dcaf05_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bc2c28dcaf05_32 "耕地" "排放" = true := by decide
example : listedPair_bc2c28dcaf05_32 "草地" "堆存" = true := by decide
example : listedPair_bc2c28dcaf05_32 "耕地" "未列事项" = false := by decide
example : listedPair_bc2c28dcaf05_32 "未列对象" "堆存" = false := by decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第三十八条（节选）　本条例中有关用语的含义为："地质灾害"，是指由于自然产生和人为诱发的崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等对人民生命和财产安全造成危害的地质现象。
地方机构、程序依据及政策事项
-/
-- 仅核对定义中的灾害类型。第一项取「地质灾害」这类主体或条件，第二项取「崩塌」这类对应事项。
def listedPair_875e9e82cd67_38 (scope item : String) : Bool :=
  (["地质灾害"] : List String).contains scope && (["崩塌", "滑坡", "泥石流", "地面塌陷", "地裂缝", "地面沉降"] : List String).contains item
theorem rule_875e9e82cd67_38 (s i : String) :
    listedPair_875e9e82cd67_38 s i = true ↔ s ∈ (["地质灾害"] : List String) ∧ i ∈ (["崩塌", "滑坡", "泥石流", "地面塌陷", "地裂缝", "地面沉降"] : List String) := by
  simp only [listedPair_875e9e82cd67_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_875e9e82cd67_38 "地质灾害" "崩塌" = true := by decide
example : listedPair_875e9e82cd67_38 "地质灾害" "地面沉降" = true := by decide
example : listedPair_875e9e82cd67_38 "地质灾害" "未列事项" = false := by decide
example : listedPair_875e9e82cd67_38 "未列对象" "地面沉降" = false := by decide

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十四条（节选）　推行房屋建筑和市政基础设施工程施工图设计文件联合审查制度，将消防、人防、雷电防护装置等专项设计的技术审查并入施工图设计文件联合审查，由施工图审查机构统一进行技术审查，分专业出具审查报告，提高审查质量和效率。
地方机构、程序依据及政策事项
-/
-- 施工图联合审查并入的专项设计范围。第一项取「房屋建筑」这类主体或条件，第二项取「消防」这类对应事项。
def listedPair_0173abf23bc5_24 (scope item : String) : Bool :=
  (["房屋建筑", "市政基础设施工程"] : List String).contains scope && (["消防", "人防", "雷电防护装置"] : List String).contains item
theorem rule_0173abf23bc5_24 (s i : String) :
    listedPair_0173abf23bc5_24 s i = true ↔ s ∈ (["房屋建筑", "市政基础设施工程"] : List String) ∧ i ∈ (["消防", "人防", "雷电防护装置"] : List String) := by
  simp only [listedPair_0173abf23bc5_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0173abf23bc5_24 "房屋建筑" "消防" = true := by decide
example : listedPair_0173abf23bc5_24 "市政基础设施工程" "雷电防护装置" = true := by decide
example : listedPair_0173abf23bc5_24 "房屋建筑" "未列事项" = false := by decide
example : listedPair_0173abf23bc5_24 "未列对象" "雷电防护装置" = false := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十四条（节选）　依托国家统一平台，按照区域应用协同需求，与其他省、自治区、直辖市共同促进公共数据共享交换平台建设，支撑区域公共数据共享共用、业务协同和应用场景开发。
地方机构、程序依据及政策事项
-/
-- 依托国家统一平台共同促进的工作。第一项取「其他省」这类主体或条件，第二项取「公共数据共享交换平台建设」这类对应事项。
def listedPair_183c35c39f87_64 (scope item : String) : Bool :=
  (["其他省", "自治区", "直辖市"] : List String).contains scope && (["公共数据共享交换平台建设"] : List String).contains item
theorem rule_183c35c39f87_64 (s i : String) :
    listedPair_183c35c39f87_64 s i = true ↔ s ∈ (["其他省", "自治区", "直辖市"] : List String) ∧ i ∈ (["公共数据共享交换平台建设"] : List String) := by
  simp only [listedPair_183c35c39f87_64, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_183c35c39f87_64 "其他省" "公共数据共享交换平台建设" = true := by decide
example : listedPair_183c35c39f87_64 "直辖市" "公共数据共享交换平台建设" = true := by decide
example : listedPair_183c35c39f87_64 "其他省" "未列事项" = false := by decide
example : listedPair_183c35c39f87_64 "未列对象" "公共数据共享交换平台建设" = false := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第六十七条（节选）　按照国家部署，加快实施"东数西算"工程，与重庆市共同建设全国一体化算力网络国家枢纽节点，优化数据中心和存储算力资源布局，培育国家级数据中心集群，引导数据中心集约化、规模化、绿色化发展，推动算力、算法、数据集约化和服务化创新，加快融入全国一体化大数据中心协同创新体系。
地方机构、程序依据及政策事项
-/
-- 本省共同建设的合作地区与建设对象。第一项取「重庆市」这类主体或条件，第二项取「全国一体化算力网络国家枢纽节点」这类对应事项。
def listedPair_183c35c39f87_67 (scope item : String) : Bool :=
  (["重庆市"] : List String).contains scope && (["全国一体化算力网络国家枢纽节点"] : List String).contains item
theorem rule_183c35c39f87_67 (s i : String) :
    listedPair_183c35c39f87_67 s i = true ↔ s ∈ (["重庆市"] : List String) ∧ i ∈ (["全国一体化算力网络国家枢纽节点"] : List String) := by
  simp only [listedPair_183c35c39f87_67, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_183c35c39f87_67 "重庆市" "全国一体化算力网络国家枢纽节点" = true := by decide
example : listedPair_183c35c39f87_67 "重庆市" "全国一体化算力网络国家枢纽节点" = true := by decide
example : listedPair_183c35c39f87_67 "重庆市" "未列事项" = false := by decide
example : listedPair_183c35c39f87_67 "未列对象" "全国一体化算力网络国家枢纽节点" = false := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十二条（节选）　专业标准化技术委员会是在省、市（州）标准化行政主管部门的指导下，在一定专业领域从事标准化工作的技术组织。
地方机构、程序依据及政策事项
-/
-- 专业领域技术组织的指导机关。第一项取「专业标准化技术委员会」这类主体或条件，第二项取「标准化行政主管部门」这类对应事项。
def listedPair_69bcf05b0150_22 (scope item : String) : Bool :=
  (["专业标准化技术委员会"] : List String).contains scope && (["标准化行政主管部门"] : List String).contains item
theorem rule_69bcf05b0150_22 (s i : String) :
    listedPair_69bcf05b0150_22 s i = true ↔ s ∈ (["专业标准化技术委员会"] : List String) ∧ i ∈ (["标准化行政主管部门"] : List String) := by
  simp only [listedPair_69bcf05b0150_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_69bcf05b0150_22 "专业标准化技术委员会" "标准化行政主管部门" = true := by decide
example : listedPair_69bcf05b0150_22 "专业标准化技术委员会" "标准化行政主管部门" = true := by decide
example : listedPair_69bcf05b0150_22 "专业标准化技术委员会" "未列事项" = false := by decide
example : listedPair_69bcf05b0150_22 "未列对象" "标准化行政主管部门" = false := by decide

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十三条（节选）　专业标准化技术委员会的工作任务是：负责组织提出本专业领域标准化工作的建议；参与本专业国家标准、行业标准和地方标准的制订和修订；
地方机构、程序依据及政策事项
-/
-- 技术委员会参与本专业标准的环节。第一项取「国家标准」这类主体或条件，第二项取「制订」这类对应事项。
def listedPair_69bcf05b0150_23 (scope item : String) : Bool :=
  (["国家标准", "行业标准", "地方标准"] : List String).contains scope && (["制订", "修订"] : List String).contains item
theorem rule_69bcf05b0150_23 (s i : String) :
    listedPair_69bcf05b0150_23 s i = true ↔ s ∈ (["国家标准", "行业标准", "地方标准"] : List String) ∧ i ∈ (["制订", "修订"] : List String) := by
  simp only [listedPair_69bcf05b0150_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_69bcf05b0150_23 "国家标准" "制订" = true := by decide
example : listedPair_69bcf05b0150_23 "地方标准" "修订" = true := by decide
example : listedPair_69bcf05b0150_23 "国家标准" "未列事项" = false := by decide
example : listedPair_69bcf05b0150_23 "未列对象" "修订" = false := by decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十六条（节选）　民用航空无线电台（站）电磁环境保护区域，是指为保障民用航空无线电台（站）正常工作，由民用航空无线电台（站）所在地的空中交通管制部门按照国家相关行业标准或者技术规范划定的地域和空间范围。
地方机构、程序依据及政策事项
-/
-- 限台站所在地主管部门划定保护区域所依据的规范类别。第一项取「空中交通管制部门」这类主体或条件，第二项取「国家相关行业标准」这类对应事项。
def listedPair_1547c0c6a78f_16 (scope item : String) : Bool :=
  (["空中交通管制部门"] : List String).contains scope && (["国家相关行业标准", "技术规范"] : List String).contains item
theorem rule_1547c0c6a78f_16 (s i : String) :
    listedPair_1547c0c6a78f_16 s i = true ↔ s ∈ (["空中交通管制部门"] : List String) ∧ i ∈ (["国家相关行业标准", "技术规范"] : List String) := by
  simp only [listedPair_1547c0c6a78f_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1547c0c6a78f_16 "空中交通管制部门" "国家相关行业标准" = true := by decide
example : listedPair_1547c0c6a78f_16 "空中交通管制部门" "技术规范" = true := by decide
example : listedPair_1547c0c6a78f_16 "空中交通管制部门" "未列事项" = false := by decide
example : listedPair_1547c0c6a78f_16 "未列对象" "技术规范" = false := by decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十八条（节选）　军民合用机场民用部分的净空及电磁环境保护，适用于本条例。
地方机构、程序依据及政策事项
-/
-- 本条例适用的保护事项。第一项取「军民合用机场民用部分」这类主体或条件，第二项取「净空」这类对应事项。
def listedPair_1547c0c6a78f_28 (scope item : String) : Bool :=
  (["军民合用机场民用部分"] : List String).contains scope && (["净空", "电磁环境保护"] : List String).contains item
theorem rule_1547c0c6a78f_28 (s i : String) :
    listedPair_1547c0c6a78f_28 s i = true ↔ s ∈ (["军民合用机场民用部分"] : List String) ∧ i ∈ (["净空", "电磁环境保护"] : List String) := by
  simp only [listedPair_1547c0c6a78f_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1547c0c6a78f_28 "军民合用机场民用部分" "净空" = true := by decide
example : listedPair_1547c0c6a78f_28 "军民合用机场民用部分" "电磁环境保护" = true := by decide
example : listedPair_1547c0c6a78f_28 "军民合用机场民用部分" "未列事项" = false := by decide
example : listedPair_1547c0c6a78f_28 "未列对象" "电磁环境保护" = false := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四十九条（节选）　车辆在公路渡口上、下渡船的过程中发生的事故按照道路交通安全事故处理；公路渡口的渡船在航行、停泊过程中发生的事故按照水上交通安全事故处理。
地方机构、程序依据及政策事项
-/
-- 限公路渡口渡船所列过程的事故处理类别，不含车辆上下渡船。第一项取「航行」这类主体或条件，第二项取「水上交通安全事故」这类对应事项。
def listedPair_034771c40f9d_49 (scope item : String) : Bool :=
  (["航行", "停泊"] : List String).contains scope && (["水上交通安全事故"] : List String).contains item
theorem rule_034771c40f9d_49 (s i : String) :
    listedPair_034771c40f9d_49 s i = true ↔ s ∈ (["航行", "停泊"] : List String) ∧ i ∈ (["水上交通安全事故"] : List String) := by
  simp only [listedPair_034771c40f9d_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_034771c40f9d_49 "航行" "水上交通安全事故" = true := by decide
example : listedPair_034771c40f9d_49 "停泊" "水上交通安全事故" = true := by decide
example : listedPair_034771c40f9d_49 "航行" "未列事项" = false := by decide
example : listedPair_034771c40f9d_49 "未列对象" "水上交通安全事故" = false := by decide

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十一条（节选）　河道采砂许可证分为正本和副本，正本悬挂在采砂现场或者采砂机具上指定位置，副本留存备查。
地方机构、程序依据及政策事项
-/
-- 该省采砂许可证正本悬挂的备选指定位置。第一项取「正本」这类主体或条件，第二项取「采砂现场」这类对应事项。
def listedPair_eed328498255_21 (scope item : String) : Bool :=
  (["正本"] : List String).contains scope && (["采砂现场", "采砂机具"] : List String).contains item
theorem rule_eed328498255_21 (s i : String) :
    listedPair_eed328498255_21 s i = true ↔ s ∈ (["正本"] : List String) ∧ i ∈ (["采砂现场", "采砂机具"] : List String) := by
  simp only [listedPair_eed328498255_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eed328498255_21 "正本" "采砂现场" = true := by decide
example : listedPair_eed328498255_21 "正本" "采砂机具" = true := by decide
example : listedPair_eed328498255_21 "正本" "未列事项" = false := by decide
example : listedPair_eed328498255_21 "未列对象" "采砂机具" = false := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十六条（节选）　举办商贸、展览、文体、演出等具有火灾危险的大型会议或者群众性活动，承办者应当明确消防安全责任分工，按照消防技术标准和管理规定配置消防设施、器材并组织检验、维修，确保完好有效，制定针对性的灭火和应急疏散预案并专门组织演练，保证疏散通道、安全出口和消防车通道畅通。
地方机构、程序依据及政策事项
-/
-- 承办具有火灾危险的大型会议或群众性活动时应明确的事项。第一项取「商贸」这类主体或条件，第二项取「消防安全责任分工」这类对应事项。
def listedPair_f0d06874fe7c_36 (scope item : String) : Bool :=
  (["商贸", "展览", "文体", "演出"] : List String).contains scope && (["消防安全责任分工"] : List String).contains item
theorem rule_f0d06874fe7c_36 (s i : String) :
    listedPair_f0d06874fe7c_36 s i = true ↔ s ∈ (["商贸", "展览", "文体", "演出"] : List String) ∧ i ∈ (["消防安全责任分工"] : List String) := by
  simp only [listedPair_f0d06874fe7c_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f0d06874fe7c_36 "商贸" "消防安全责任分工" = true := by decide
example : listedPair_f0d06874fe7c_36 "演出" "消防安全责任分工" = true := by decide
example : listedPair_f0d06874fe7c_36 "商贸" "未列事项" = false := by decide
example : listedPair_f0d06874fe7c_36 "未列对象" "消防安全责任分工" = false := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十四条（节选）　凡生产经营的蚕种，应当在包装上注明生产单位、生产许可证号、品种、卵量、生产年季、批次、有效期限等，并贴附蚕种质量合格证。
地方机构、程序依据及政策事项
-/
-- 生产经营蚕种的包装标注事项。第一项取「包装」这类主体或条件，第二项取「生产单位」这类对应事项。
def listedPair_d25c6b33b03c_24 (scope item : String) : Bool :=
  (["包装"] : List String).contains scope && (["生产单位", "生产许可证号", "品种", "卵量", "生产年季", "批次", "有效期限"] : List String).contains item
theorem rule_d25c6b33b03c_24 (s i : String) :
    listedPair_d25c6b33b03c_24 s i = true ↔ s ∈ (["包装"] : List String) ∧ i ∈ (["生产单位", "生产许可证号", "品种", "卵量", "生产年季", "批次", "有效期限"] : List String) := by
  simp only [listedPair_d25c6b33b03c_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d25c6b33b03c_24 "包装" "生产单位" = true := by decide
example : listedPair_d25c6b33b03c_24 "包装" "有效期限" = true := by decide
example : listedPair_d25c6b33b03c_24 "包装" "未列事项" = false := by decide
example : listedPair_d25c6b33b03c_24 "未列对象" "有效期限" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三条（节选）　长江防护林体系建设，以长江为主线，以流域水系为单元，通过恢复和增加森林植被，多林种、多树种合理配置，乔灌草并重，网带片点有机结合，建成以防护效益为主的生态经济型林业工程。
地方机构、程序依据及政策事项
-/
-- 建设的组织单元。第一项取「长江防护林体系建设」这类主体或条件，第二项取「流域水系」这类对应事项。
def listedPair_e5ac3e7d973e_3 (scope item : String) : Bool :=
  (["长江防护林体系建设"] : List String).contains scope && (["流域水系"] : List String).contains item
theorem rule_e5ac3e7d973e_3 (s i : String) :
    listedPair_e5ac3e7d973e_3 s i = true ↔ s ∈ (["长江防护林体系建设"] : List String) ∧ i ∈ (["流域水系"] : List String) := by
  simp only [listedPair_e5ac3e7d973e_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e5ac3e7d973e_3 "长江防护林体系建设" "流域水系" = true := by decide
example : listedPair_e5ac3e7d973e_3 "长江防护林体系建设" "流域水系" = true := by decide
example : listedPair_e5ac3e7d973e_3 "长江防护林体系建设" "未列事项" = false := by decide
example : listedPair_e5ac3e7d973e_3 "未列对象" "流域水系" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十四条（节选）　长江防护林体系建设包括人工造林、飞机播种造林、封山育林和低产低效林改造。
地方机构、程序依据及政策事项
-/
-- 列举建设项目。第一项取「长江防护林体系建设」这类主体或条件，第二项取「人工造林」这类对应事项。
def listedPair_e5ac3e7d973e_14 (scope item : String) : Bool :=
  (["长江防护林体系建设"] : List String).contains scope && (["人工造林", "飞机播种造林", "封山育林", "低产低效林改造"] : List String).contains item
theorem rule_e5ac3e7d973e_14 (s i : String) :
    listedPair_e5ac3e7d973e_14 s i = true ↔ s ∈ (["长江防护林体系建设"] : List String) ∧ i ∈ (["人工造林", "飞机播种造林", "封山育林", "低产低效林改造"] : List String) := by
  simp only [listedPair_e5ac3e7d973e_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e5ac3e7d973e_14 "长江防护林体系建设" "人工造林" = true := by decide
example : listedPair_e5ac3e7d973e_14 "长江防护林体系建设" "低产低效林改造" = true := by decide
example : listedPair_e5ac3e7d973e_14 "长江防护林体系建设" "未列事项" = false := by decide
example : listedPair_e5ac3e7d973e_14 "未列对象" "低产低效林改造" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十六条（节选）　长江防护林体系建设以县为单位负责实施，以乡为单位实行项目负责人、技术负责人和施工负责人责任制，保证建设进度和质量。
地方机构、程序依据及政策事项
-/
-- 按乡实行责任制的岗位。第一项取「乡」这类主体或条件，第二项取「项目负责人」这类对应事项。
def listedPair_e5ac3e7d973e_16 (scope item : String) : Bool :=
  (["乡"] : List String).contains scope && (["项目负责人", "技术负责人", "施工负责人"] : List String).contains item
theorem rule_e5ac3e7d973e_16 (s i : String) :
    listedPair_e5ac3e7d973e_16 s i = true ↔ s ∈ (["乡"] : List String) ∧ i ∈ (["项目负责人", "技术负责人", "施工负责人"] : List String) := by
  simp only [listedPair_e5ac3e7d973e_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e5ac3e7d973e_16 "乡" "项目负责人" = true := by decide
example : listedPair_e5ac3e7d973e_16 "乡" "施工负责人" = true := by decide
example : listedPair_e5ac3e7d973e_16 "乡" "未列事项" = false := by decide
example : listedPair_e5ac3e7d973e_16 "未列对象" "施工负责人" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第二十三条（节选）　长江防护林体系建设实行国家投资和群众投资、投劳相结合，鼓励社会团体、经济组织和民间筹资营造长江防护林。
地方机构、程序依据及政策事项
-/
-- 鼓励筹资的主体。第一项取「社会团体」这类主体或条件，第二项取「筹资营造长江防护林」这类对应事项。
def listedPair_e5ac3e7d973e_23 (scope item : String) : Bool :=
  (["社会团体", "经济组织", "民间"] : List String).contains scope && (["筹资营造长江防护林"] : List String).contains item
theorem rule_e5ac3e7d973e_23 (s i : String) :
    listedPair_e5ac3e7d973e_23 s i = true ↔ s ∈ (["社会团体", "经济组织", "民间"] : List String) ∧ i ∈ (["筹资营造长江防护林"] : List String) := by
  simp only [listedPair_e5ac3e7d973e_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e5ac3e7d973e_23 "社会团体" "筹资营造长江防护林" = true := by decide
example : listedPair_e5ac3e7d973e_23 "民间" "筹资营造长江防护林" = true := by decide
example : listedPair_e5ac3e7d973e_23 "社会团体" "未列事项" = false := by decide
example : listedPair_e5ac3e7d973e_23 "未列对象" "筹资营造长江防护林" = false := by decide

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十条（节选）　在不影响长江防护林功能的前提下，鼓励开展林下种植业、养殖业和森林旅游业等多种经营活动。
地方机构、程序依据及政策事项
-/
-- 满足前提时鼓励的经营类型。第一项取「不影响长江防护林功能」这类主体或条件，第二项取「林下种植业」这类对应事项。
def listedPair_e5ac3e7d973e_40 (scope item : String) : Bool :=
  (["不影响长江防护林功能"] : List String).contains scope && (["林下种植业", "养殖业", "森林旅游业"] : List String).contains item
theorem rule_e5ac3e7d973e_40 (s i : String) :
    listedPair_e5ac3e7d973e_40 s i = true ↔ s ∈ (["不影响长江防护林功能"] : List String) ∧ i ∈ (["林下种植业", "养殖业", "森林旅游业"] : List String) := by
  simp only [listedPair_e5ac3e7d973e_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e5ac3e7d973e_40 "不影响长江防护林功能" "林下种植业" = true := by decide
example : listedPair_e5ac3e7d973e_40 "不影响长江防护林功能" "森林旅游业" = true := by decide
example : listedPair_e5ac3e7d973e_40 "不影响长江防护林功能" "未列事项" = false := by decide
example : listedPair_e5ac3e7d973e_40 "未列对象" "森林旅游业" = false := by decide

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十条（节选）　前条（一）项所称企业劳动标准是指：（一）劳动报酬，包括工资标准、最低工资、工资支付办法和增减幅度、延长工作时间付酬标准及特殊情况下工资标准等；
地方机构、程序依据及政策事项
-/
-- 企业劳动标准列举的报酬事项。第一项取「劳动报酬」这类主体或条件，第二项取「工资标准」这类对应事项。
def listedPair_88b13df21348_10 (scope item : String) : Bool :=
  (["劳动报酬"] : List String).contains scope && (["工资标准", "最低工资", "工资支付办法", "延长工作时间付酬"] : List String).contains item
theorem rule_88b13df21348_10 (s i : String) :
    listedPair_88b13df21348_10 s i = true ↔ s ∈ (["劳动报酬"] : List String) ∧ i ∈ (["工资标准", "最低工资", "工资支付办法", "延长工作时间付酬"] : List String) := by
  simp only [listedPair_88b13df21348_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_88b13df21348_10 "劳动报酬" "工资标准" = true := by decide
example : listedPair_88b13df21348_10 "劳动报酬" "延长工作时间付酬" = true := by decide
example : listedPair_88b13df21348_10 "劳动报酬" "未列事项" = false := by decide
example : listedPair_88b13df21348_10 "未列对象" "延长工作时间付酬" = false := by decide

end LocalLaw.Supplement
