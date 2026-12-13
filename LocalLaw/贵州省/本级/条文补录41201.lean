import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十六条（节选）　产品质量监督检验所需样品，由质量监督或监督检验人员持产品质量监督检验凭证按规定数量向受检单位随机抽取。
地方机构、程序依据及政策事项
-/
-- 限质量监督或监督检验人员须持有的凭证。第一项取「质量监督」这类主体或条件，第二项取「产品质量监督检验凭证」这类对应事项。
def listedPair_aa7ebbb6ff91_16 (scope item : String) : Bool :=
  (["质量监督", "监督检验人员"] : List String).contains scope && (["产品质量监督检验凭证"] : List String).contains item
theorem rule_aa7ebbb6ff91_16 (s i : String) :
    listedPair_aa7ebbb6ff91_16 s i = true ↔ s ∈ (["质量监督", "监督检验人员"] : List String) ∧ i ∈ (["产品质量监督检验凭证"] : List String) := by
  simp only [listedPair_aa7ebbb6ff91_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_aa7ebbb6ff91_16 "质量监督" "产品质量监督检验凭证" = true := by decide
example : listedPair_aa7ebbb6ff91_16 "监督检验人员" "产品质量监督检验凭证" = true := by decide
example : listedPair_aa7ebbb6ff91_16 "质量监督" "未列事项" = false := by decide
example : listedPair_aa7ebbb6ff91_16 "未列对象" "产品质量监督检验凭证" = false := by decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十六条（节选）　常务委员会讨论决定事项，以决议、决定的形式表示；批准地方性法规、自治条例、单行条例，以决议的形式表示。
地方机构、程序依据及政策事项
-/
-- 常委会批准相应规范须使用的形式。第一项取「地方性法规」这类主体或条件，第二项取「决议」这类对应事项。
def listedPair_8e9648ee3ad4_46 (scope item : String) : Bool :=
  (["地方性法规", "自治条例", "单行条例"] : List String).contains scope && (["决议"] : List String).contains item
theorem rule_8e9648ee3ad4_46 (s i : String) :
    listedPair_8e9648ee3ad4_46 s i = true ↔ s ∈ (["地方性法规", "自治条例", "单行条例"] : List String) ∧ i ∈ (["决议"] : List String) := by
  simp only [listedPair_8e9648ee3ad4_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8e9648ee3ad4_46 "地方性法规" "决议" = true := by decide
example : listedPair_8e9648ee3ad4_46 "单行条例" "决议" = true := by decide
example : listedPair_8e9648ee3ad4_46 "地方性法规" "未列事项" = false := by decide
example : listedPair_8e9648ee3ad4_46 "未列对象" "决议" = false := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第十四条（节选）　规模化供水工程应当配备净化消毒设施设备。
地方机构、程序依据及政策事项
-/
-- 首句应配备对象。第一项取「规模化供水工程」这类主体或条件，第二项取「净化消毒设施设备」这类对应事项。
def listedPair_3d1bfafba0a0_14 (scope item : String) : Bool :=
  (["规模化供水工程"] : List String).contains scope && (["净化消毒设施设备"] : List String).contains item
theorem rule_3d1bfafba0a0_14 (s i : String) :
    listedPair_3d1bfafba0a0_14 s i = true ↔ s ∈ (["规模化供水工程"] : List String) ∧ i ∈ (["净化消毒设施设备"] : List String) := by
  simp only [listedPair_3d1bfafba0a0_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3d1bfafba0a0_14 "规模化供水工程" "净化消毒设施设备" = true := by decide
example : listedPair_3d1bfafba0a0_14 "规模化供水工程" "净化消毒设施设备" = true := by decide
example : listedPair_3d1bfafba0a0_14 "规模化供水工程" "未列事项" = false := by decide
example : listedPair_3d1bfafba0a0_14 "未列对象" "净化消毒设施设备" = false := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二十八条（节选）　省、设区的市、自治州的人民代表大会的代表候选人，按选举单位提名产生。
地方机构、程序依据及政策事项
-/
-- 有关层级代表候选人按选举单位提名。第一项取「省」这类主体或条件，第二项取「选举单位」这类对应事项。
def listedPair_e5d95655f0a8_28 (scope item : String) : Bool :=
  (["省", "设区的市", "自治州"] : List String).contains scope && (["选举单位"] : List String).contains item
theorem rule_e5d95655f0a8_28 (s i : String) :
    listedPair_e5d95655f0a8_28 s i = true ↔ s ∈ (["省", "设区的市", "自治州"] : List String) ∧ i ∈ (["选举单位"] : List String) := by
  simp only [listedPair_e5d95655f0a8_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e5d95655f0a8_28 "省" "选举单位" = true := by decide
example : listedPair_e5d95655f0a8_28 "自治州" "选举单位" = true := by decide
example : listedPair_e5d95655f0a8_28 "省" "未列事项" = false := by decide
example : listedPair_e5d95655f0a8_28 "未列对象" "选举单位" = false := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第五十四条（节选）　医疗废物集中处置设施应当按照规定安装在线监测装置或者监控装置，保证正常运行。
地方机构、程序依据及政策事项
-/
-- 规定应安装并正常运行的两类选项。第一项取「医疗废物集中处置设施」这类主体或条件，第二项取「在线监测装置」这类对应事项。
def listedPair_8be41f09ca4b_54 (scope item : String) : Bool :=
  (["医疗废物集中处置设施"] : List String).contains scope && (["在线监测装置", "监控装置"] : List String).contains item
theorem rule_8be41f09ca4b_54 (s i : String) :
    listedPair_8be41f09ca4b_54 s i = true ↔ s ∈ (["医疗废物集中处置设施"] : List String) ∧ i ∈ (["在线监测装置", "监控装置"] : List String) := by
  simp only [listedPair_8be41f09ca4b_54, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8be41f09ca4b_54 "医疗废物集中处置设施" "在线监测装置" = true := by decide
example : listedPair_8be41f09ca4b_54 "医疗废物集中处置设施" "监控装置" = true := by decide
example : listedPair_8be41f09ca4b_54 "医疗废物集中处置设施" "未列事项" = false := by decide
example : listedPair_8be41f09ca4b_54 "未列对象" "监控装置" = false := by decide

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十八条（节选）　土地整治资金来源主要包括：新增建设用地土地有偿使用费、耕地开垦费及指标流转价款、土地复垦费和土地出让金收入用于农业土地开发的部分等。
地方机构、程序依据及政策事项
-/
-- 主要资金来源中的部分项目。第一项取「土地整治资金」这类主体或条件，第二项取「新增建设用地土地有偿使用费」这类对应事项。
def listedPair_02ae5f3ccc9d_18 (scope item : String) : Bool :=
  (["土地整治资金"] : List String).contains scope && (["新增建设用地土地有偿使用费", "耕地开垦费", "指标流转价款", "土地复垦费"] : List String).contains item
theorem rule_02ae5f3ccc9d_18 (s i : String) :
    listedPair_02ae5f3ccc9d_18 s i = true ↔ s ∈ (["土地整治资金"] : List String) ∧ i ∈ (["新增建设用地土地有偿使用费", "耕地开垦费", "指标流转价款", "土地复垦费"] : List String) := by
  simp only [listedPair_02ae5f3ccc9d_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_02ae5f3ccc9d_18 "土地整治资金" "新增建设用地土地有偿使用费" = true := by decide
example : listedPair_02ae5f3ccc9d_18 "土地整治资金" "土地复垦费" = true := by decide
example : listedPair_02ae5f3ccc9d_18 "土地整治资金" "未列事项" = false := by decide
example : listedPair_02ae5f3ccc9d_18 "未列对象" "土地复垦费" = false := by decide

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十一条（节选）　指标流转价款用于新增耕地指标收购储备和实施补充耕地项目，以及土地整治项目库和新增耕地指标库的建设、运行、维护等。
地方机构、程序依据及政策事项
-/
-- 明确列举的支出用途。第一项取「指标流转价款」这类主体或条件，第二项取「新增耕地指标收购储备」这类对应事项。
def listedPair_02ae5f3ccc9d_21 (scope item : String) : Bool :=
  (["指标流转价款"] : List String).contains scope && (["新增耕地指标收购储备", "实施补充耕地项目"] : List String).contains item
theorem rule_02ae5f3ccc9d_21 (s i : String) :
    listedPair_02ae5f3ccc9d_21 s i = true ↔ s ∈ (["指标流转价款"] : List String) ∧ i ∈ (["新增耕地指标收购储备", "实施补充耕地项目"] : List String) := by
  simp only [listedPair_02ae5f3ccc9d_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_02ae5f3ccc9d_21 "指标流转价款" "新增耕地指标收购储备" = true := by decide
example : listedPair_02ae5f3ccc9d_21 "指标流转价款" "实施补充耕地项目" = true := by decide
example : listedPair_02ae5f3ccc9d_21 "指标流转价款" "未列事项" = false := by decide
example : listedPair_02ae5f3ccc9d_21 "未列对象" "实施补充耕地项目" = false := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十三条（节选）　本条例所保护的地质遗迹，是指古生物化石、岩石矿物、宝玉石及其产地，典型地质剖面、地质构造、地质灾害遗迹、冰川遗迹、温泉、瀑布、丹霞以及岩溶洞穴、峡谷、峰林峰丛等珍贵的、不可再生的地质自然遗产。
地方机构、程序依据及政策事项
-/
-- 本条例保护对象举例。第一项取「地质遗迹」这类主体或条件，第二项取「古生物化石」这类对应事项。
def listedPair_fcf593e694bf_23 (scope item : String) : Bool :=
  (["地质遗迹"] : List String).contains scope && (["古生物化石", "岩石矿物", "典型地质剖面", "地质构造", "地质灾害遗迹", "冰川遗迹"] : List String).contains item
theorem rule_fcf593e694bf_23 (s i : String) :
    listedPair_fcf593e694bf_23 s i = true ↔ s ∈ (["地质遗迹"] : List String) ∧ i ∈ (["古生物化石", "岩石矿物", "典型地质剖面", "地质构造", "地质灾害遗迹", "冰川遗迹"] : List String) := by
  simp only [listedPair_fcf593e694bf_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fcf593e694bf_23 "地质遗迹" "古生物化石" = true := by decide
example : listedPair_fcf593e694bf_23 "地质遗迹" "冰川遗迹" = true := by decide
example : listedPair_fcf593e694bf_23 "地质遗迹" "未列事项" = false := by decide
example : listedPair_fcf593e694bf_23 "未列对象" "冰川遗迹" = false := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第三十二条（节选）　下列重要古生物化石不得擅自买卖：（一）正式命名的古生物种属的模式标本；
地方机构、程序依据及政策事项
-/
-- 限第一项重要化石交易限制。第一项取「正式命名的古生物种属的模式标本」这类主体或条件，第二项取「不得擅自买卖」这类对应事项。
def listedPair_fcf593e694bf_32 (scope item : String) : Bool :=
  (["正式命名的古生物种属的模式标本"] : List String).contains scope && (["不得擅自买卖"] : List String).contains item
theorem rule_fcf593e694bf_32 (s i : String) :
    listedPair_fcf593e694bf_32 s i = true ↔ s ∈ (["正式命名的古生物种属的模式标本"] : List String) ∧ i ∈ (["不得擅自买卖"] : List String) := by
  simp only [listedPair_fcf593e694bf_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fcf593e694bf_32 "正式命名的古生物种属的模式标本" "不得擅自买卖" = true := by decide
example : listedPair_fcf593e694bf_32 "正式命名的古生物种属的模式标本" "不得擅自买卖" = true := by decide
example : listedPair_fcf593e694bf_32 "正式命名的古生物种属的模式标本" "未列事项" = false := by decide
example : listedPair_fcf593e694bf_32 "未列对象" "不得擅自买卖" = false := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第三十五条（节选）　出租汽车客运经营权有偿使用费纳入地方财政预算管理，专项用于公共汽车客运承担社会公益服务成本的支出、城市公共交通设施建设、公共汽车更新等。
地方机构、程序依据及政策事项
-/
-- 该项收入纳入的管理体系。第一项取「出租汽车客运经营权有偿使用费」这类主体或条件，第二项取「地方财政预算管理」这类对应事项。
def listedPair_92abd2f60118_35 (scope item : String) : Bool :=
  (["出租汽车客运经营权有偿使用费"] : List String).contains scope && (["地方财政预算管理"] : List String).contains item
theorem rule_92abd2f60118_35 (s i : String) :
    listedPair_92abd2f60118_35 s i = true ↔ s ∈ (["出租汽车客运经营权有偿使用费"] : List String) ∧ i ∈ (["地方财政预算管理"] : List String) := by
  simp only [listedPair_92abd2f60118_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_92abd2f60118_35 "出租汽车客运经营权有偿使用费" "地方财政预算管理" = true := by decide
example : listedPair_92abd2f60118_35 "出租汽车客运经营权有偿使用费" "地方财政预算管理" = true := by decide
example : listedPair_92abd2f60118_35 "出租汽车客运经营权有偿使用费" "未列事项" = false := by decide
example : listedPair_92abd2f60118_35 "未列对象" "地方财政预算管理" = false := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第三十六条（节选）　燃气居民用户应当对自购的燃气燃烧器具、连接管道、阀门、减压阀、防泄漏安全保护装置等设施进行日常安全检查。
地方机构、程序依据及政策事项
-/
-- 仅核对自购设施日常检查责任范围。第一项取「燃气居民用户」这类主体或条件，第二项取「燃气燃烧器具」这类对应事项。
def listedPair_fd9490a6d090_36 (scope item : String) : Bool :=
  (["燃气居民用户"] : List String).contains scope && (["燃气燃烧器具", "连接管道", "阀门", "减压阀", "防泄漏安全保护装置"] : List String).contains item
theorem rule_fd9490a6d090_36 (s i : String) :
    listedPair_fd9490a6d090_36 s i = true ↔ s ∈ (["燃气居民用户"] : List String) ∧ i ∈ (["燃气燃烧器具", "连接管道", "阀门", "减压阀", "防泄漏安全保护装置"] : List String) := by
  simp only [listedPair_fd9490a6d090_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fd9490a6d090_36 "燃气居民用户" "燃气燃烧器具" = true := by decide
example : listedPair_fd9490a6d090_36 "燃气居民用户" "防泄漏安全保护装置" = true := by decide
example : listedPair_fd9490a6d090_36 "燃气居民用户" "未列事项" = false := by decide
example : listedPair_fd9490a6d090_36 "未列对象" "防泄漏安全保护装置" = false := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十六条（节选）　农村妇女享有与男子平等的宅基地使用权。
地方机构、程序依据及政策事项
-/
-- 与男子平等享有的权利。第一项取「农村妇女」这类主体或条件，第二项取「宅基地使用权」这类对应事项。
def listedPair_8c87335f528a_36 (scope item : String) : Bool :=
  (["农村妇女"] : List String).contains scope && (["宅基地使用权"] : List String).contains item
theorem rule_8c87335f528a_36 (s i : String) :
    listedPair_8c87335f528a_36 s i = true ↔ s ∈ (["农村妇女"] : List String) ∧ i ∈ (["宅基地使用权"] : List String) := by
  simp only [listedPair_8c87335f528a_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8c87335f528a_36 "农村妇女" "宅基地使用权" = true := by decide
example : listedPair_8c87335f528a_36 "农村妇女" "宅基地使用权" = true := by decide
example : listedPair_8c87335f528a_36 "农村妇女" "未列事项" = false := by decide
example : listedPair_8c87335f528a_36 "未列对象" "宅基地使用权" = false := by decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十七条（节选）　广播电视覆盖网包括广播电视发射台、转播台、广播电视卫星地球站、卫星地面收转站、微波台（站）、收讯台、监测台（站）及有线广播、有线电视传输网络等。
地方机构、程序依据及政策事项
-/
-- 覆盖网明列的组成类别。第一项取「广播电视覆盖网」这类主体或条件，第二项取「广播电视发射台」这类对应事项。
def listedPair_375899f30040_17 (scope item : String) : Bool :=
  (["广播电视覆盖网"] : List String).contains scope && (["广播电视发射台", "转播台", "广播电视卫星地球站", "卫星地面收转站", "微波台（站）", "收讯台", "监测台（站）"] : List String).contains item
theorem rule_375899f30040_17 (s i : String) :
    listedPair_375899f30040_17 s i = true ↔ s ∈ (["广播电视覆盖网"] : List String) ∧ i ∈ (["广播电视发射台", "转播台", "广播电视卫星地球站", "卫星地面收转站", "微波台（站）", "收讯台", "监测台（站）"] : List String) := by
  simp only [listedPair_375899f30040_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_375899f30040_17 "广播电视覆盖网" "广播电视发射台" = true := by decide
example : listedPair_375899f30040_17 "广播电视覆盖网" "监测台（站）" = true := by decide
example : listedPair_375899f30040_17 "广播电视覆盖网" "未列事项" = false := by decide
example : listedPair_375899f30040_17 "未列对象" "监测台（站）" = false := by decide

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十二条（节选）　一窗通办和全省通办的政务服务事项,受理或者不予受理的书面凭证由办事指南明确的办理机构出具。
地方机构、程序依据及政策事项
-/
-- 受理或不予受理书面凭证的出具主体。第一项取「一窗通办」这类主体或条件，第二项取「办事指南明确的办理机构」这类对应事项。
def listedPair_8c04426c8c57_42 (scope item : String) : Bool :=
  (["一窗通办", "全省通办"] : List String).contains scope && (["办事指南明确的办理机构"] : List String).contains item
theorem rule_8c04426c8c57_42 (s i : String) :
    listedPair_8c04426c8c57_42 s i = true ↔ s ∈ (["一窗通办", "全省通办"] : List String) ∧ i ∈ (["办事指南明确的办理机构"] : List String) := by
  simp only [listedPair_8c04426c8c57_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8c04426c8c57_42 "一窗通办" "办事指南明确的办理机构" = true := by decide
example : listedPair_8c04426c8c57_42 "全省通办" "办事指南明确的办理机构" = true := by decide
example : listedPair_8c04426c8c57_42 "一窗通办" "未列事项" = false := by decide
example : listedPair_8c04426c8c57_42 "未列对象" "办事指南明确的办理机构" = false := by decide

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十七条（节选）　为保障射电望远镜正常运行必备的电磁环境划定的保护区域为射电望远镜电磁波宁静区（以下简称电磁波宁静区），电磁波宁静区由核心区、中间区和边远区组成。
地方机构、程序依据及政策事项
-/
-- 保障正常运行所划电磁环境保护区域的名称。第一项取「射电望远镜」这类主体或条件，第二项取「电磁波宁静区」这类对应事项。
def listedPair_930d5c4b7697_17 (scope item : String) : Bool :=
  (["射电望远镜"] : List String).contains scope && (["电磁波宁静区"] : List String).contains item
theorem rule_930d5c4b7697_17 (s i : String) :
    listedPair_930d5c4b7697_17 s i = true ↔ s ∈ (["射电望远镜"] : List String) ∧ i ∈ (["电磁波宁静区"] : List String) := by
  simp only [listedPair_930d5c4b7697_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_930d5c4b7697_17 "射电望远镜" "电磁波宁静区" = true := by decide
example : listedPair_930d5c4b7697_17 "射电望远镜" "电磁波宁静区" = true := by decide
example : listedPair_930d5c4b7697_17 "射电望远镜" "未列事项" = false := by decide
example : listedPair_930d5c4b7697_17 "未列对象" "电磁波宁静区" = false := by decide

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十四条（节选）　网信、公安、教育、文化和旅游、新闻出版、广播电视、电影等部门组织做好未成年人网络保护工作的宣传教育、监督检查，加强对未成年人正确世界观、人生观、价值观的引导，依法惩处利用网络从事危害未成年人身心健康的活动，提升未成年人对网络信息的甄别能力，提高未成年人的网络素养，为未成年人提供安全、健康的网络环境。
地方机构、程序依据及政策事项
-/
-- 未成年人网络保护的部门工作范围。第一项取「网信」这类主体或条件，第二项取「宣传教育」这类对应事项。
def listedPair_89d8fa268aac_44 (scope item : String) : Bool :=
  (["网信", "公安", "教育", "文化和旅游", "新闻出版", "广播电视", "电影"] : List String).contains scope && (["宣传教育", "监督检查"] : List String).contains item
theorem rule_89d8fa268aac_44 (s i : String) :
    listedPair_89d8fa268aac_44 s i = true ↔ s ∈ (["网信", "公安", "教育", "文化和旅游", "新闻出版", "广播电视", "电影"] : List String) ∧ i ∈ (["宣传教育", "监督检查"] : List String) := by
  simp only [listedPair_89d8fa268aac_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_89d8fa268aac_44 "网信" "宣传教育" = true := by decide
example : listedPair_89d8fa268aac_44 "电影" "监督检查" = true := by decide
example : listedPair_89d8fa268aac_44 "网信" "未列事项" = false := by decide
example : listedPair_89d8fa268aac_44 "未列对象" "监督检查" = false := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第七条（节选）　农贸市场、废旧物品收购站、旅游景区、餐馆、商店、酒店等场所的管理者、经营者，负责各自范围内的清洁卫生工作。
地方机构、程序依据及政策事项
-/
-- 各自在相应场所范围内对清洁卫生负责。第一项取「农贸市场」这类主体或条件，第二项取「管理者」这类对应事项。
def listedPair_11dd5901e280_7 (scope item : String) : Bool :=
  (["农贸市场", "废旧物品收购站", "旅游景区", "餐馆", "商店", "酒店"] : List String).contains scope && (["管理者", "经营者"] : List String).contains item
theorem rule_11dd5901e280_7 (s i : String) :
    listedPair_11dd5901e280_7 s i = true ↔ s ∈ (["农贸市场", "废旧物品收购站", "旅游景区", "餐馆", "商店", "酒店"] : List String) ∧ i ∈ (["管理者", "经营者"] : List String) := by
  simp only [listedPair_11dd5901e280_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_11dd5901e280_7 "农贸市场" "管理者" = true := by decide
example : listedPair_11dd5901e280_7 "酒店" "经营者" = true := by decide
example : listedPair_11dd5901e280_7 "农贸市场" "未列事项" = false := by decide
example : listedPair_11dd5901e280_7 "未列对象" "经营者" = false := by decide

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十一条（节选）　禁止毁林开垦，禁止毁林采石、采砂、采土、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮以及过度修枝等毁林行为。
地方机构、程序依据及政策事项
-/
-- 明列禁令所涉行为。第一项取「毁林」这类主体或条件，第二项取「开垦」这类对应事项。
def listedPair_b2061f3dfb25_11 (scope item : String) : Bool :=
  (["毁林"] : List String).contains scope && (["开垦", "采石", "采砂", "采土", "采种"] : List String).contains item
theorem rule_b2061f3dfb25_11 (s i : String) :
    listedPair_b2061f3dfb25_11 s i = true ↔ s ∈ (["毁林"] : List String) ∧ i ∈ (["开垦", "采石", "采砂", "采土", "采种"] : List String) := by
  simp only [listedPair_b2061f3dfb25_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b2061f3dfb25_11 "毁林" "开垦" = true := by decide
example : listedPair_b2061f3dfb25_11 "毁林" "采种" = true := by decide
example : listedPair_b2061f3dfb25_11 "毁林" "未列事项" = false := by decide
example : listedPair_b2061f3dfb25_11 "未列对象" "采种" = false := by decide

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二条（节选）　森林、林木、林地流转是指森林、林木的所有权人、使用权人或者林地的使用权人，不改变林地所有权性质和用途，依法将森林、林木的所有权、使用权或者林地使用权的全部或者部分转移给他人的行为。
地方机构、程序依据及政策事项
-/
-- 定义中有权流转的主体类别，不含林地所有权。第一项取「森林」这类主体或条件，第二项取「所有权人」这类对应事项。
def listedPair_99079c04de67_2 (scope item : String) : Bool :=
  (["森林", "林木"] : List String).contains scope && (["所有权人", "使用权人"] : List String).contains item
theorem rule_99079c04de67_2 (s i : String) :
    listedPair_99079c04de67_2 s i = true ↔ s ∈ (["森林", "林木"] : List String) ∧ i ∈ (["所有权人", "使用权人"] : List String) := by
  simp only [listedPair_99079c04de67_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99079c04de67_2 "森林" "所有权人" = true := by decide
example : listedPair_99079c04de67_2 "林木" "使用权人" = true := by decide
example : listedPair_99079c04de67_2 "森林" "未列事项" = false := by decide
example : listedPair_99079c04de67_2 "未列对象" "使用权人" = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第十条（节选）　民兵、预备役人员的政治教育采取集中教育与其他教育方式相结合的办法进行，并保证人员、时间、内容的落实。
地方机构、程序依据及政策事项
-/
-- 组织教育时要求落实的事项。第一项取「政治教育」这类主体或条件，第二项取「人员」这类对应事项。
def listedPair_c1eca703cd1d_10 (scope item : String) : Bool :=
  (["政治教育"] : List String).contains scope && (["人员", "时间", "内容"] : List String).contains item
theorem rule_c1eca703cd1d_10 (s i : String) :
    listedPair_c1eca703cd1d_10 s i = true ↔ s ∈ (["政治教育"] : List String) ∧ i ∈ (["人员", "时间", "内容"] : List String) := by
  simp only [listedPair_c1eca703cd1d_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c1eca703cd1d_10 "政治教育" "人员" = true := by decide
example : listedPair_c1eca703cd1d_10 "政治教育" "内容" = true := by decide
example : listedPair_c1eca703cd1d_10 "政治教育" "未列事项" = false := by decide
example : listedPair_c1eca703cd1d_10 "未列对象" "内容" = false := by decide

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第五条（节选）　地方气象事业主要包括：天气和气候监测、信息收集与传输、加工处理与服务系统，气象灾害防御系统，应对气候变化系统，气候资源开发利用和保护，农村气象科技服务网等。
地方机构、程序依据及政策事项
-/
-- 地方气象事业的部分主要内容。第一项取「地方气象事业」这类主体或条件，第二项取「天气和气候监测」这类对应事项。
def listedPair_f284913e1242_5 (scope item : String) : Bool :=
  (["地方气象事业"] : List String).contains scope && (["天气和气候监测", "气象灾害防御系统", "应对气候变化系统"] : List String).contains item
theorem rule_f284913e1242_5 (s i : String) :
    listedPair_f284913e1242_5 s i = true ↔ s ∈ (["地方气象事业"] : List String) ∧ i ∈ (["天气和气候监测", "气象灾害防御系统", "应对气候变化系统"] : List String) := by
  simp only [listedPair_f284913e1242_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f284913e1242_5 "地方气象事业" "天气和气候监测" = true := by decide
example : listedPair_f284913e1242_5 "地方气象事业" "应对气候变化系统" = true := by decide
example : listedPair_f284913e1242_5 "地方气象事业" "未列事项" = false := by decide
example : listedPair_f284913e1242_5 "未列对象" "应对气候变化系统" = false := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十五条（节选）　无偿献血的血液必须用于临床，不得买卖。
地方机构、程序依据及政策事项
-/
-- 唯一法定用途，不涉及具体操作。第一项取「无偿献血的血液」这类主体或条件，第二项取「临床」这类对应事项。
def listedPair_fc22918bcd9f_15 (scope item : String) : Bool :=
  (["无偿献血的血液"] : List String).contains scope && (["临床"] : List String).contains item
theorem rule_fc22918bcd9f_15 (s i : String) :
    listedPair_fc22918bcd9f_15 s i = true ↔ s ∈ (["无偿献血的血液"] : List String) ∧ i ∈ (["临床"] : List String) := by
  simp only [listedPair_fc22918bcd9f_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fc22918bcd9f_15 "无偿献血的血液" "临床" = true := by decide
example : listedPair_fc22918bcd9f_15 "无偿献血的血液" "临床" = true := by decide
example : listedPair_fc22918bcd9f_15 "无偿献血的血液" "未列事项" = false := by decide
example : listedPair_fc22918bcd9f_15 "未列对象" "临床" = false := by decide

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第五条（节选）　科普工作的对象是全体公民，重点是青少年、农村干部群众。
地方机构、程序依据及政策事项
-/
-- 面向全体公民的重点对象。第一项取「科普工作」这类主体或条件，第二项取「青少年」这类对应事项。
def listedPair_6256590e2fc5_5 (scope item : String) : Bool :=
  (["科普工作"] : List String).contains scope && (["青少年", "农村干部群众"] : List String).contains item
theorem rule_6256590e2fc5_5 (s i : String) :
    listedPair_6256590e2fc5_5 s i = true ↔ s ∈ (["科普工作"] : List String) ∧ i ∈ (["青少年", "农村干部群众"] : List String) := by
  simp only [listedPair_6256590e2fc5_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6256590e2fc5_5 "科普工作" "青少年" = true := by decide
example : listedPair_6256590e2fc5_5 "科普工作" "农村干部群众" = true := by decide
example : listedPair_6256590e2fc5_5 "科普工作" "未列事项" = false := by decide
example : listedPair_6256590e2fc5_5 "未列对象" "农村干部群众" = false := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十五条（节选）　本省将红色资源传承弘扬融入贵州文化品牌建设，利用机场、车站、码头以及行业窗口等公共空间开展红色资源宣传。
地方机构、程序依据及政策事项
-/
-- 本省用于宣传的公共空间。第一项取「机场」这类主体或条件，第二项取「红色资源宣传」这类对应事项。
def listedPair_de3c6091d0b1_35 (scope item : String) : Bool :=
  (["机场", "车站", "码头", "行业窗口"] : List String).contains scope && (["红色资源宣传"] : List String).contains item
theorem rule_de3c6091d0b1_35 (s i : String) :
    listedPair_de3c6091d0b1_35 s i = true ↔ s ∈ (["机场", "车站", "码头", "行业窗口"] : List String) ∧ i ∈ (["红色资源宣传"] : List String) := by
  simp only [listedPair_de3c6091d0b1_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_de3c6091d0b1_35 "机场" "红色资源宣传" = true := by decide
example : listedPair_de3c6091d0b1_35 "行业窗口" "红色资源宣传" = true := by decide
example : listedPair_de3c6091d0b1_35 "机场" "未列事项" = false := by decide
example : listedPair_de3c6091d0b1_35 "未列对象" "红色资源宣传" = false := by decide

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二条（节选）　节约能源（以下简称节能）是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，从能源生产到消费的各个环节，降低消耗、减少损失和污染物排放、制止浪费，有效、合理地利用能源。
地方机构、程序依据及政策事项
-/
-- 定义列明的措施条件。第一项取「节约能源」这类主体或条件，第二项取「技术上可行」这类对应事项。
def listedPair_ff441e9bcb99_2 (scope item : String) : Bool :=
  (["节约能源"] : List String).contains scope && (["技术上可行", "经济上合理", "环境和社会可以承受"] : List String).contains item
theorem rule_ff441e9bcb99_2 (s i : String) :
    listedPair_ff441e9bcb99_2 s i = true ↔ s ∈ (["节约能源"] : List String) ∧ i ∈ (["技术上可行", "经济上合理", "环境和社会可以承受"] : List String) := by
  simp only [listedPair_ff441e9bcb99_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff441e9bcb99_2 "节约能源" "技术上可行" = true := by decide
example : listedPair_ff441e9bcb99_2 "节约能源" "环境和社会可以承受" = true := by decide
example : listedPair_ff441e9bcb99_2 "节约能源" "未列事项" = false := by decide
example : listedPair_ff441e9bcb99_2 "未列对象" "环境和社会可以承受" = false := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第七条（节选）　国务院规定范围内的信件寄递业务，由邮政企业专营。
地方机构、程序依据及政策事项
-/
-- 国务院规定范围内业务的专营主体。第一项取「信件寄递业务」这类主体或条件，第二项取「邮政企业」这类对应事项。
def listedPair_9f258ebe6e1e_7 (scope item : String) : Bool :=
  (["信件寄递业务"] : List String).contains scope && (["邮政企业"] : List String).contains item
theorem rule_9f258ebe6e1e_7 (s i : String) :
    listedPair_9f258ebe6e1e_7 s i = true ↔ s ∈ (["信件寄递业务"] : List String) ∧ i ∈ (["邮政企业"] : List String) := by
  simp only [listedPair_9f258ebe6e1e_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9f258ebe6e1e_7 "信件寄递业务" "邮政企业" = true := by decide
example : listedPair_9f258ebe6e1e_7 "信件寄递业务" "邮政企业" = true := by decide
example : listedPair_9f258ebe6e1e_7 "信件寄递业务" "未列事项" = false := by decide
example : listedPair_9f258ebe6e1e_7 "未列对象" "邮政企业" = false := by decide

end LocalLaw.Supplement
