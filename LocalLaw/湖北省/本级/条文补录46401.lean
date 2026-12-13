import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第八条（节选）　管理人员由当地人民政府指定，报当地军分区（警备区）备案。
条文明列的对象与对应事项
-/
-- 仅译本条前句明确委托地方政府管理时的人员指定及备案事项。第一项取「管理人员」这类主体或条件，第二项取「当地人民政府指定」这类对应事项。
def listedPair_bed2130fce79_8 (scope item : String) : Bool :=
  (["管理人员"] : List String).contains scope && (["当地人民政府指定", "报当地军分区（警备区）备案"] : List String).contains item
theorem rule_bed2130fce79_8 (s i : String) :
    listedPair_bed2130fce79_8 s i = true ↔ s ∈ (["管理人员"] : List String) ∧ i ∈ (["当地人民政府指定", "报当地军分区（警备区）备案"] : List String) := by
  simp only [listedPair_bed2130fce79_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2130fce79_8 "管理人员" "当地人民政府指定" = true := by decide
example : listedPair_bed2130fce79_8 "管理人员" "报当地军分区（警备区）备案" = true := by decide
example : listedPair_bed2130fce79_8 "管理人员" "未列事项" = false := by decide
example : listedPair_bed2130fce79_8 "未列对象" "报当地军分区（警备区）备案" = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十条（节选）　军事禁区、军事管理区及军事禁区外围安全控制范围，按照国务院、中央军委的有关规定划定。
条文明列的对象与对应事项
-/
-- 仅核对原文两类区域划定时转引的规定来源。第一项取「军事禁区」这类主体或条件，第二项取「国务院」这类对应事项。
def listedPair_bed2130fce79_10 (scope item : String) : Bool :=
  (["军事禁区", "军事管理区"] : List String).contains scope && (["国务院", "中央军委"] : List String).contains item
theorem rule_bed2130fce79_10 (s i : String) :
    listedPair_bed2130fce79_10 s i = true ↔ s ∈ (["军事禁区", "军事管理区"] : List String) ∧ i ∈ (["国务院", "中央军委"] : List String) := by
  simp only [listedPair_bed2130fce79_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2130fce79_10 "军事禁区" "国务院" = true := by decide
example : listedPair_bed2130fce79_10 "军事管理区" "中央军委" = true := by decide
example : listedPair_bed2130fce79_10 "军事禁区" "未列事项" = false := by decide
example : listedPair_bed2130fce79_10 "未列对象" "中央军委" = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第十七条（节选）　应认真填写《军事设施保护区域划定意见图表》和《军事设施保护区域审批报告表》，并按要求加盖划定意见申请单位和当地人民政府印章。
条文明列的对象与对应事项
-/
-- 核对原文两份表格按要求加盖印章的主体，范围判定另计。第一项取「加盖」这类主体或条件，第二项取「划定意见申请单位」这类对应事项。
def listedPair_bed2130fce79_17 (scope item : String) : Bool :=
  (["加盖"] : List String).contains scope && (["划定意见申请单位", "当地人民政府"] : List String).contains item
theorem rule_bed2130fce79_17 (s i : String) :
    listedPair_bed2130fce79_17 s i = true ↔ s ∈ (["加盖"] : List String) ∧ i ∈ (["划定意见申请单位", "当地人民政府"] : List String) := by
  simp only [listedPair_bed2130fce79_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2130fce79_17 "加盖" "划定意见申请单位" = true := by decide
example : listedPair_bed2130fce79_17 "加盖" "当地人民政府" = true := by decide
example : listedPair_bed2130fce79_17 "加盖" "未列事项" = false := by decide
example : listedPair_bed2130fce79_17 "未列对象" "当地人民政府" = false := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十二条（节选）　在军事禁区外围安全控制范围内，当地群众可以从事不影响军事设施安全和使用效能的活动。军事禁区、军事管理区内，不得擅自砍伐林木、种植作物、放牧和进行其他作业
条文明列的对象与对应事项
-/
-- 限本条禁止擅自实施的三类土地利用行为，是否已经获得许可另核。第一项取「军事禁区」这类主体或条件，第二项取「砍伐林木」这类对应事项。
def listedPair_bed2130fce79_22 (scope item : String) : Bool :=
  (["军事禁区", "军事管理区"] : List String).contains scope && (["砍伐林木", "种植作物", "放牧"] : List String).contains item
theorem rule_bed2130fce79_22 (s i : String) :
    listedPair_bed2130fce79_22 s i = true ↔ s ∈ (["军事禁区", "军事管理区"] : List String) ∧ i ∈ (["砍伐林木", "种植作物", "放牧"] : List String) := by
  simp only [listedPair_bed2130fce79_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bed2130fce79_22 "军事禁区" "砍伐林木" = true := by decide
example : listedPair_bed2130fce79_22 "军事管理区" "放牧" = true := by decide
example : listedPair_bed2130fce79_22 "军事禁区" "未列事项" = false := by decide
example : listedPair_bed2130fce79_22 "未列对象" "放牧" = false := by decide

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第二十一条（节选）　及时对畜禽粪便、废水和其他废弃物进行收集、清运和消毒，保障生产环境符合防疫要求。
条文明列的对象与对应事项
-/
-- 仅译前述场所对所列废弃物及时收集、清运的责任，不涉及后续技术过程。第一项取「畜禽粪便」这类主体或条件，第二项取「收集」这类对应事项。
def listedPair_9375f55d4569_21 (scope item : String) : Bool :=
  (["畜禽粪便", "废水", "其他废弃物"] : List String).contains scope && (["收集", "清运"] : List String).contains item
theorem rule_9375f55d4569_21 (s i : String) :
    listedPair_9375f55d4569_21 s i = true ↔ s ∈ (["畜禽粪便", "废水", "其他废弃物"] : List String) ∧ i ∈ (["收集", "清运"] : List String) := by
  simp only [listedPair_9375f55d4569_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9375f55d4569_21 "畜禽粪便" "收集" = true := by decide
example : listedPair_9375f55d4569_21 "其他废弃物" "清运" = true := by decide
example : listedPair_9375f55d4569_21 "畜禽粪便" "未列事项" = false := by decide
example : listedPair_9375f55d4569_21 "未列对象" "清运" = false := by decide

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十八条（节选）　制定和完善相应的工作预案与措施，
条文明列的对象与对应事项
-/
-- 仅译本条所指单位对工作预案与措施的文件职责，单位范围由外部核实。第一项取「制定」这类主体或条件，第二项取「工作预案」这类对应事项。
def listedPair_34a2ba448c9c_38 (scope item : String) : Bool :=
  (["制定", "完善"] : List String).contains scope && (["工作预案", "措施"] : List String).contains item
theorem rule_34a2ba448c9c_38 (s i : String) :
    listedPair_34a2ba448c9c_38 s i = true ↔ s ∈ (["制定", "完善"] : List String) ∧ i ∈ (["工作预案", "措施"] : List String) := by
  simp only [listedPair_34a2ba448c9c_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_34a2ba448c9c_38 "制定" "工作预案" = true := by decide
example : listedPair_34a2ba448c9c_38 "完善" "措施" = true := by decide
example : listedPair_34a2ba448c9c_38 "制定" "未列事项" = false := by decide
example : listedPair_34a2ba448c9c_38 "未列对象" "措施" = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二条（节选）　本条例所称实验动物，是指经人工饲育，对其携带的微生物实行控制，遗传背景明确或者来源清楚的用于科学研究、教学、生产和检定以及其他科学实验的动物。
条文明列的对象与对应事项
-/
-- 仅核对定义中明确列举的用途，满足该用途不足以认定实验动物资格。第一项取「实验动物」这类主体或条件，第二项取「科学研究」这类对应事项。
def listedPair_2128ffcf33db_2 (scope item : String) : Bool :=
  (["实验动物"] : List String).contains scope && (["科学研究", "教学", "生产", "检定"] : List String).contains item
theorem rule_2128ffcf33db_2 (s i : String) :
    listedPair_2128ffcf33db_2 s i = true ↔ s ∈ (["实验动物"] : List String) ∧ i ∈ (["科学研究", "教学", "生产", "检定"] : List String) := by
  simp only [listedPair_2128ffcf33db_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2128ffcf33db_2 "实验动物" "科学研究" = true := by decide
example : listedPair_2128ffcf33db_2 "实验动物" "检定" = true := by decide
example : listedPair_2128ffcf33db_2 "实验动物" "未列事项" = false := by decide
example : listedPair_2128ffcf33db_2 "未列对象" "检定" = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第二十六条（节选）　不再使用的实验动物活体、尸体及废弃物、废水、废气等，应当经无害化处理。
条文明列的对象与对应事项
-/
-- 仅译条文所列三类废物处置的原则义务，不规定具体操作。第一项取「废弃物」这类主体或条件，第二项取「无害化处理」这类对应事项。
def listedPair_2128ffcf33db_26 (scope item : String) : Bool :=
  (["废弃物", "废水", "废气"] : List String).contains scope && (["无害化处理"] : List String).contains item
theorem rule_2128ffcf33db_26 (s i : String) :
    listedPair_2128ffcf33db_26 s i = true ↔ s ∈ (["废弃物", "废水", "废气"] : List String) ∧ i ∈ (["无害化处理"] : List String) := by
  simp only [listedPair_2128ffcf33db_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2128ffcf33db_26 "废弃物" "无害化处理" = true := by decide
example : listedPair_2128ffcf33db_26 "废气" "无害化处理" = true := by decide
example : listedPair_2128ffcf33db_26 "废弃物" "未列事项" = false := by decide
example : listedPair_2128ffcf33db_26 "未列对象" "无害化处理" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十八条（节选）　民兵、预备役人员军事训练，主要由县级人民武装部、预备役部队团以上机关和具备条件的企业事业单位人民武装部组织实施，
条文明列的对象与对应事项
-/
-- 仅译本条列明人员训练的主要组织机关范围，后句另计。第一项取「民兵」这类主体或条件，第二项取「县级人民武装部」这类对应事项。
def listedPair_0a42eeb04ecb_18 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["县级人民武装部", "预备役部队团以上机关", "具备条件的企业事业单位人民武装部"] : List String).contains item
theorem rule_0a42eeb04ecb_18 (s i : String) :
    listedPair_0a42eeb04ecb_18 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["县级人民武装部", "预备役部队团以上机关", "具备条件的企业事业单位人民武装部"] : List String) := by
  simp only [listedPair_0a42eeb04ecb_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a42eeb04ecb_18 "民兵" "县级人民武装部" = true := by decide
example : listedPair_0a42eeb04ecb_18 "预备役人员" "具备条件的企业事业单位人民武装部" = true := by decide
example : listedPair_0a42eeb04ecb_18 "民兵" "未列事项" = false := by decide
example : listedPair_0a42eeb04ecb_18 "未列对象" "具备条件的企业事业单位人民武装部" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十三条（节选）　平时做好登记建档工作，需要时依法征用。
条文明列的对象与对应事项
-/
-- 仅核对条文前句民兵和预备役部队所需通用装备的平时登记及建档职责。第一项取「平时」这类主体或条件，第二项取「登记」这类对应事项。
def listedPair_0a42eeb04ecb_23 (scope item : String) : Bool :=
  (["平时"] : List String).contains scope && (["登记", "建档"] : List String).contains item
theorem rule_0a42eeb04ecb_23 (s i : String) :
    listedPair_0a42eeb04ecb_23 s i = true ↔ s ∈ (["平时"] : List String) ∧ i ∈ (["登记", "建档"] : List String) := by
  simp only [listedPair_0a42eeb04ecb_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a42eeb04ecb_23 "平时" "登记" = true := by decide
example : listedPair_0a42eeb04ecb_23 "平时" "建档" = true := by decide
example : listedPair_0a42eeb04ecb_23 "平时" "未列事项" = false := by decide
example : listedPair_0a42eeb04ecb_23 "未列对象" "建档" = false := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十四条（节选）　民兵、预备役部队的平时兵员动用包括组织民兵、预备役人员参加战备执勤、维护社会治安、抢险救灾、成建制参加地方经济建设和依法完成其他任务。
条文明列的对象与对应事项
-/
-- 仅核对本条明列的三类平时公共事务。第一项取「平时兵员动用」这类主体或条件，第二项取「维护社会治安」这类对应事项。
def listedPair_0a42eeb04ecb_24 (scope item : String) : Bool :=
  (["平时兵员动用"] : List String).contains scope && (["维护社会治安", "抢险救灾", "成建制参加地方经济建设"] : List String).contains item
theorem rule_0a42eeb04ecb_24 (s i : String) :
    listedPair_0a42eeb04ecb_24 s i = true ↔ s ∈ (["平时兵员动用"] : List String) ∧ i ∈ (["维护社会治安", "抢险救灾", "成建制参加地方经济建设"] : List String) := by
  simp only [listedPair_0a42eeb04ecb_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0a42eeb04ecb_24 "平时兵员动用" "维护社会治安" = true := by decide
example : listedPair_0a42eeb04ecb_24 "平时兵员动用" "成建制参加地方经济建设" = true := by decide
example : listedPair_0a42eeb04ecb_24 "平时兵员动用" "未列事项" = false := by decide
example : listedPair_0a42eeb04ecb_24 "未列对象" "成建制参加地方经济建设" = false := by decide

end LocalLaw.Supplement
