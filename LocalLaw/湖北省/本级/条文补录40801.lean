import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第七条（节选）　中国(湖北)自由贸易试验区工作办公室（以下简称省自贸办）承担省领导小组的日常工作，组织落实自贸试验区改革试点任务，协调自贸试验区有关事务，履行省领导小组赋予的其他工作职责。
地方制度、责任单位和适用事项
-/
-- 工作办公室明示承担的职责。第一项取「省自贸办」这类主体或条件，第二项取「省领导小组的日常工作」这类对应事项。
def listedPair_42a3bf1a96dd_7 (scope item : String) : Bool :=
  (["省自贸办"] : List String).contains scope && (["省领导小组的日常工作"] : List String).contains item
theorem rule_42a3bf1a96dd_7 (s i : String) :
    listedPair_42a3bf1a96dd_7 s i = true ↔ s ∈ (["省自贸办"] : List String) ∧ i ∈ (["省领导小组的日常工作"] : List String) := by
  simp only [listedPair_42a3bf1a96dd_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a3bf1a96dd_7 "省自贸办" "省领导小组的日常工作" = true := by decide
example : listedPair_42a3bf1a96dd_7 "省自贸办" "省领导小组的日常工作" = true := by decide
example : listedPair_42a3bf1a96dd_7 "省自贸办" "未列事项" = false := by decide
example : listedPair_42a3bf1a96dd_7 "未列对象" "省领导小组的日常工作" = false := by decide

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第四十八条（节选）　自贸试验区加强与沿海沿江港口、“一带一路”沿线港口合作，建立跨区域港口联盟、港航联盟，增强江海联运服务功能。
地方制度、责任单位和适用事项
-/
-- 加强港口合作时建立的联盟。第一项取「自贸试验区」这类主体或条件，第二项取「跨区域港口联盟」这类对应事项。
def listedPair_42a3bf1a96dd_48 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["跨区域港口联盟", "港航联盟"] : List String).contains item
theorem rule_42a3bf1a96dd_48 (s i : String) :
    listedPair_42a3bf1a96dd_48 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["跨区域港口联盟", "港航联盟"] : List String) := by
  simp only [listedPair_42a3bf1a96dd_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42a3bf1a96dd_48 "自贸试验区" "跨区域港口联盟" = true := by decide
example : listedPair_42a3bf1a96dd_48 "自贸试验区" "港航联盟" = true := by decide
example : listedPair_42a3bf1a96dd_48 "自贸试验区" "未列事项" = false := by decide
example : listedPair_42a3bf1a96dd_48 "未列对象" "港航联盟" = false := by decide

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第六十一条（节选）　自留地、自留山是集体所有由农户长期占有、使用、收益的农用地，视为家庭承包地。
地方制度、责任单位和适用事项
-/
-- 限集体所有且由农户长期占有使用收益的农用地，按视为规则归类。第一项取「自留地」这类主体或条件，第二项取「家庭承包地」这类对应事项。
def listedPair_5f82e110aae9_61 (scope item : String) : Bool :=
  (["自留地", "自留山"] : List String).contains scope && (["家庭承包地"] : List String).contains item
theorem rule_5f82e110aae9_61 (s i : String) :
    listedPair_5f82e110aae9_61 s i = true ↔ s ∈ (["自留地", "自留山"] : List String) ∧ i ∈ (["家庭承包地"] : List String) := by
  simp only [listedPair_5f82e110aae9_61, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f82e110aae9_61 "自留地" "家庭承包地" = true := by decide
example : listedPair_5f82e110aae9_61 "自留山" "家庭承包地" = true := by decide
example : listedPair_5f82e110aae9_61 "自留地" "未列事项" = false := by decide
example : listedPair_5f82e110aae9_61 "未列对象" "家庭承包地" = false := by decide

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第二十二条（节选）　切实加强贫困地区劳动力职业技能培训和就业指导，组织引导贫困地区农村富余劳动力有序转移，关心、帮助解决贫困地区农民工的实际困难。
地方制度、责任单位和适用事项
-/
-- 应加强的就业服务。第一项取「贫困地区劳动力」这类主体或条件，第二项取「职业技能培训」这类对应事项。
def listedPair_26c40f5c1c83_22 (scope item : String) : Bool :=
  (["贫困地区劳动力"] : List String).contains scope && (["职业技能培训", "就业指导"] : List String).contains item
theorem rule_26c40f5c1c83_22 (s i : String) :
    listedPair_26c40f5c1c83_22 s i = true ↔ s ∈ (["贫困地区劳动力"] : List String) ∧ i ∈ (["职业技能培训", "就业指导"] : List String) := by
  simp only [listedPair_26c40f5c1c83_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26c40f5c1c83_22 "贫困地区劳动力" "职业技能培训" = true := by decide
example : listedPair_26c40f5c1c83_22 "贫困地区劳动力" "就业指导" = true := by decide
example : listedPair_26c40f5c1c83_22 "贫困地区劳动力" "未列事项" = false := by decide
example : listedPair_26c40f5c1c83_22 "未列对象" "就业指导" = false := by decide

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第十四条（节选）　分洪区居民避洪，应主要向附近的安全设施转移。
地方制度、责任单位和适用事项
-/
-- 避洪转移的主要目的地。第一项取「分洪区居民」这类主体或条件，第二项取「附近的安全设施」这类对应事项。
def listedPair_65e679f0a48d_14 (scope item : String) : Bool :=
  (["分洪区居民"] : List String).contains scope && (["附近的安全设施"] : List String).contains item
theorem rule_65e679f0a48d_14 (s i : String) :
    listedPair_65e679f0a48d_14 s i = true ↔ s ∈ (["分洪区居民"] : List String) ∧ i ∈ (["附近的安全设施"] : List String) := by
  simp only [listedPair_65e679f0a48d_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_65e679f0a48d_14 "分洪区居民" "附近的安全设施" = true := by decide
example : listedPair_65e679f0a48d_14 "分洪区居民" "附近的安全设施" = true := by decide
example : listedPair_65e679f0a48d_14 "分洪区居民" "未列事项" = false := by decide
example : listedPair_65e679f0a48d_14 "未列对象" "附近的安全设施" = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第二条（节选）　对全体公民进行以爱国主义为核心内容的有关国防观念、国防法律法规知识、国防知识技能等方面的教育，增强公民履行保卫祖国和其他国防义务的自觉性。
地方制度、责任单位和适用事项
-/
-- 所列教育的对象及内容。第一项取「全体公民」这类主体或条件，第二项取「国防观念」这类对应事项。
def listedPair_767fbe7d3fb1_2 (scope item : String) : Bool :=
  (["全体公民"] : List String).contains scope && (["国防观念", "国防法律法规知识", "国防知识技能"] : List String).contains item
theorem rule_767fbe7d3fb1_2 (s i : String) :
    listedPair_767fbe7d3fb1_2 s i = true ↔ s ∈ (["全体公民"] : List String) ∧ i ∈ (["国防观念", "国防法律法规知识", "国防知识技能"] : List String) := by
  simp only [listedPair_767fbe7d3fb1_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_767fbe7d3fb1_2 "全体公民" "国防观念" = true := by decide
example : listedPair_767fbe7d3fb1_2 "全体公民" "国防知识技能" = true := by decide
example : listedPair_767fbe7d3fb1_2 "全体公民" "未列事项" = false := by decide
example : listedPair_767fbe7d3fb1_2 "未列对象" "国防知识技能" = false := by decide

/- 《湖北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286234342146
原文节选
第二十一条（节选）　中外合资、合作经营企业和外商独资企业的中国职工的国防教育，由企业工会负责组织实施。
地方制度、责任单位和适用事项
-/
-- 仅核对这类企业中国职工国防教育的组织实施者。第一项取「中外合资」这类主体或条件，第二项取「企业工会」这类对应事项。
def listedPair_767fbe7d3fb1_21 (scope item : String) : Bool :=
  (["中外合资", "合作经营企业", "外商独资企业"] : List String).contains scope && (["企业工会"] : List String).contains item
theorem rule_767fbe7d3fb1_21 (s i : String) :
    listedPair_767fbe7d3fb1_21 s i = true ↔ s ∈ (["中外合资", "合作经营企业", "外商独资企业"] : List String) ∧ i ∈ (["企业工会"] : List String) := by
  simp only [listedPair_767fbe7d3fb1_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_767fbe7d3fb1_21 "中外合资" "企业工会" = true := by decide
example : listedPair_767fbe7d3fb1_21 "外商独资企业" "企业工会" = true := by decide
example : listedPair_767fbe7d3fb1_21 "中外合资" "未列事项" = false := by decide
example : listedPair_767fbe7d3fb1_21 "未列对象" "企业工会" = false := by decide

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第四十条（节选）　禁止违法生产、销售、使用下列农业投入品：（一）剧毒、高毒、高残留农药（含除草剂）；
地方制度、责任单位和适用事项
-/
-- 禁令限第一项列举农药的违法行为。第一项取「生产」这类主体或条件，第二项取「剧毒」这类对应事项。
def listedPair_b306c911ce54_40 (scope item : String) : Bool :=
  (["生产", "销售", "使用"] : List String).contains scope && (["剧毒", "高毒", "高残留"] : List String).contains item
theorem rule_b306c911ce54_40 (s i : String) :
    listedPair_b306c911ce54_40 s i = true ↔ s ∈ (["生产", "销售", "使用"] : List String) ∧ i ∈ (["剧毒", "高毒", "高残留"] : List String) := by
  simp only [listedPair_b306c911ce54_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b306c911ce54_40 "生产" "剧毒" = true := by decide
example : listedPair_b306c911ce54_40 "使用" "高残留" = true := by decide
example : listedPair_b306c911ce54_40 "生产" "未列事项" = false := by decide
example : listedPair_b306c911ce54_40 "未列对象" "高残留" = false := by decide

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第二十二条（节选）　市政、供电、供水、燃气、通信、防空、交通、消防、绿化、环卫等设施的设置、维修和养护产生的渣土、淤泥、枝叶及其他废弃物，其作业单位应当及时清除。
地方制度、责任单位和适用事项
-/
-- 所列设施作业单位应及时清除的废弃物。第一项取「设置」这类主体或条件，第二项取「渣土」这类对应事项。
def listedPair_9cd7a1ce2d4c_22 (scope item : String) : Bool :=
  (["设置", "维修", "养护"] : List String).contains scope && (["渣土", "淤泥", "枝叶"] : List String).contains item
theorem rule_9cd7a1ce2d4c_22 (s i : String) :
    listedPair_9cd7a1ce2d4c_22 s i = true ↔ s ∈ (["设置", "维修", "养护"] : List String) ∧ i ∈ (["渣土", "淤泥", "枝叶"] : List String) := by
  simp only [listedPair_9cd7a1ce2d4c_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9cd7a1ce2d4c_22 "设置" "渣土" = true := by decide
example : listedPair_9cd7a1ce2d4c_22 "养护" "枝叶" = true := by decide
example : listedPair_9cd7a1ce2d4c_22 "设置" "未列事项" = false := by decide
example : listedPair_9cd7a1ce2d4c_22 "未列对象" "枝叶" = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国人民防空法》，结合本省实际，制定本办法。
地方制度、责任单位和适用事项
-/
-- 结合本省实际贯彻实施的上位法。第一项取「本办法」这类主体或条件，第二项取「中华人民共和国人民防空法」这类对应事项。
def listedPair_fdfd2162f3a1_1 (scope item : String) : Bool :=
  (["本办法"] : List String).contains scope && (["中华人民共和国人民防空法"] : List String).contains item
theorem rule_fdfd2162f3a1_1 (s i : String) :
    listedPair_fdfd2162f3a1_1 s i = true ↔ s ∈ (["本办法"] : List String) ∧ i ∈ (["中华人民共和国人民防空法"] : List String) := by
  simp only [listedPair_fdfd2162f3a1_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fdfd2162f3a1_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_fdfd2162f3a1_1 "本办法" "中华人民共和国人民防空法" = true := by decide
example : listedPair_fdfd2162f3a1_1 "本办法" "未列事项" = false := by decide
example : listedPair_fdfd2162f3a1_1 "未列对象" "中华人民共和国人民防空法" = false := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第九条（节选）　结合地面建筑修建的防空地下室由建设主体修建，纳入基本建设投资计划。
地方制度、责任单位和适用事项
-/
-- 限结合地面建筑修建防空地下室的建设方和投资安排。第一项取「建设主体」这类主体或条件，第二项取「纳入基本建设投资计划」这类对应事项。
def listedPair_fdfd2162f3a1_9 (scope item : String) : Bool :=
  (["建设主体"] : List String).contains scope && (["纳入基本建设投资计划"] : List String).contains item
theorem rule_fdfd2162f3a1_9 (s i : String) :
    listedPair_fdfd2162f3a1_9 s i = true ↔ s ∈ (["建设主体"] : List String) ∧ i ∈ (["纳入基本建设投资计划"] : List String) := by
  simp only [listedPair_fdfd2162f3a1_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fdfd2162f3a1_9 "建设主体" "纳入基本建设投资计划" = true := by decide
example : listedPair_fdfd2162f3a1_9 "建设主体" "纳入基本建设投资计划" = true := by decide
example : listedPair_fdfd2162f3a1_9 "建设主体" "未列事项" = false := by decide
example : listedPair_fdfd2162f3a1_9 "未列对象" "纳入基本建设投资计划" = false := by decide

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第十三条（节选）　农民专业合作社从事种植养殖业，其种植、养殖环节用电执行农业生产电价。
地方制度、责任单位和适用事项
-/
-- 农民专业合作社从事种养业在相应环节的电价。第一项取「种植」这类主体或条件，第二项取「农业生产电价」这类对应事项。
def listedPair_a62a4bae143c_13 (scope item : String) : Bool :=
  (["种植", "养殖"] : List String).contains scope && (["农业生产电价"] : List String).contains item
theorem rule_a62a4bae143c_13 (s i : String) :
    listedPair_a62a4bae143c_13 s i = true ↔ s ∈ (["种植", "养殖"] : List String) ∧ i ∈ (["农业生产电价"] : List String) := by
  simp only [listedPair_a62a4bae143c_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a62a4bae143c_13 "种植" "农业生产电价" = true := by decide
example : listedPair_a62a4bae143c_13 "养殖" "农业生产电价" = true := by decide
example : listedPair_a62a4bae143c_13 "种植" "未列事项" = false := by decide
example : listedPair_a62a4bae143c_13 "未列对象" "农业生产电价" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三条（节选）　国防动员建设应当建立健全与国防安全需要相适应、与经济社会发展相协调、与突发事件应急机制相衔接的国防动员体系。
地方制度、责任单位和适用事项
-/
-- 仅核对需分别适应、协调和衔接的事项。第一项取「国防动员体系」这类主体或条件，第二项取「国防安全需要」这类对应事项。
def listedPair_34a2ba448c9c_3 (scope item : String) : Bool :=
  (["国防动员体系"] : List String).contains scope && (["国防安全需要", "经济社会发展", "突发事件应急机制"] : List String).contains item
theorem rule_34a2ba448c9c_3 (s i : String) :
    listedPair_34a2ba448c9c_3 s i = true ↔ s ∈ (["国防动员体系"] : List String) ∧ i ∈ (["国防安全需要", "经济社会发展", "突发事件应急机制"] : List String) := by
  simp only [listedPair_34a2ba448c9c_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_34a2ba448c9c_3 "国防动员体系" "国防安全需要" = true := by decide
example : listedPair_34a2ba448c9c_3 "国防动员体系" "突发事件应急机制" = true := by decide
example : listedPair_34a2ba448c9c_3 "国防动员体系" "未列事项" = false := by decide
example : listedPair_34a2ba448c9c_3 "未列对象" "突发事件应急机制" = false := by decide

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十一条（节选）　教师考核结果分为优秀、合格、基本合格、不合格四个等次，记入教师考核档案，作为受聘任教、晋升工资的重要依据。
地方制度、责任单位和适用事项
-/
-- 应当记入考核档案的等次。第一项取「教师考核结果」这类主体或条件，第二项取「优秀」这类对应事项。
def listedPair_db3efb96d407_21 (scope item : String) : Bool :=
  (["教师考核结果"] : List String).contains scope && (["优秀", "合格", "基本合格", "不合格"] : List String).contains item
theorem rule_db3efb96d407_21 (s i : String) :
    listedPair_db3efb96d407_21 s i = true ↔ s ∈ (["教师考核结果"] : List String) ∧ i ∈ (["优秀", "合格", "基本合格", "不合格"] : List String) := by
  simp only [listedPair_db3efb96d407_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_db3efb96d407_21 "教师考核结果" "优秀" = true := by decide
example : listedPair_db3efb96d407_21 "教师考核结果" "不合格" = true := by decide
example : listedPair_db3efb96d407_21 "教师考核结果" "未列事项" = false := by decide
example : listedPair_db3efb96d407_21 "未列对象" "不合格" = false := by decide

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第四条（节选）　野生动物的保护管理，应当坚持加强资源保护、积极驯养繁殖、合理开发利用的方针，实行统一领导、分级负责的管理制度。
地方制度、责任单位和适用事项
-/
-- 应坚持的方针。第一项取「野生动物的保护管理」这类主体或条件，第二项取「加强资源保护」这类对应事项。
def listedPair_5354f9d80627_4 (scope item : String) : Bool :=
  (["野生动物的保护管理"] : List String).contains scope && (["加强资源保护", "积极驯养繁殖", "合理开发利用"] : List String).contains item
theorem rule_5354f9d80627_4 (s i : String) :
    listedPair_5354f9d80627_4 s i = true ↔ s ∈ (["野生动物的保护管理"] : List String) ∧ i ∈ (["加强资源保护", "积极驯养繁殖", "合理开发利用"] : List String) := by
  simp only [listedPair_5354f9d80627_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5354f9d80627_4 "野生动物的保护管理" "加强资源保护" = true := by decide
example : listedPair_5354f9d80627_4 "野生动物的保护管理" "合理开发利用" = true := by decide
example : listedPair_5354f9d80627_4 "野生动物的保护管理" "未列事项" = false := by decide
example : listedPair_5354f9d80627_4 "未列对象" "合理开发利用" = false := by decide

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第四条（节选）　集会、游行、示威的主管机关，是集会、游行、示威举行地的市、县公安局，城市公安分局。
地方制度、责任单位和适用事项
-/
-- 首句限一般情形下举行地的部分主管机关，跨区另计。第一项取「集会」这类主体或条件，第二项取「县公安局」这类对应事项。
def listedPair_f5ce9bba9c43_4 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["县公安局", "城市公安分局"] : List String).contains item
theorem rule_f5ce9bba9c43_4 (s i : String) :
    listedPair_f5ce9bba9c43_4 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["县公安局", "城市公安分局"] : List String) := by
  simp only [listedPair_f5ce9bba9c43_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f5ce9bba9c43_4 "集会" "县公安局" = true := by decide
example : listedPair_f5ce9bba9c43_4 "示威" "城市公安分局" = true := by decide
example : listedPair_f5ce9bba9c43_4 "集会" "未列事项" = false := by decide
example : listedPair_f5ce9bba9c43_4 "未列对象" "城市公安分局" = false := by decide

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第七条（节选）　民用机场净空保护区域，是指为保障航空器在机场安全起飞和降落，按照民用机场净空障碍物限制图的要求划设的一定空间范围。
地方制度、责任单位和适用事项
-/
-- 界定区域的依据。第一项取「民用机场净空保护区域」这类主体或条件，第二项取「民用机场净空障碍物限制图」这类对应事项。
def listedPair_d4fdb04e05a8_7 (scope item : String) : Bool :=
  (["民用机场净空保护区域"] : List String).contains scope && (["民用机场净空障碍物限制图"] : List String).contains item
theorem rule_d4fdb04e05a8_7 (s i : String) :
    listedPair_d4fdb04e05a8_7 s i = true ↔ s ∈ (["民用机场净空保护区域"] : List String) ∧ i ∈ (["民用机场净空障碍物限制图"] : List String) := by
  simp only [listedPair_d4fdb04e05a8_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d4fdb04e05a8_7 "民用机场净空保护区域" "民用机场净空障碍物限制图" = true := by decide
example : listedPair_d4fdb04e05a8_7 "民用机场净空保护区域" "民用机场净空障碍物限制图" = true := by decide
example : listedPair_d4fdb04e05a8_7 "民用机场净空保护区域" "未列事项" = false := by decide
example : listedPair_d4fdb04e05a8_7 "未列对象" "民用机场净空障碍物限制图" = false := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十二条（节选）　生产、储存、经营易燃易爆危险品的场所不得与居住场所设置在同一建筑物内，并应当与居住场所保持安全距离。
地方制度、责任单位和适用事项
-/
-- 易燃易爆危险品场所禁止同楼设置的另一用途。第一项取「生产」这类主体或条件，第二项取「居住场所」这类对应事项。
def listedPair_0292a1a33743_32 (scope item : String) : Bool :=
  (["生产", "储存", "经营"] : List String).contains scope && (["居住场所"] : List String).contains item
theorem rule_0292a1a33743_32 (s i : String) :
    listedPair_0292a1a33743_32 s i = true ↔ s ∈ (["生产", "储存", "经营"] : List String) ∧ i ∈ (["居住场所"] : List String) := by
  simp only [listedPair_0292a1a33743_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0292a1a33743_32 "生产" "居住场所" = true := by decide
example : listedPair_0292a1a33743_32 "经营" "居住场所" = true := by decide
example : listedPair_0292a1a33743_32 "生产" "未列事项" = false := by decide
example : listedPair_0292a1a33743_32 "未列对象" "居住场所" = false := by decide

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第七条（节选）　省人民政府畜牧兽医行政主管部门设立由专业人员组成的畜禽遗传资源委员会，承担本省畜禽遗传资源的鉴定、评估、保护与利用规划论证及有关咨询工作。
地方制度、责任单位和适用事项
-/
-- 由主管部门设立的委员会。第一项取「省人民政府畜牧兽医行政主管部门」这类主体或条件，第二项取「畜禽遗传资源委员会」这类对应事项。
def listedPair_84aaa05e14de_7 (scope item : String) : Bool :=
  (["省人民政府畜牧兽医行政主管部门"] : List String).contains scope && (["畜禽遗传资源委员会"] : List String).contains item
theorem rule_84aaa05e14de_7 (s i : String) :
    listedPair_84aaa05e14de_7 s i = true ↔ s ∈ (["省人民政府畜牧兽医行政主管部门"] : List String) ∧ i ∈ (["畜禽遗传资源委员会"] : List String) := by
  simp only [listedPair_84aaa05e14de_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_84aaa05e14de_7 "省人民政府畜牧兽医行政主管部门" "畜禽遗传资源委员会" = true := by decide
example : listedPair_84aaa05e14de_7 "省人民政府畜牧兽医行政主管部门" "畜禽遗传资源委员会" = true := by decide
example : listedPair_84aaa05e14de_7 "省人民政府畜牧兽医行政主管部门" "未列事项" = false := by decide
example : listedPair_84aaa05e14de_7 "未列对象" "畜禽遗传资源委员会" = false := by decide

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第二十八条（节选）　同一农作物、林木品种在申请新品种保护和品种审定、登记、认定、引种备案、推广、销售时只能使用同一名称。
地方制度、责任单位和适用事项
-/
-- 同一品种在相应环节仅能使用同名。第一项取「农作物」这类主体或条件，第二项取「申请新品种保护」这类对应事项。
def listedPair_359a14a5b043_28 (scope item : String) : Bool :=
  (["农作物", "林木"] : List String).contains scope && (["申请新品种保护", "审定", "登记", "认定", "引种备案", "推广", "销售"] : List String).contains item
theorem rule_359a14a5b043_28 (s i : String) :
    listedPair_359a14a5b043_28 s i = true ↔ s ∈ (["农作物", "林木"] : List String) ∧ i ∈ (["申请新品种保护", "审定", "登记", "认定", "引种备案", "推广", "销售"] : List String) := by
  simp only [listedPair_359a14a5b043_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_359a14a5b043_28 "农作物" "申请新品种保护" = true := by decide
example : listedPair_359a14a5b043_28 "林木" "销售" = true := by decide
example : listedPair_359a14a5b043_28 "农作物" "未列事项" = false := by decide
example : listedPair_359a14a5b043_28 "未列对象" "销售" = false := by decide

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十五条（节选）　本条例第十八条、第二十条第二款、第二十一条以及第二十二条第（一）、（四）、（六）、（七）项关于邮政企业、邮件和邮政车辆的规定，适用于快递企业、快件和快递车辆。
地方制度、责任单位和适用事项
-/
-- 仅译本条列举条款中关于邮政企业的规定扩展适用至快递企业这一对应关系。第一项取「邮政企业」这类主体或条件，第二项取「快递企业」这类对应事项。
def listedPair_2c9507505cfe_35 (scope item : String) : Bool :=
  (["邮政企业"] : List String).contains scope && (["快递企业"] : List String).contains item
theorem rule_2c9507505cfe_35 (s i : String) :
    listedPair_2c9507505cfe_35 s i = true ↔ s ∈ (["邮政企业"] : List String) ∧ i ∈ (["快递企业"] : List String) := by
  simp only [listedPair_2c9507505cfe_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2c9507505cfe_35 "邮政企业" "快递企业" = true := by decide
example : listedPair_2c9507505cfe_35 "邮政企业" "快递企业" = true := by decide
example : listedPair_2c9507505cfe_35 "邮政企业" "未列事项" = false := by decide
example : listedPair_2c9507505cfe_35 "未列对象" "快递企业" = false := by decide

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十五条（节选）　铁路运输企业应当在车站、列车等场所以及网络等媒体公告国家规定的禁止、限制携带和托运物品目录，依法对旅客及其随身携带、托运的行李物品进行安全检查，并有权拒绝不接受安全检查的旅客进站乘车和托运行李物品。
地方制度、责任单位和适用事项
-/
-- 应公告国家规定的禁限携带及托运物品目录的渠道。第一项取「铁路运输企业」这类主体或条件，第二项取「车站」这类对应事项。
def listedPair_de1fa597a792_35 (scope item : String) : Bool :=
  (["铁路运输企业"] : List String).contains scope && (["车站", "列车", "网络"] : List String).contains item
theorem rule_de1fa597a792_35 (s i : String) :
    listedPair_de1fa597a792_35 s i = true ↔ s ∈ (["铁路运输企业"] : List String) ∧ i ∈ (["车站", "列车", "网络"] : List String) := by
  simp only [listedPair_de1fa597a792_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_de1fa597a792_35 "铁路运输企业" "车站" = true := by decide
example : listedPair_de1fa597a792_35 "铁路运输企业" "网络" = true := by decide
example : listedPair_de1fa597a792_35 "铁路运输企业" "未列事项" = false := by decide
example : listedPair_de1fa597a792_35 "未列对象" "网络" = false := by decide

end LocalLaw.Supplement
