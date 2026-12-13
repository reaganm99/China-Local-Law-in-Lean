import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第十九条（节选）　儿童计划免疫预防接种用疫（菌）苗的运输、贮存和使用，必须按照儿童计划免疫技术管理规程进行。
地方制度与区域适用事项
-/
-- 仅列原文要求适用规程的环节，未涉及具体技术。第一项取「运输」这类主体或条件，第二项取「儿童计划免疫技术管理规程」这类对应事项。
def listedPair_b889432c816e_19 (scope item : String) : Bool :=
  (["运输", "贮存", "使用"] : List String).contains scope && (["儿童计划免疫技术管理规程"] : List String).contains item
theorem rule_b889432c816e_19 (s i : String) :
    listedPair_b889432c816e_19 s i = true ↔ s ∈ (["运输", "贮存", "使用"] : List String) ∧ i ∈ (["儿童计划免疫技术管理规程"] : List String) := by
  simp only [listedPair_b889432c816e_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b889432c816e_19 "运输" "儿童计划免疫技术管理规程" = true := by decide
example : listedPair_b889432c816e_19 "使用" "儿童计划免疫技术管理规程" = true := by decide
example : listedPair_b889432c816e_19 "运输" "未列事项" = false := by decide
example : listedPair_b889432c816e_19 "未列对象" "儿童计划免疫技术管理规程" = false := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第二十二条（节选）　各级疾病预防控制机构负责人群中的布鲁氏菌病防治工作，完善监测系统，开展调查、监测和预防控制，提高对布鲁氏菌病的防治水平。
地方制度与区域适用事项
-/
-- 仅列主管机构分工。第一项取「各级疾病预防控制机构」这类主体或条件，第二项取「人群中的布鲁氏菌病防治工作」这类对应事项。
def listedPair_1a5f89e11c3b_22 (scope item : String) : Bool :=
  (["各级疾病预防控制机构"] : List String).contains scope && (["人群中的布鲁氏菌病防治工作"] : List String).contains item
theorem rule_1a5f89e11c3b_22 (s i : String) :
    listedPair_1a5f89e11c3b_22 s i = true ↔ s ∈ (["各级疾病预防控制机构"] : List String) ∧ i ∈ (["人群中的布鲁氏菌病防治工作"] : List String) := by
  simp only [listedPair_1a5f89e11c3b_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1a5f89e11c3b_22 "各级疾病预防控制机构" "人群中的布鲁氏菌病防治工作" = true := by decide
example : listedPair_1a5f89e11c3b_22 "各级疾病预防控制机构" "人群中的布鲁氏菌病防治工作" = true := by decide
example : listedPair_1a5f89e11c3b_22 "各级疾病预防控制机构" "未列事项" = false := by decide
example : listedPair_1a5f89e11c3b_22 "未列对象" "人群中的布鲁氏菌病防治工作" = false := by decide

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十八条（节选）　常务委员会参照监督法第九条规定的途径，每年选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对法律、法规实施情况组织执法检查。
地方制度与区域适用事项
-/
-- 按年计划组织执法检查的规范类型。第一项取「常务委员会」这类主体或条件，第二项取「法律」这类对应事项。
def listedPair_29cdf146ee94_28 (scope item : String) : Bool :=
  (["常务委员会"] : List String).contains scope && (["法律", "法规"] : List String).contains item
theorem rule_29cdf146ee94_28 (s i : String) :
    listedPair_29cdf146ee94_28 s i = true ↔ s ∈ (["常务委员会"] : List String) ∧ i ∈ (["法律", "法规"] : List String) := by
  simp only [listedPair_29cdf146ee94_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_29cdf146ee94_28 "常务委员会" "法律" = true := by decide
example : listedPair_29cdf146ee94_28 "常务委员会" "法规" = true := by decide
example : listedPair_29cdf146ee94_28 "常务委员会" "未列事项" = false := by decide
example : listedPair_29cdf146ee94_28 "未列对象" "法规" = false := by decide

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十四条（节选）　运输、装卸、贮存能够散发有毒有害气体或者粉尘物质和散装物料的机动车辆，必须采取密闭或者覆盖、喷淋等防护措施，防止有毒有害气体和粉尘散发、泄漏、抛洒。
地方制度与区域适用事项
-/
-- 限原文所列货车活动中按规定采取的防护选项。第一项取「运输」这类主体或条件，第二项取「密闭」这类对应事项。
def listedPair_3bce4ed058a1_24 (scope item : String) : Bool :=
  (["运输", "装卸", "贮存"] : List String).contains scope && (["密闭", "覆盖", "喷淋"] : List String).contains item
theorem rule_3bce4ed058a1_24 (s i : String) :
    listedPair_3bce4ed058a1_24 s i = true ↔ s ∈ (["运输", "装卸", "贮存"] : List String) ∧ i ∈ (["密闭", "覆盖", "喷淋"] : List String) := by
  simp only [listedPair_3bce4ed058a1_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3bce4ed058a1_24 "运输" "密闭" = true := by decide
example : listedPair_3bce4ed058a1_24 "贮存" "喷淋" = true := by decide
example : listedPair_3bce4ed058a1_24 "运输" "未列事项" = false := by decide
example : listedPair_3bce4ed058a1_24 "未列对象" "喷淋" = false := by decide

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第二十八条（节选）　农村、牧区实行计划生育的独生子女户、双女户，在解决宅基地、医疗、社会保险、社会救济等方面，应予照顾。
地方制度与区域适用事项
-/
-- 农村牧区实行计划生育的明列家庭应受照顾的事项。第一项取「独生子女户」这类主体或条件，第二项取「宅基地」这类对应事项。
def listedPair_dfad5a081c20_28 (scope item : String) : Bool :=
  (["独生子女户", "双女户"] : List String).contains scope && (["宅基地", "医疗", "社会保险", "社会救济"] : List String).contains item
theorem rule_dfad5a081c20_28 (s i : String) :
    listedPair_dfad5a081c20_28 s i = true ↔ s ∈ (["独生子女户", "双女户"] : List String) ∧ i ∈ (["宅基地", "医疗", "社会保险", "社会救济"] : List String) := by
  simp only [listedPair_dfad5a081c20_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dfad5a081c20_28 "独生子女户" "宅基地" = true := by decide
example : listedPair_dfad5a081c20_28 "双女户" "社会救济" = true := by decide
example : listedPair_dfad5a081c20_28 "独生子女户" "未列事项" = false := by decide
example : listedPair_dfad5a081c20_28 "未列对象" "社会救济" = false := by decide

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第三条（节选）　归侨的身份，不因其回国时年龄的大小和何时回国而改变。
地方制度与区域适用事项
-/
-- 回国年龄和时间不改变身份。第一项取「归侨的身份」这类主体或条件，第二项取「年龄的大小」这类对应事项。
def listedPair_34be0b939556_3 (scope item : String) : Bool :=
  (["归侨的身份"] : List String).contains scope && (["年龄的大小", "何时回国"] : List String).contains item
theorem rule_34be0b939556_3 (s i : String) :
    listedPair_34be0b939556_3 s i = true ↔ s ∈ (["归侨的身份"] : List String) ∧ i ∈ (["年龄的大小", "何时回国"] : List String) := by
  simp only [listedPair_34be0b939556_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_34be0b939556_3 "归侨的身份" "年龄的大小" = true := by decide
example : listedPair_34be0b939556_3 "归侨的身份" "何时回国" = true := by decide
example : listedPair_34be0b939556_3 "归侨的身份" "未列事项" = false := by decide
example : listedPair_34be0b939556_3 "未列对象" "何时回国" = false := by decide

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十七条（节选）　河湖管护员承担河湖日常巡查、保洁、管护、宣传等工作，发现问题及时向河长湖长或者河长制湖长制办公室、相关部门报告。
地方制度与区域适用事项
-/
-- 承担的日常事项。第一项取「河湖管护员」这类主体或条件，第二项取「日常巡查」这类对应事项。
def listedPair_64ca5f05315d_17 (scope item : String) : Bool :=
  (["河湖管护员"] : List String).contains scope && (["日常巡查", "保洁", "管护", "宣传"] : List String).contains item
theorem rule_64ca5f05315d_17 (s i : String) :
    listedPair_64ca5f05315d_17 s i = true ↔ s ∈ (["河湖管护员"] : List String) ∧ i ∈ (["日常巡查", "保洁", "管护", "宣传"] : List String) := by
  simp only [listedPair_64ca5f05315d_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_64ca5f05315d_17 "河湖管护员" "日常巡查" = true := by decide
example : listedPair_64ca5f05315d_17 "河湖管护员" "宣传" = true := by decide
example : listedPair_64ca5f05315d_17 "河湖管护员" "未列事项" = false := by decide
example : listedPair_64ca5f05315d_17 "未列对象" "宣传" = false := by decide

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十七条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构和校外托管机构等参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
地方制度与区域适用事项
-/
-- 本章规定参照适用的机构及事项。第一项取「婴幼儿照护服务机构」这类主体或条件，第二项取「未成年人保护工作」这类对应事项。
def listedPair_d6fcc620bbf9_27 (scope item : String) : Bool :=
  (["婴幼儿照护服务机构", "早期教育服务机构", "校外培训机构", "校外托管机构"] : List String).contains scope && (["未成年人保护工作"] : List String).contains item
theorem rule_d6fcc620bbf9_27 (s i : String) :
    listedPair_d6fcc620bbf9_27 s i = true ↔ s ∈ (["婴幼儿照护服务机构", "早期教育服务机构", "校外培训机构", "校外托管机构"] : List String) ∧ i ∈ (["未成年人保护工作"] : List String) := by
  simp only [listedPair_d6fcc620bbf9_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d6fcc620bbf9_27 "婴幼儿照护服务机构" "未成年人保护工作" = true := by decide
example : listedPair_d6fcc620bbf9_27 "校外托管机构" "未成年人保护工作" = true := by decide
example : listedPair_d6fcc620bbf9_27 "婴幼儿照护服务机构" "未列事项" = false := by decide
example : listedPair_d6fcc620bbf9_27 "未列对象" "未成年人保护工作" = false := by decide

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第五条（节选）　民兵、预备役工作应当适应国防建设需要。坚持平战结合、劳武结合和加强质量建设的原则。
地方制度与区域适用事项
-/
-- 原文明列原则。第一项取「民兵、预备役工作」这类主体或条件，第二项取「平战结合」这类对应事项。
def listedPair_36f94840e319_5 (scope item : String) : Bool :=
  (["民兵、预备役工作"] : List String).contains scope && (["平战结合", "劳武结合", "加强质量建设"] : List String).contains item
theorem rule_36f94840e319_5 (s i : String) :
    listedPair_36f94840e319_5 s i = true ↔ s ∈ (["民兵、预备役工作"] : List String) ∧ i ∈ (["平战结合", "劳武结合", "加强质量建设"] : List String) := by
  simp only [listedPair_36f94840e319_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_36f94840e319_5 "民兵、预备役工作" "平战结合" = true := by decide
example : listedPair_36f94840e319_5 "民兵、预备役工作" "加强质量建设" = true := by decide
example : listedPair_36f94840e319_5 "民兵、预备役工作" "未列事项" = false := by decide
example : listedPair_36f94840e319_5 "未列对象" "加强质量建设" = false := by decide

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十条（节选）　科协组织科学技术工作者参与科学技术政策、法规的制定工作，参与与科学技术有关的地方事务的科学决策、民主监督。
地方制度与区域适用事项
-/
-- 组织科技工作者参与制定的事项。第一项取「科协」这类主体或条件，第二项取「科学技术政策」这类对应事项。
def listedPair_9bed4676d564_10 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["科学技术政策", "法规"] : List String).contains item
theorem rule_9bed4676d564_10 (s i : String) :
    listedPair_9bed4676d564_10 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["科学技术政策", "法规"] : List String) := by
  simp only [listedPair_9bed4676d564_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9bed4676d564_10 "科协" "科学技术政策" = true := by decide
example : listedPair_9bed4676d564_10 "科协" "法规" = true := by decide
example : listedPair_9bed4676d564_10 "科协" "未列事项" = false := by decide
example : listedPair_9bed4676d564_10 "未列对象" "法规" = false := by decide

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十四条（节选）　科协在国民中开展以科学知识、科学方法和科学思想教育为主要内容的经常性、群众性的科学技术普及活动，在青少年中开展适合其特点的科学技术活动。
地方制度与区域适用事项
-/
-- 科协开展的经常性群众性活动内容。第一项取「科学技术普及活动」这类主体或条件，第二项取「科学知识」这类对应事项。
def listedPair_9bed4676d564_14 (scope item : String) : Bool :=
  (["科学技术普及活动"] : List String).contains scope && (["科学知识", "科学方法", "科学思想"] : List String).contains item
theorem rule_9bed4676d564_14 (s i : String) :
    listedPair_9bed4676d564_14 s i = true ↔ s ∈ (["科学技术普及活动"] : List String) ∧ i ∈ (["科学知识", "科学方法", "科学思想"] : List String) := by
  simp only [listedPair_9bed4676d564_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9bed4676d564_14 "科学技术普及活动" "科学知识" = true := by decide
example : listedPair_9bed4676d564_14 "科学技术普及活动" "科学思想" = true := by decide
example : listedPair_9bed4676d564_14 "科学技术普及活动" "未列事项" = false := by decide
example : listedPair_9bed4676d564_14 "未列对象" "科学思想" = false := by decide

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十条（节选）　绿化规划应当包括：天然林（含灌木林）保护、退耕还林还草、防护林建设、自然保护区建设、“四荒”地治理、城乡绿化、草原建设、荒漠化防治等内容，并与有关规划相协调。
地方制度与区域适用事项
-/
-- 规划必须包括的部分内容。第一项取「绿化规划」这类主体或条件，第二项取「天然林（含灌木林）保护」这类对应事项。
def listedPair_485e4db4bdc5_10 (scope item : String) : Bool :=
  (["绿化规划"] : List String).contains scope && (["天然林（含灌木林）保护", "退耕还林还草", "防护林建设", "自然保护区建设"] : List String).contains item
theorem rule_485e4db4bdc5_10 (s i : String) :
    listedPair_485e4db4bdc5_10 s i = true ↔ s ∈ (["绿化规划"] : List String) ∧ i ∈ (["天然林（含灌木林）保护", "退耕还林还草", "防护林建设", "自然保护区建设"] : List String) := by
  simp only [listedPair_485e4db4bdc5_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_485e4db4bdc5_10 "绿化规划" "天然林（含灌木林）保护" = true := by decide
example : listedPair_485e4db4bdc5_10 "绿化规划" "自然保护区建设" = true := by decide
example : listedPair_485e4db4bdc5_10 "绿化规划" "未列事项" = false := by decide
example : listedPair_485e4db4bdc5_10 "未列对象" "自然保护区建设" = false := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十八条（节选）　绩效运行监控主要采用目标比较法，以定量分析和定性分析相结合的方式，将绩效实现情况与绩效目标进行比较，对目标完成、预算执行、组织实施、资金管理等情况进行分析评判。
地方制度与区域适用事项
-/
-- 目标比较法应结合的两类分析方式。第一项取「绩效运行监控」这类主体或条件，第二项取「定量分析」这类对应事项。
def listedPair_90d2ae39de53_18 (scope item : String) : Bool :=
  (["绩效运行监控"] : List String).contains scope && (["定量分析", "定性分析"] : List String).contains item
theorem rule_90d2ae39de53_18 (s i : String) :
    listedPair_90d2ae39de53_18 s i = true ↔ s ∈ (["绩效运行监控"] : List String) ∧ i ∈ (["定量分析", "定性分析"] : List String) := by
  simp only [listedPair_90d2ae39de53_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_90d2ae39de53_18 "绩效运行监控" "定量分析" = true := by decide
example : listedPair_90d2ae39de53_18 "绩效运行监控" "定性分析" = true := by decide
example : listedPair_90d2ae39de53_18 "绩效运行监控" "未列事项" = false := by decide
example : listedPair_90d2ae39de53_18 "未列对象" "定性分析" = false := by decide

end LocalLaw.Supplement
