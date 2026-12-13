import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第二十三条（节选）　自贸试验区执行国家发布的《自由贸易试验区跨境服务贸易特别管理措施（负面清单）》，扩大优质服务进口，推进服务贸易自由化。
地方制度与区域适用事项
-/
-- 须执行的国家清单。第一项取「自贸试验区」这类主体或条件，第二项取「自由贸易试验区跨境服务贸易特别管理措施（负面清单）」这类对应事项。
def listedPair_c8ed213a6287_23 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["自由贸易试验区跨境服务贸易特别管理措施（负面清单）"] : List String).contains item
theorem rule_c8ed213a6287_23 (s i : String) :
    listedPair_c8ed213a6287_23 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["自由贸易试验区跨境服务贸易特别管理措施（负面清单）"] : List String) := by
  simp only [listedPair_c8ed213a6287_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c8ed213a6287_23 "自贸试验区" "自由贸易试验区跨境服务贸易特别管理措施（负面清单）" = true := by decide
example : listedPair_c8ed213a6287_23 "自贸试验区" "自由贸易试验区跨境服务贸易特别管理措施（负面清单）" = true := by decide
example : listedPair_c8ed213a6287_23 "自贸试验区" "未列事项" = false := by decide
example : listedPair_c8ed213a6287_23 "未列对象" "自由贸易试验区跨境服务贸易特别管理措施（负面清单）" = false := by decide

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第七条（节选）　开发区伊尔克什坦口岸园区和喀什主体园区兵团分区，业务接受开发区管委会的指导，并按要求向其报送项目申报、基础经济数据统计等公文、表格、资料。
地方制度与区域适用事项
-/
-- 业务指导机关。第一项取「伊尔克什坦口岸园区」这类主体或条件，第二项取「开发区管委会」这类对应事项。
def listedPair_71aceb39468a_7 (scope item : String) : Bool :=
  (["伊尔克什坦口岸园区", "喀什主体园区兵团分区"] : List String).contains scope && (["开发区管委会"] : List String).contains item
theorem rule_71aceb39468a_7 (s i : String) :
    listedPair_71aceb39468a_7 s i = true ↔ s ∈ (["伊尔克什坦口岸园区", "喀什主体园区兵团分区"] : List String) ∧ i ∈ (["开发区管委会"] : List String) := by
  simp only [listedPair_71aceb39468a_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_71aceb39468a_7 "伊尔克什坦口岸园区" "开发区管委会" = true := by decide
example : listedPair_71aceb39468a_7 "喀什主体园区兵团分区" "开发区管委会" = true := by decide
example : listedPair_71aceb39468a_7 "伊尔克什坦口岸园区" "未列事项" = false := by decide
example : listedPair_71aceb39468a_7 "未列对象" "开发区管委会" = false := by decide

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十六条（节选）　开发区管委会应借助和发挥对口支援机制作用，吸引社会各方力量参与开发建设。
地方制度与区域适用事项
-/
-- 吸引社会力量参与开发建设的机制。第一项取「开发区管委会」这类主体或条件，第二项取「对口支援机制」这类对应事项。
def listedPair_71aceb39468a_16 (scope item : String) : Bool :=
  (["开发区管委会"] : List String).contains scope && (["对口支援机制"] : List String).contains item
theorem rule_71aceb39468a_16 (s i : String) :
    listedPair_71aceb39468a_16 s i = true ↔ s ∈ (["开发区管委会"] : List String) ∧ i ∈ (["对口支援机制"] : List String) := by
  simp only [listedPair_71aceb39468a_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_71aceb39468a_16 "开发区管委会" "对口支援机制" = true := by decide
example : listedPair_71aceb39468a_16 "开发区管委会" "对口支援机制" = true := by decide
example : listedPair_71aceb39468a_16 "开发区管委会" "未列事项" = false := by decide
example : listedPair_71aceb39468a_16 "未列对象" "对口支援机制" = false := by decide

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第二十四条（节选）　开发区根据实际发展需要，试行有利于促进对外开放和产业结构优化升级的创新业务。
地方制度与区域适用事项
-/
-- 创新业务应有利于实现的目标。第一项取「开发区」这类主体或条件，第二项取「促进对外开放」这类对应事项。
def listedPair_71aceb39468a_24 (scope item : String) : Bool :=
  (["开发区"] : List String).contains scope && (["促进对外开放", "产业结构优化升级"] : List String).contains item
theorem rule_71aceb39468a_24 (s i : String) :
    listedPair_71aceb39468a_24 s i = true ↔ s ∈ (["开发区"] : List String) ∧ i ∈ (["促进对外开放", "产业结构优化升级"] : List String) := by
  simp only [listedPair_71aceb39468a_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_71aceb39468a_24 "开发区" "促进对外开放" = true := by decide
example : listedPair_71aceb39468a_24 "开发区" "产业结构优化升级" = true := by decide
example : listedPair_71aceb39468a_24 "开发区" "未列事项" = false := by decide
example : listedPair_71aceb39468a_24 "未列对象" "产业结构优化升级" = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第九条（节选）　试验区与塔城地区、新疆生产建设兵团第九师实行"区区合一"、"师区合一"管理模式，按照集中式管理、开放式运营、自主式开发、一站式服务机制运行。
地方制度与区域适用事项
-/
-- 实行一体化管理的对应地区和机构。第一项取「试验区」这类主体或条件，第二项取「塔城地区」这类对应事项。
def listedPair_8f1bbb8eef54_9 (scope item : String) : Bool :=
  (["试验区"] : List String).contains scope && (["塔城地区", "新疆生产建设兵团第九师"] : List String).contains item
theorem rule_8f1bbb8eef54_9 (s i : String) :
    listedPair_8f1bbb8eef54_9 s i = true ↔ s ∈ (["试验区"] : List String) ∧ i ∈ (["塔城地区", "新疆生产建设兵团第九师"] : List String) := by
  simp only [listedPair_8f1bbb8eef54_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8f1bbb8eef54_9 "试验区" "塔城地区" = true := by decide
example : listedPair_8f1bbb8eef54_9 "试验区" "新疆生产建设兵团第九师" = true := by decide
example : listedPair_8f1bbb8eef54_9 "试验区" "未列事项" = false := by decide
example : listedPair_8f1bbb8eef54_9 "未列对象" "新疆生产建设兵团第九师" = false := by decide

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第三十条（节选）　试验区依托园区平台，面向国内外市场，围绕装备制造、生物制造、纺织服装、资源加工等，科学合理布局产业项目，打造以稳定供应链、延伸产业链、提升价值链为核心、联动两个市场两种资源的产业集群。
地方制度与区域适用事项
-/
-- 依托园区布局产业的方向。第一项取「试验区」这类主体或条件，第二项取「装备制造」这类对应事项。
def listedPair_8f1bbb8eef54_30 (scope item : String) : Bool :=
  (["试验区"] : List String).contains scope && (["装备制造", "生物制造", "纺织服装", "资源加工"] : List String).contains item
theorem rule_8f1bbb8eef54_30 (s i : String) :
    listedPair_8f1bbb8eef54_30 s i = true ↔ s ∈ (["试验区"] : List String) ∧ i ∈ (["装备制造", "生物制造", "纺织服装", "资源加工"] : List String) := by
  simp only [listedPair_8f1bbb8eef54_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8f1bbb8eef54_30 "试验区" "装备制造" = true := by decide
example : listedPair_8f1bbb8eef54_30 "试验区" "资源加工" = true := by decide
example : listedPair_8f1bbb8eef54_30 "试验区" "未列事项" = false := by decide
example : listedPair_8f1bbb8eef54_30 "未列对象" "资源加工" = false := by decide

/- 《新疆维吾尔自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ce25b10b74a8
原文节选
第十八条（节选）　专门委员会组成人员适用本守则。
地方制度与区域适用事项
-/
-- 守则扩展适用的人员。第一项取「专门委员会组成人员」这类主体或条件，第二项取「本守则」这类对应事项。
def listedPair_d9ce1acfd9b9_18 (scope item : String) : Bool :=
  (["专门委员会组成人员"] : List String).contains scope && (["本守则"] : List String).contains item
theorem rule_d9ce1acfd9b9_18 (s i : String) :
    listedPair_d9ce1acfd9b9_18 s i = true ↔ s ∈ (["专门委员会组成人员"] : List String) ∧ i ∈ (["本守则"] : List String) := by
  simp only [listedPair_d9ce1acfd9b9_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d9ce1acfd9b9_18 "专门委员会组成人员" "本守则" = true := by decide
example : listedPair_d9ce1acfd9b9_18 "专门委员会组成人员" "本守则" = true := by decide
example : listedPair_d9ce1acfd9b9_18 "专门委员会组成人员" "未列事项" = false := by decide
example : listedPair_d9ce1acfd9b9_18 "未列对象" "本守则" = false := by decide

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第五十条（节选）　常务委员会举行全体会议、联组会议、分组会议使用国家通用语言，根据需要翻译维吾尔语。
地方制度与区域适用事项
-/
-- 常委会会议的用语，翻译另计。第一项取「全体会议」这类主体或条件，第二项取「国家通用语言」这类对应事项。
def listedPair_f9fdba8a2601_50 (scope item : String) : Bool :=
  (["全体会议", "联组会议", "分组会议"] : List String).contains scope && (["国家通用语言"] : List String).contains item
theorem rule_f9fdba8a2601_50 (s i : String) :
    listedPair_f9fdba8a2601_50 s i = true ↔ s ∈ (["全体会议", "联组会议", "分组会议"] : List String) ∧ i ∈ (["国家通用语言"] : List String) := by
  simp only [listedPair_f9fdba8a2601_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9fdba8a2601_50 "全体会议" "国家通用语言" = true := by decide
example : listedPair_f9fdba8a2601_50 "分组会议" "国家通用语言" = true := by decide
example : listedPair_f9fdba8a2601_50 "全体会议" "未列事项" = false := by decide
example : listedPair_f9fdba8a2601_50 "未列对象" "国家通用语言" = false := by decide

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第五十一条（节选）　常务委员会会议文件以国家通用文字、维吾尔文字印发或者传送。
地方制度与区域适用事项
-/
-- 常委会会议文件使用的文字及方式。第一项取「国家通用文字」这类主体或条件，第二项取「印发」这类对应事项。
def listedPair_f9fdba8a2601_51 (scope item : String) : Bool :=
  (["国家通用文字", "维吾尔文字"] : List String).contains scope && (["印发", "传送"] : List String).contains item
theorem rule_f9fdba8a2601_51 (s i : String) :
    listedPair_f9fdba8a2601_51 s i = true ↔ s ∈ (["国家通用文字", "维吾尔文字"] : List String) ∧ i ∈ (["印发", "传送"] : List String) := by
  simp only [listedPair_f9fdba8a2601_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f9fdba8a2601_51 "国家通用文字" "印发" = true := by decide
example : listedPair_f9fdba8a2601_51 "维吾尔文字" "传送" = true := by decide
example : listedPair_f9fdba8a2601_51 "国家通用文字" "未列事项" = false := by decide
example : listedPair_f9fdba8a2601_51 "未列对象" "传送" = false := by decide

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第三条（节选）　本条例所称便民警务站是公安派出所担负街面巡逻防控、应急处突、治安防范、服务群众等职责任务的工作单元。
地方制度与区域适用事项
-/
-- 依法界定工作的组织归属。第一项取「便民警务站」这类主体或条件，第二项取「公安派出所」这类对应事项。
def listedPair_9b4a4ddc488d_3 (scope item : String) : Bool :=
  (["便民警务站"] : List String).contains scope && (["公安派出所"] : List String).contains item
theorem rule_9b4a4ddc488d_3 (s i : String) :
    listedPair_9b4a4ddc488d_3 s i = true ↔ s ∈ (["便民警务站"] : List String) ∧ i ∈ (["公安派出所"] : List String) := by
  simp only [listedPair_9b4a4ddc488d_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9b4a4ddc488d_3 "便民警务站" "公安派出所" = true := by decide
example : listedPair_9b4a4ddc488d_3 "便民警务站" "公安派出所" = true := by decide
example : listedPair_9b4a4ddc488d_3 "便民警务站" "未列事项" = false := by decide
example : listedPair_9b4a4ddc488d_3 "未列对象" "公安派出所" = false := by decide

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十三条（节选）　便民警务站应当建立健全值班备勤、装备管理、内部安全防范、保密责任等工作制度。
地方制度与区域适用事项
-/
-- 应当建立健全的工作制度类别。第一项取「便民警务站」这类主体或条件，第二项取「值班备勤」这类对应事项。
def listedPair_9b4a4ddc488d_13 (scope item : String) : Bool :=
  (["便民警务站"] : List String).contains scope && (["值班备勤", "保密责任"] : List String).contains item
theorem rule_9b4a4ddc488d_13 (s i : String) :
    listedPair_9b4a4ddc488d_13 s i = true ↔ s ∈ (["便民警务站"] : List String) ∧ i ∈ (["值班备勤", "保密责任"] : List String) := by
  simp only [listedPair_9b4a4ddc488d_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9b4a4ddc488d_13 "便民警务站" "值班备勤" = true := by decide
example : listedPair_9b4a4ddc488d_13 "便民警务站" "保密责任" = true := by decide
example : listedPair_9b4a4ddc488d_13 "便民警务站" "未列事项" = false := by decide
example : listedPair_9b4a4ddc488d_13 "未列对象" "保密责任" = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十二条（节选）　支持网络安全研究机构、网络安全服务机构建设和发展，鼓励网络安全服务机构开展关键信息基础设施规划设计、建设实施、运行维护、安全咨询、安全防护、安全检查、风险评估和应急响应等技术服务。
地方制度与区域适用事项
-/
-- 政策支持的机构范围。第一项取「网络安全研究机构」这类主体或条件，第二项取「建设和发展」这类对应事项。
def listedPair_379f0cf36cae_12 (scope item : String) : Bool :=
  (["网络安全研究机构", "网络安全服务机构"] : List String).contains scope && (["建设和发展"] : List String).contains item
theorem rule_379f0cf36cae_12 (s i : String) :
    listedPair_379f0cf36cae_12 s i = true ↔ s ∈ (["网络安全研究机构", "网络安全服务机构"] : List String) ∧ i ∈ (["建设和发展"] : List String) := by
  simp only [listedPair_379f0cf36cae_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_379f0cf36cae_12 "网络安全研究机构" "建设和发展" = true := by decide
example : listedPair_379f0cf36cae_12 "网络安全服务机构" "建设和发展" = true := by decide
example : listedPair_379f0cf36cae_12 "网络安全研究机构" "未列事项" = false := by decide
example : listedPair_379f0cf36cae_12 "未列对象" "建设和发展" = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十五条（节选）　自治区应当健全完善网络安全军民融合工作机制，推动军地协同保护关键信息基础设施安全。
地方制度与区域适用事项
-/
-- 应健全完善的工作机制。第一项取「自治区」这类主体或条件，第二项取「网络安全军民融合工作机制」这类对应事项。
def listedPair_379f0cf36cae_15 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["网络安全军民融合工作机制"] : List String).contains item
theorem rule_379f0cf36cae_15 (s i : String) :
    listedPair_379f0cf36cae_15 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["网络安全军民融合工作机制"] : List String) := by
  simp only [listedPair_379f0cf36cae_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_379f0cf36cae_15 "自治区" "网络安全军民融合工作机制" = true := by decide
example : listedPair_379f0cf36cae_15 "自治区" "网络安全军民融合工作机制" = true := by decide
example : listedPair_379f0cf36cae_15 "自治区" "未列事项" = false := by decide
example : listedPair_379f0cf36cae_15 "未列对象" "网络安全军民融合工作机制" = false := by decide

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第十八条（节选）　网信部门会同通信、公安、工业和信息化等有关部门建立健全关键信息基础设施安全监测和信息通报工作制度，加强网络安全技术能力建设，及时发现、预警和通报网络安全威胁和隐患。
地方制度与区域适用事项
-/
-- 共同建立健全制度的部门分工。第一项取「网信部门」这类主体或条件，第二项取「通信」这类对应事项。
def listedPair_379f0cf36cae_18 (scope item : String) : Bool :=
  (["网信部门"] : List String).contains scope && (["通信", "公安", "工业和信息化"] : List String).contains item
theorem rule_379f0cf36cae_18 (s i : String) :
    listedPair_379f0cf36cae_18 s i = true ↔ s ∈ (["网信部门"] : List String) ∧ i ∈ (["通信", "公安", "工业和信息化"] : List String) := by
  simp only [listedPair_379f0cf36cae_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_379f0cf36cae_18 "网信部门" "通信" = true := by decide
example : listedPair_379f0cf36cae_18 "网信部门" "工业和信息化" = true := by decide
example : listedPair_379f0cf36cae_18 "网信部门" "未列事项" = false := by decide
example : listedPair_379f0cf36cae_18 "未列对象" "工业和信息化" = false := by decide

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十四条（节选）　农机事故根据人身伤亡或财产损失的程度和数额，分为特别重大农机事故、重大农机事故、较大农机事故和一般农机事故四种。
地方制度与区域适用事项
-/
-- 法定分类，具体程度与数额由外部判断。第一项取「农机事故」这类主体或条件，第二项取「特别重大农机事故」这类对应事项。
def listedPair_b1ab13f06661_24 (scope item : String) : Bool :=
  (["农机事故"] : List String).contains scope && (["特别重大农机事故", "重大农机事故", "较大农机事故", "一般农机事故"] : List String).contains item
theorem rule_b1ab13f06661_24 (s i : String) :
    listedPair_b1ab13f06661_24 s i = true ↔ s ∈ (["农机事故"] : List String) ∧ i ∈ (["特别重大农机事故", "重大农机事故", "较大农机事故", "一般农机事故"] : List String) := by
  simp only [listedPair_b1ab13f06661_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b1ab13f06661_24 "农机事故" "特别重大农机事故" = true := by decide
example : listedPair_b1ab13f06661_24 "农机事故" "一般农机事故" = true := by decide
example : listedPair_b1ab13f06661_24 "农机事故" "未列事项" = false := by decide
example : listedPair_b1ab13f06661_24 "未列对象" "一般农机事故" = false := by decide

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十五条（节选）　农机事故责任按农机事故责任人违章情节及造成的后果认定，分为全部责任、主要责任、同等责任、次要责任和无责任五种。
地方制度与区域适用事项
-/
-- 部分责任等级，具体过错认定另计。第一项取「农机事故责任」这类主体或条件，第二项取「全部责任」这类对应事项。
def listedPair_b1ab13f06661_25 (scope item : String) : Bool :=
  (["农机事故责任"] : List String).contains scope && (["全部责任", "主要责任", "同等责任", "次要责任"] : List String).contains item
theorem rule_b1ab13f06661_25 (s i : String) :
    listedPair_b1ab13f06661_25 s i = true ↔ s ∈ (["农机事故责任"] : List String) ∧ i ∈ (["全部责任", "主要责任", "同等责任", "次要责任"] : List String) := by
  simp only [listedPair_b1ab13f06661_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b1ab13f06661_25 "农机事故责任" "全部责任" = true := by decide
example : listedPair_b1ab13f06661_25 "农机事故责任" "次要责任" = true := by decide
example : listedPair_b1ab13f06661_25 "农机事故责任" "未列事项" = false := by decide
example : listedPair_b1ab13f06661_25 "未列对象" "次要责任" = false := by decide

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十一条（节选）　自治区发挥中国（新疆）自由贸易试验区，喀什、霍尔果斯经济开发区，沿边重点开发开放试验区，综合保税区、边境经济合作区、跨境经济合作区、跨境电商综合试验区、农业对外开放合作试验区等开发开放平台政策优势，吸引加工贸易、保税物流、跨境电商、外贸综合服务等领域的企业和项目落地发展，促进口岸经济由通道经济向产业经济转型。
地方制度与区域适用事项
-/
-- 吸引企业和项目的领域。第一项取「开发开放平台」这类主体或条件，第二项取「加工贸易」这类对应事项。
def listedPair_a60e4d438bfa_21 (scope item : String) : Bool :=
  (["开发开放平台"] : List String).contains scope && (["加工贸易", "保税物流", "跨境电商", "外贸综合服务"] : List String).contains item
theorem rule_a60e4d438bfa_21 (s i : String) :
    listedPair_a60e4d438bfa_21 s i = true ↔ s ∈ (["开发开放平台"] : List String) ∧ i ∈ (["加工贸易", "保税物流", "跨境电商", "外贸综合服务"] : List String) := by
  simp only [listedPair_a60e4d438bfa_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a60e4d438bfa_21 "开发开放平台" "加工贸易" = true := by decide
example : listedPair_a60e4d438bfa_21 "开发开放平台" "外贸综合服务" = true := by decide
example : listedPair_a60e4d438bfa_21 "开发开放平台" "未列事项" = false := by decide
example : listedPair_a60e4d438bfa_21 "未列对象" "外贸综合服务" = false := by decide

/- 《新疆维吾尔自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6cd486516165
原文节选
第四条（节选）　国防教育贯彻着眼长期、讲求实效、稳步发展的方针，坚持集中教育与经常教育、重点教育与普及教育、理论教育与实际训练相结合的原则，充分调动专门机构和社会各界的积极性，运用多种形式和方法因地制宜地进行。
地方制度与区域适用事项
-/
-- 教育工作方针。第一项取「国防教育」这类主体或条件，第二项取「着眼长期」这类对应事项。
def listedPair_53433dbe71d5_4 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["着眼长期", "讲求实效", "稳步发展"] : List String).contains item
theorem rule_53433dbe71d5_4 (s i : String) :
    listedPair_53433dbe71d5_4 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["着眼长期", "讲求实效", "稳步发展"] : List String) := by
  simp only [listedPair_53433dbe71d5_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_53433dbe71d5_4 "国防教育" "着眼长期" = true := by decide
example : listedPair_53433dbe71d5_4 "国防教育" "稳步发展" = true := by decide
example : listedPair_53433dbe71d5_4 "国防教育" "未列事项" = false := by decide
example : listedPair_53433dbe71d5_4 "未列对象" "稳步发展" = false := by decide

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十一条（节选）　采矿权人应当对存放有毒、有害物质的场地采取永久性防护措施，完成地质环境恢复治理。
地方制度与区域适用事项
-/
-- 存放有毒有害物质场地的治理职责。第一项取「采矿权人」这类主体或条件，第二项取「完成地质环境恢复治理」这类对应事项。
def listedPair_5338eb723ebe_21 (scope item : String) : Bool :=
  (["采矿权人"] : List String).contains scope && (["完成地质环境恢复治理"] : List String).contains item
theorem rule_5338eb723ebe_21 (s i : String) :
    listedPair_5338eb723ebe_21 s i = true ↔ s ∈ (["采矿权人"] : List String) ∧ i ∈ (["完成地质环境恢复治理"] : List String) := by
  simp only [listedPair_5338eb723ebe_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5338eb723ebe_21 "采矿权人" "完成地质环境恢复治理" = true := by decide
example : listedPair_5338eb723ebe_21 "采矿权人" "完成地质环境恢复治理" = true := by decide
example : listedPair_5338eb723ebe_21 "采矿权人" "未列事项" = false := by decide
example : listedPair_5338eb723ebe_21 "未列对象" "完成地质环境恢复治理" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第一条（节选）　为实施《中华人民共和国人民防空法》，结合自治区实际，制定本办法。
地方制度与区域适用事项
-/
-- 自治区制定办法所实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国人民防空法」这类对应事项。
def listedPair_5696afbbb09f_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国人民防空法"] : List String).contains item
theorem rule_5696afbbb09f_1 (s i : String) :
    listedPair_5696afbbb09f_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国人民防空法"] : List String) := by
  simp only [listedPair_5696afbbb09f_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5696afbbb09f_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_5696afbbb09f_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_5696afbbb09f_1 "本办法" "未列事项" = false := by decide
example : listedPair_5696afbbb09f_1 "未列对象" "中华人民共和国人民防空法" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十五条（节选）　教育改造、教育转化、安置教育、社区矫正等工作部门应当开展国家通用语言文字、法律法规、职业技能、思想道德、心理健康、先进文化、科学知识、宗教正信引导等教育活动，做好去极端化工作，为受教育培训人员回归社会、回归家庭创造条件。
地方制度与区域适用事项
-/
-- 各工作部门开展的教育内容。第一项取「教育改造」这类主体或条件，第二项取「国家通用语言文字」这类对应事项。
def listedPair_e68acf1bd3be_45 (scope item : String) : Bool :=
  (["教育改造", "教育转化", "安置教育", "社区矫正"] : List String).contains scope && (["国家通用语言文字", "法律法规", "职业技能"] : List String).contains item
theorem rule_e68acf1bd3be_45 (s i : String) :
    listedPair_e68acf1bd3be_45 s i = true ↔ s ∈ (["教育改造", "教育转化", "安置教育", "社区矫正"] : List String) ∧ i ∈ (["国家通用语言文字", "法律法规", "职业技能"] : List String) := by
  simp only [listedPair_e68acf1bd3be_45, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_45 "教育改造" "国家通用语言文字" = true := by decide
example : listedPair_e68acf1bd3be_45 "社区矫正" "职业技能" = true := by decide
example : listedPair_e68acf1bd3be_45 "教育改造" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_45 "未列对象" "职业技能" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5a20cf43216
原文节选
第四十六条（节选）　对完成教育培训的人员，由县级职业技能教育培训中心等教育转化机构和管理部门提出意见，逐级报自治区有关部门审核认定。
地方制度与区域适用事项
-/
-- 提出意见后应逐级上报的审核认定机关。第一项取「完成教育培训的人员」这类主体或条件，第二项取「自治区有关部门」这类对应事项。
def listedPair_e68acf1bd3be_46 (scope item : String) : Bool :=
  (["完成教育培训的人员"] : List String).contains scope && (["自治区有关部门"] : List String).contains item
theorem rule_e68acf1bd3be_46 (s i : String) :
    listedPair_e68acf1bd3be_46 s i = true ↔ s ∈ (["完成教育培训的人员"] : List String) ∧ i ∈ (["自治区有关部门"] : List String) := by
  simp only [listedPair_e68acf1bd3be_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e68acf1bd3be_46 "完成教育培训的人员" "自治区有关部门" = true := by decide
example : listedPair_e68acf1bd3be_46 "完成教育培训的人员" "自治区有关部门" = true := by decide
example : listedPair_e68acf1bd3be_46 "完成教育培训的人员" "未列事项" = false := by decide
example : listedPair_e68acf1bd3be_46 "未列对象" "自治区有关部门" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第十三条（节选）　自治区预防化解经济安全风险，保障石油石化、煤炭煤化工、电力、旅游、纺织服装、硅基、光伏、生物医药、农副加工产品、特色农牧业等关系国计民生的行业领域和丝绸之路经济带核心区建设的重大项目、重要产业及其产业链、供应链安全。
地方制度与区域适用事项
-/
-- 列举的经济风险治理领域。第一项取「自治区」这类主体或条件，第二项取「石油石化」这类对应事项。
def listedPair_3eae60db6476_13 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["石油石化", "煤炭煤化工", "电力", "旅游", "纺织服装", "光伏"] : List String).contains item
theorem rule_3eae60db6476_13 (s i : String) :
    listedPair_3eae60db6476_13 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["石油石化", "煤炭煤化工", "电力", "旅游", "纺织服装", "光伏"] : List String) := by
  simp only [listedPair_3eae60db6476_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3eae60db6476_13 "自治区" "石油石化" = true := by decide
example : listedPair_3eae60db6476_13 "自治区" "光伏" = true := by decide
example : listedPair_3eae60db6476_13 "自治区" "未列事项" = false := by decide
example : listedPair_3eae60db6476_13 "未列对象" "光伏" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第三十四条（节选）　自治区对影响或者可能影响国家安全的外商投资、特定物项和关键技术、网络信息技术产品和服务、涉及国家安全事项的建设项目以及其他重大事项和活动进行安全审查，防范和化解国家安全风险。
地方制度与区域适用事项
-/
-- 涉及该条件应开展审查的部分事项。第一项取「影响或者可能影响国家安全」这类主体或条件，第二项取「外商投资」这类对应事项。
def listedPair_3eae60db6476_34 (scope item : String) : Bool :=
  (["影响或者可能影响国家安全"] : List String).contains scope && (["外商投资", "特定物项和关键技术", "网络信息技术产品和服务"] : List String).contains item
theorem rule_3eae60db6476_34 (s i : String) :
    listedPair_3eae60db6476_34 s i = true ↔ s ∈ (["影响或者可能影响国家安全"] : List String) ∧ i ∈ (["外商投资", "特定物项和关键技术", "网络信息技术产品和服务"] : List String) := by
  simp only [listedPair_3eae60db6476_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3eae60db6476_34 "影响或者可能影响国家安全" "外商投资" = true := by decide
example : listedPair_3eae60db6476_34 "影响或者可能影响国家安全" "网络信息技术产品和服务" = true := by decide
example : listedPair_3eae60db6476_34 "影响或者可能影响国家安全" "未列事项" = false := by decide
example : listedPair_3eae60db6476_34 "未列对象" "网络信息技术产品和服务" = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十一条（节选）　道路交通安全协管员协助交通警察维护道路交通秩序，对道路交通违法行为进行劝阻，但不得行使交通警察的行政执法权。
地方制度与区域适用事项
-/
-- 仅核对不得行使的交通警察职权。第一项取「道路交通安全协管员」这类主体或条件，第二项取「行政执法权」这类对应事项。
def listedPair_bed1f4886268_61 (scope item : String) : Bool :=
  (["道路交通安全协管员"] : List String).contains scope && (["行政执法权"] : List String).contains item
theorem rule_bed1f4886268_61 (s i : String) :
    listedPair_bed1f4886268_61 s i = true ↔ s ∈ (["道路交通安全协管员"] : List String) ∧ i ∈ (["行政执法权"] : List String) := by
  simp only [listedPair_bed1f4886268_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed1f4886268_61 "道路交通安全协管员" "行政执法权" = true := by decide
example : listedPair_bed1f4886268_61 "道路交通安全协管员" "行政执法权" = true := by decide
example : listedPair_bed1f4886268_61 "道路交通安全协管员" "未列事项" = false := by decide
example : listedPair_bed1f4886268_61 "未列对象" "行政执法权" = false := by decide

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十七条（节选）　自治区、州（市、地）、县（市、区）、乡镇（街道）每年对双联户先进集体和先进个人开展评选表彰。
地方制度与区域适用事项
-/
-- 每年开展双联户评选表彰的层级和对象。第一项取「自治区」这类主体或条件，第二项取「先进集体」这类对应事项。
def listedPair_3daff42bd4b6_47 (scope item : String) : Bool :=
  (["自治区", "州（市、地）", "县（市、区）", "乡镇（街道）"] : List String).contains scope && (["先进集体", "先进个人"] : List String).contains item
theorem rule_3daff42bd4b6_47 (s i : String) :
    listedPair_3daff42bd4b6_47 s i = true ↔ s ∈ (["自治区", "州（市、地）", "县（市、区）", "乡镇（街道）"] : List String) ∧ i ∈ (["先进集体", "先进个人"] : List String) := by
  simp only [listedPair_3daff42bd4b6_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3daff42bd4b6_47 "自治区" "先进集体" = true := by decide
example : listedPair_3daff42bd4b6_47 "乡镇（街道）" "先进个人" = true := by decide
example : listedPair_3daff42bd4b6_47 "自治区" "未列事项" = false := by decide
example : listedPair_3daff42bd4b6_47 "未列对象" "先进个人" = false := by decide

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四条（节选）　民族团结进步事业是中国特色社会主义伟大事业的重要组成部分，是社会稳定和长治久安的根基，是促进经济社会发展的基础，是推进经济、政治、文化、社会、生态文明建设的重要保障。
地方制度与区域适用事项
-/
-- 仅译条文所列基础作用。第一项取「民族团结进步事业」这类主体或条件，第二项取「社会稳定」这类对应事项。
def listedPair_8a20a2d4bd7c_4 (scope item : String) : Bool :=
  (["民族团结进步事业"] : List String).contains scope && (["社会稳定", "长治久安"] : List String).contains item
theorem rule_8a20a2d4bd7c_4 (s i : String) :
    listedPair_8a20a2d4bd7c_4 s i = true ↔ s ∈ (["民族团结进步事业"] : List String) ∧ i ∈ (["社会稳定", "长治久安"] : List String) := by
  simp only [listedPair_8a20a2d4bd7c_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8a20a2d4bd7c_4 "民族团结进步事业" "社会稳定" = true := by decide
example : listedPair_8a20a2d4bd7c_4 "民族团结进步事业" "长治久安" = true := by decide
example : listedPair_8a20a2d4bd7c_4 "民族团结进步事业" "未列事项" = false := by decide
example : listedPair_8a20a2d4bd7c_4 "未列对象" "长治久安" = false := by decide

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三条（节选）　新疆是中华人民共和国不可分割的一部分，自古以来就是多民族聚居地区，新疆各民族是中华民族血脉相连的家庭成员。
地方制度与区域适用事项
-/
-- 条文列明的地区属性。第一项取「新疆」这类主体或条件，第二项取「中华人民共和国不可分割的一部分」这类对应事项。
def listedPair_4959a571f2ad_3 (scope item : String) : Bool :=
  (["新疆"] : List String).contains scope && (["中华人民共和国不可分割的一部分", "多民族聚居地区"] : List String).contains item
theorem rule_4959a571f2ad_3 (s i : String) :
    listedPair_4959a571f2ad_3 s i = true ↔ s ∈ (["新疆"] : List String) ∧ i ∈ (["中华人民共和国不可分割的一部分", "多民族聚居地区"] : List String) := by
  simp only [listedPair_4959a571f2ad_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4959a571f2ad_3 "新疆" "中华人民共和国不可分割的一部分" = true := by decide
example : listedPair_4959a571f2ad_3 "新疆" "多民族聚居地区" = true := by decide
example : listedPair_4959a571f2ad_3 "新疆" "未列事项" = false := by decide
example : listedPair_4959a571f2ad_3 "未列对象" "多民族聚居地区" = false := by decide

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十五条（节选）　按照河道整治规划修筑的两岸堤防之间的区域为河道行洪区。
地方制度与区域适用事项
-/
-- 以按照河道整治规划修筑堤防为前提。第一项取「两岸堤防之间的区域」这类主体或条件，第二项取「河道行洪区」这类对应事项。
def listedPair_4345d7e6c99b_15 (scope item : String) : Bool :=
  (["两岸堤防之间的区域"] : List String).contains scope && (["河道行洪区"] : List String).contains item
theorem rule_4345d7e6c99b_15 (s i : String) :
    listedPair_4345d7e6c99b_15 s i = true ↔ s ∈ (["两岸堤防之间的区域"] : List String) ∧ i ∈ (["河道行洪区"] : List String) := by
  simp only [listedPair_4345d7e6c99b_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4345d7e6c99b_15 "两岸堤防之间的区域" "河道行洪区" = true := by decide
example : listedPair_4345d7e6c99b_15 "两岸堤防之间的区域" "河道行洪区" = true := by decide
example : listedPair_4345d7e6c99b_15 "两岸堤防之间的区域" "未列事项" = false := by decide
example : listedPair_4345d7e6c99b_15 "未列对象" "河道行洪区" = false := by decide

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第七条（节选）　法治宣传教育的基本任务是：贯彻习近平法治思想和社会主义法治理念，普及以宪法为核心的中国特色社会主义法律体系和法律制度，弘扬社会主义核心价值观，宣传立法、执法、司法、法律服务等法治实践，建设社会主义法治文化，推动全社会尊法学法守法用法，推进社会治理体系和治理能力现代化。
地方制度与区域适用事项
-/
-- 基本任务中应贯彻的内容。第一项取「法治宣传教育」这类主体或条件，第二项取「习近平法治思想」这类对应事项。
def listedPair_ac328a986f09_7 (scope item : String) : Bool :=
  (["法治宣传教育"] : List String).contains scope && (["习近平法治思想", "社会主义法治理念"] : List String).contains item
theorem rule_ac328a986f09_7 (s i : String) :
    listedPair_ac328a986f09_7 s i = true ↔ s ∈ (["法治宣传教育"] : List String) ∧ i ∈ (["习近平法治思想", "社会主义法治理念"] : List String) := by
  simp only [listedPair_ac328a986f09_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ac328a986f09_7 "法治宣传教育" "习近平法治思想" = true := by decide
example : listedPair_ac328a986f09_7 "法治宣传教育" "社会主义法治理念" = true := by decide
example : listedPair_ac328a986f09_7 "法治宣传教育" "未列事项" = false := by decide
example : listedPair_ac328a986f09_7 "未列对象" "社会主义法治理念" = false := by decide

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第二十二条（节选）　监狱、看守所、拘留所、强制隔离戒毒所、社区矫正机构、司法所应当对服刑、被羁押、被拘留、被强制隔离戒毒人员和社区矫正对象、安置帮教对象等，有针对性地开展法治宣传教育，增强法治意识，引导崇德向善、尊法守法。
地方制度与区域适用事项
-/
-- 按照各自对象有针对性地开展教育。第一项取「监狱」这类主体或条件，第二项取「法治宣传教育」这类对应事项。
def listedPair_ac328a986f09_22 (scope item : String) : Bool :=
  (["监狱", "看守所", "拘留所", "强制隔离戒毒所", "社区矫正机构", "司法所"] : List String).contains scope && (["法治宣传教育"] : List String).contains item
theorem rule_ac328a986f09_22 (s i : String) :
    listedPair_ac328a986f09_22 s i = true ↔ s ∈ (["监狱", "看守所", "拘留所", "强制隔离戒毒所", "社区矫正机构", "司法所"] : List String) ∧ i ∈ (["法治宣传教育"] : List String) := by
  simp only [listedPair_ac328a986f09_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ac328a986f09_22 "监狱" "法治宣传教育" = true := by decide
example : listedPair_ac328a986f09_22 "司法所" "法治宣传教育" = true := by decide
example : listedPair_ac328a986f09_22 "监狱" "未列事项" = false := by decide
example : listedPair_ac328a986f09_22 "未列对象" "法治宣传教育" = false := by decide

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二条（节选）　本条例所称环境，是指影响人类生存和发展的各种天然的和经过人工改造的自然因素的总体，包括大气、水、土地、
地方制度与区域适用事项
-/
-- 定义列举的自然因素。第一项取「环境」这类主体或条件，第二项取「大气」这类对应事项。
def listedPair_b58c4cce1097_2 (scope item : String) : Bool :=
  (["环境"] : List String).contains scope && (["大气", "水", "土地"] : List String).contains item
theorem rule_b58c4cce1097_2 (s i : String) :
    listedPair_b58c4cce1097_2 s i = true ↔ s ∈ (["环境"] : List String) ∧ i ∈ (["大气", "水", "土地"] : List String) := by
  simp only [listedPair_b58c4cce1097_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b58c4cce1097_2 "环境" "大气" = true := by decide
example : listedPair_b58c4cce1097_2 "环境" "土地" = true := by decide
example : listedPair_b58c4cce1097_2 "环境" "未列事项" = false := by decide
example : listedPair_b58c4cce1097_2 "未列对象" "土地" = false := by decide

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三条（节选）　矿产资源属于国家所有，地表或者地下矿产资源的国家所有权，不因其所依附土地的所有权或者使用权的不同而改变。
地方制度与区域适用事项
-/
-- 矿产资源所有权不因土地权利不同而改变。第一项取「地表」这类主体或条件，第二项取「国家所有」这类对应事项。
def listedPair_262cd64c1084_3 (scope item : String) : Bool :=
  (["地表", "地下"] : List String).contains scope && (["国家所有"] : List String).contains item
theorem rule_262cd64c1084_3 (s i : String) :
    listedPair_262cd64c1084_3 s i = true ↔ s ∈ (["地表", "地下"] : List String) ∧ i ∈ (["国家所有"] : List String) := by
  simp only [listedPair_262cd64c1084_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_262cd64c1084_3 "地表" "国家所有" = true := by decide
example : listedPair_262cd64c1084_3 "地下" "国家所有" = true := by decide
example : listedPair_262cd64c1084_3 "地表" "未列事项" = false := by decide
example : listedPair_262cd64c1084_3 "未列对象" "国家所有" = false := by decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四十八条（节选）　自治区加强兵地、军民科技协调发展，构建兵地、军民协同创新体系，推动兵地、军民科技协同创新平台建设，支持兵地、军民创新资源共享、技术交流和成果双向转化应用。
地方制度与区域适用事项
-/
-- 自治区科技协调发展要求。第一项取「兵地」这类主体或条件，第二项取「协同创新体系」这类对应事项。
def listedPair_a983a44f3999_48 (scope item : String) : Bool :=
  (["兵地", "军民"] : List String).contains scope && (["协同创新体系"] : List String).contains item
theorem rule_a983a44f3999_48 (s i : String) :
    listedPair_a983a44f3999_48 s i = true ↔ s ∈ (["兵地", "军民"] : List String) ∧ i ∈ (["协同创新体系"] : List String) := by
  simp only [listedPair_a983a44f3999_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a983a44f3999_48 "兵地" "协同创新体系" = true := by decide
example : listedPair_a983a44f3999_48 "军民" "协同创新体系" = true := by decide
example : listedPair_a983a44f3999_48 "兵地" "未列事项" = false := by decide
example : listedPair_a983a44f3999_48 "未列对象" "协同创新体系" = false := by decide

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十七条（节选）　本条例第十九条第一款、第二十条、第二十一条、第二十八的规定，适用于快递企业。
地方制度与区域适用事项
-/
-- 仅列三项完整引用，第四项文字不全暂不判断。第一项取「第十九条第一款」这类主体或条件，第二项取「快递企业」这类对应事项。
def listedPair_2a37d639f7de_37 (scope item : String) : Bool :=
  (["第十九条第一款", "第二十条", "第二十一条"] : List String).contains scope && (["快递企业"] : List String).contains item
theorem rule_2a37d639f7de_37 (s i : String) :
    listedPair_2a37d639f7de_37 s i = true ↔ s ∈ (["第十九条第一款", "第二十条", "第二十一条"] : List String) ∧ i ∈ (["快递企业"] : List String) := by
  simp only [listedPair_2a37d639f7de_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2a37d639f7de_37 "第十九条第一款" "快递企业" = true := by decide
example : listedPair_2a37d639f7de_37 "第二十一条" "快递企业" = true := by decide
example : listedPair_2a37d639f7de_37 "第十九条第一款" "未列事项" = false := by decide
example : listedPair_2a37d639f7de_37 "未列对象" "快递企业" = false := by decide

end LocalLaw.Supplement
