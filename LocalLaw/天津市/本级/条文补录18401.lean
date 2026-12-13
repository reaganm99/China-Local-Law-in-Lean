import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十四条（节选）　市和区县人民政府应当按照国家产业结构调整方向和支持重点，
首项明确行为的履行义务
-/
def check_fd08311c2ccb_34 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区县人民政府", "", "按照国家产业结构调整方向和支持重点", .duty⟩
theorem rule_fd08311c2ccb_34 (e : Evidence) :
    review check_fd08311c2ccb_34 e = outcome check_fd08311c2ccb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd08311c2ccb_34.context = .yes ∧ e.party check_fd08311c2ccb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd08311c2ccb_34.action = .yes ∧ qualification check_fd08311c2ccb_34 e = .yes :=
  review_iff check_fd08311c2ccb_34 e
example : tests check_fd08311c2ccb_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第七条（节选）　市和相关区人民政府应当采取措施完善海水淡化产业链，
首项明确行为的履行义务
-/
def check_7dd19bbaff8f_7 : Rule :=
  ⟨"本条适用范围与共同条件", "市和相关区人民政府", "", "采取措施完善海水淡化产业链", .duty⟩
theorem rule_7dd19bbaff8f_7 (e : Evidence) :
    review check_7dd19bbaff8f_7 e = outcome check_7dd19bbaff8f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7dd19bbaff8f_7.context = .yes ∧ e.party check_7dd19bbaff8f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7dd19bbaff8f_7.action = .yes ∧ qualification check_7dd19bbaff8f_7 e = .yes :=
  review_iff check_7dd19bbaff8f_7 e
example : tests check_7dd19bbaff8f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十九条（节选）　医院应当加强对医务人员的教育和管理，
首项明确行为的履行义务
-/
def check_2fec6f709158_19 : Rule :=
  ⟨"医院", "本分句依上下文确定的适用主体", "", "加强对医务人员的教育和管理", .duty⟩
theorem rule_2fec6f709158_19 (e : Evidence) :
    review check_2fec6f709158_19 e = outcome check_2fec6f709158_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fec6f709158_19.context = .yes ∧ e.party check_2fec6f709158_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fec6f709158_19.action = .yes ∧ qualification check_2fec6f709158_19 e = .yes :=
  review_iff check_2fec6f709158_19 e
example : tests check_2fec6f709158_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十四条（节选）　规划地表为绿地、公园、广场、停车场等无大型建筑物的地块，地下可以作为单建项目规划建设用地，
首项明确行为的选择办理
-/
def check_d03b7849f840_24 : Rule :=
  ⟨"规划地表为绿地、公园、广场、停车场等无大型建筑物的地块，地下", "本分句依上下文确定的适用主体", "", "作为单建项目规划建设用地", .choice⟩
theorem rule_d03b7849f840_24 (e : Evidence) :
    review check_d03b7849f840_24 e = outcome check_d03b7849f840_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d03b7849f840_24.context = .yes ∧ e.party check_d03b7849f840_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d03b7849f840_24.action = .yes ∧ qualification check_d03b7849f840_24 e = .yes :=
  review_iff check_d03b7849f840_24 e
example : tests check_d03b7849f840_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十六条（节选）　地铁、公交、车站、机场、旅游景点等人员聚集和流动的公共场所，应当建立性骚扰预防和干预机制，
首项明确行为的履行义务
-/
def check_a245b9d067f2_26 : Rule :=
  ⟨"地铁、公交、车站、机场、旅游景点等人员聚集和流动的公共场所，", "本分句依上下文确定的适用主体", "", "建立性骚扰预防和干预机制", .duty⟩
theorem rule_a245b9d067f2_26 (e : Evidence) :
    review check_a245b9d067f2_26 e = outcome check_a245b9d067f2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a245b9d067f2_26.context = .yes ∧ e.party check_a245b9d067f2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a245b9d067f2_26.action = .yes ∧ qualification check_a245b9d067f2_26 e = .yes :=
  review_iff check_a245b9d067f2_26 e
example : tests check_a245b9d067f2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十一条（节选）　学校应当保障体育教学活动按照教学计划、课程标准和教材要求实施，
首项明确行为的履行义务
-/
def check_3812ede41d41_21 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "保障体育教学活动按照教学计划、课程标准和教材要求实施", .duty⟩
theorem rule_3812ede41d41_21 (e : Evidence) :
    review check_3812ede41d41_21 e = outcome check_3812ede41d41_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3812ede41d41_21.context = .yes ∧ e.party check_3812ede41d41_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3812ede41d41_21.action = .yes ∧ qualification check_3812ede41d41_21 e = .yes :=
  review_iff check_3812ede41d41_21 e
example : tests check_3812ede41d41_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十二条（节选）　婚检机构必须严格执行市有关部门核定的婚前医学检查收费标准，
首项明确行为的履行义务
-/
def check_2f6c88a4c174_12 : Rule :=
  ⟨"本条适用范围与共同条件", "婚检机构", "严格", "执行市有关部门核定的婚前医学检查收费标准", .duty⟩
theorem rule_2f6c88a4c174_12 (e : Evidence) :
    review check_2f6c88a4c174_12 e = outcome check_2f6c88a4c174_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f6c88a4c174_12.context = .yes ∧ e.party check_2f6c88a4c174_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f6c88a4c174_12.action = .yes ∧ qualification check_2f6c88a4c174_12 e = .yes :=
  review_iff check_2f6c88a4c174_12 e
example : tests check_2f6c88a4c174_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第四十八条（节选）　市墙体材料革新和建筑节能管理机构进行监督管理时，有权进入建筑物和施工现场进行检查，
首项明确行为的行使权利
-/
def check_733c1a1fa6bb_48 : Rule :=
  ⟨"市墙体材料革新和建筑节能管理机构进行监督管理时，", "本分句依上下文确定的适用主体", "", "进入建筑物和施工现场进行检查", .right⟩
theorem rule_733c1a1fa6bb_48 (e : Evidence) :
    review check_733c1a1fa6bb_48 e = outcome check_733c1a1fa6bb_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_733c1a1fa6bb_48.context = .yes ∧ e.party check_733c1a1fa6bb_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_733c1a1fa6bb_48.action = .yes ∧ qualification check_733c1a1fa6bb_48 e = .yes :=
  review_iff check_733c1a1fa6bb_48 e
example : tests check_733c1a1fa6bb_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第二十九条（节选）　国家规定超过一定规模的危险性较大的分部分项工程，在风险点位施工前，建设单位应当组织施工单位技术负责人、项目总监理工程师、设计单位技术负责人、工程监测单位项目负责人以及有关勘察单位技术负责人，
首项明确行为的履行义务
-/
def check_a0e88c5e36be_29 : Rule :=
  ⟨"国家规定超过一定规模的危险性较大的分部分项工程，在风险点位施工前", "建设单位", "", "组织施工单位技术负责人、项目总监理工程师、设计单位技术负责人、工程监测单位项目负责人以及有关勘察单位技术负责人", .duty⟩
theorem rule_a0e88c5e36be_29 (e : Evidence) :
    review check_a0e88c5e36be_29 e = outcome check_a0e88c5e36be_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0e88c5e36be_29.context = .yes ∧ e.party check_a0e88c5e36be_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0e88c5e36be_29.action = .yes ∧ qualification check_a0e88c5e36be_29 e = .yes :=
  review_iff check_a0e88c5e36be_29 e
example : tests check_a0e88c5e36be_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十一条（节选）　市和区人民政府征兵办公室应当组织召开会议集体审定新兵，
首项明确行为的履行义务
-/
def check_944667664713_21 : Rule :=
  ⟨"市和区人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "组织召开会议集体审定新兵", .duty⟩
theorem rule_944667664713_21 (e : Evidence) :
    review check_944667664713_21 e = outcome check_944667664713_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_944667664713_21.context = .yes ∧ e.party check_944667664713_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_944667664713_21.action = .yes ∧ qualification check_944667664713_21 e = .yes :=
  review_iff check_944667664713_21 e
example : tests check_944667664713_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十一条（节选）　参加基本医疗保险的京津冀社会保障卡持卡人，可以持社会保障卡在三地的定点医药机构就医购药，
首项明确行为的选择办理
-/
def check_40bc20663135_11 : Rule :=
  ⟨"参加基本医疗保险的京津冀社会保障卡持卡人，", "本分句依上下文确定的适用主体", "", "持社会保障卡在三地的定点医药机构就医购药", .choice⟩
theorem rule_40bc20663135_11 (e : Evidence) :
    review check_40bc20663135_11 e = outcome check_40bc20663135_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_40bc20663135_11.context = .yes ∧ e.party check_40bc20663135_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40bc20663135_11.action = .yes ∧ qualification check_40bc20663135_11 e = .yes :=
  review_iff check_40bc20663135_11 e
example : tests check_40bc20663135_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十二条（节选）　学校、幼儿园及其教职员工应当尊重和保护未成年人的人格尊严，
首项明确行为的履行义务
-/
def check_e3984df81cb9_22 : Rule :=
  ⟨"学校、幼儿园及其教职员工", "本分句依上下文确定的适用主体", "", "尊重和保护未成年人的人格尊严", .duty⟩
theorem rule_e3984df81cb9_22 (e : Evidence) :
    review check_e3984df81cb9_22 e = outcome check_e3984df81cb9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3984df81cb9_22.context = .yes ∧ e.party check_e3984df81cb9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3984df81cb9_22.action = .yes ∧ qualification check_e3984df81cb9_22 e = .yes :=
  review_iff check_e3984df81cb9_22 e
example : tests check_e3984df81cb9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第四十二条（节选）　村民委员会成员要求辞去职务的，应当以书面形式向村民会议或者村民代表会议提出，
首项明确行为的履行义务
-/
def check_86e101a0c174_42 : Rule :=
  ⟨"村民委员会成员要求辞去职务的，", "本分句依上下文确定的适用主体", "", "以书面形式向村民会议或者村民代表会议提出", .duty⟩
theorem rule_86e101a0c174_42 (e : Evidence) :
    review check_86e101a0c174_42 e = outcome check_86e101a0c174_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_86e101a0c174_42.context = .yes ∧ e.party check_86e101a0c174_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86e101a0c174_42.action = .yes ∧ qualification check_86e101a0c174_42 e = .yes :=
  review_iff check_86e101a0c174_42 e
example : tests check_86e101a0c174_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十七条（节选）　市和区、县人民政府应当建立残疾人救助制度，
首项明确行为的履行义务
-/
def check_f1feda06fcc4_37 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区、县人民政府", "", "建立残疾人救助制度", .duty⟩
theorem rule_f1feda06fcc4_37 (e : Evidence) :
    review check_f1feda06fcc4_37 e = outcome check_f1feda06fcc4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1feda06fcc4_37.context = .yes ∧ e.party check_f1feda06fcc4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1feda06fcc4_37.action = .yes ∧ qualification check_f1feda06fcc4_37 e = .yes :=
  review_iff check_f1feda06fcc4_37 e
example : tests check_f1feda06fcc4_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第七条（节选）　任何单位和个人应当遵守沿海边防治安管理规定，
首项明确行为的履行义务
-/
def check_93b9635b56c0_7 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "遵守沿海边防治安管理规定", .duty⟩
theorem rule_93b9635b56c0_7 (e : Evidence) :
    review check_93b9635b56c0_7 e = outcome check_93b9635b56c0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9635b56c0_7.context = .yes ∧ e.party check_93b9635b56c0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9635b56c0_7.action = .yes ∧ qualification check_93b9635b56c0_7 e = .yes :=
  review_iff check_93b9635b56c0_7 e
example : tests check_93b9635b56c0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第十七条（节选）　公安边防部门进行沿海边防治安管理检查时，有关单位和个人应当予以配合，
首项明确行为的履行义务
-/
def check_93b9635b56c0_17 : Rule :=
  ⟨"公安边防部门进行沿海边防治安管理检查时", "有关单位和个人", "", "予以配合", .duty⟩
theorem rule_93b9635b56c0_17 (e : Evidence) :
    review check_93b9635b56c0_17 e = outcome check_93b9635b56c0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_93b9635b56c0_17.context = .yes ∧ e.party check_93b9635b56c0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93b9635b56c0_17.action = .yes ∧ qualification check_93b9635b56c0_17 e = .yes :=
  review_iff check_93b9635b56c0_17 e
example : tests check_93b9635b56c0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第二十四条（节选）　海域使用权人建设海洋工程项目，应当严格按照批准的海域使用界址和面积进行设计、施工，
首项明确行为的履行义务
-/
def check_8d1b01266d62_24 : Rule :=
  ⟨"海域使用权人建设海洋工程项目，", "本分句依上下文确定的适用主体", "严格", "按照批准的海域使用界址和面积进行设计、施工", .duty⟩
theorem rule_8d1b01266d62_24 (e : Evidence) :
    review check_8d1b01266d62_24 e = outcome check_8d1b01266d62_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d1b01266d62_24.context = .yes ∧ e.party check_8d1b01266d62_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d1b01266d62_24.action = .yes ∧ qualification check_8d1b01266d62_24 e = .yes :=
  review_iff check_8d1b01266d62_24 e
example : tests check_8d1b01266d62_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十条（节选）　病媒生物防治应当采用科学方法，
首项明确行为的履行义务
-/
def check_cdf1fbc5e57d_20 : Rule :=
  ⟨"病媒生物防治", "本分句依上下文确定的适用主体", "", "采用科学方法", .duty⟩
theorem rule_cdf1fbc5e57d_20 (e : Evidence) :
    review check_cdf1fbc5e57d_20 e = outcome check_cdf1fbc5e57d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf1fbc5e57d_20.context = .yes ∧ e.party check_cdf1fbc5e57d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf1fbc5e57d_20.action = .yes ∧ qualification check_cdf1fbc5e57d_20 e = .yes :=
  review_iff check_cdf1fbc5e57d_20 e
example : tests check_cdf1fbc5e57d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十二条（节选）　施工单位应当在施工工地设置垃圾、粪便、污水的收集处理设施，
首项明确行为的履行义务
-/
def check_cdf1fbc5e57d_32 : Rule :=
  ⟨"本条适用范围与共同条件", "施工单位", "", "在施工工地设置垃圾、粪便、污水的收集处理设施", .duty⟩
theorem rule_cdf1fbc5e57d_32 (e : Evidence) :
    review check_cdf1fbc5e57d_32 e = outcome check_cdf1fbc5e57d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf1fbc5e57d_32.context = .yes ∧ e.party check_cdf1fbc5e57d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf1fbc5e57d_32.action = .yes ∧ qualification check_cdf1fbc5e57d_32 e = .yes :=
  review_iff check_cdf1fbc5e57d_32 e
example : tests check_cdf1fbc5e57d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十四条（节选）　各级人民政府应当加强生物多样性保护，
首项明确行为的履行义务
-/
def check_bff3b40f8659_34 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "加强生物多样性保护", .duty⟩
theorem rule_bff3b40f8659_34 (e : Evidence) :
    review check_bff3b40f8659_34 e = outcome check_bff3b40f8659_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bff3b40f8659_34.context = .yes ∧ e.party check_bff3b40f8659_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bff3b40f8659_34.action = .yes ∧ qualification check_bff3b40f8659_34 e = .yes :=
  review_iff check_bff3b40f8659_34 e
example : tests check_bff3b40f8659_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第十一条（节选）　电力企业及其他电力设施所有人或者管理人，应当在架空电力线路穿越的人口密集地段、人员活动频繁地区、车辆和机械频繁穿越地段以及电力线路上的变压器平台、杆塔设立安全警示标志，
首项明确行为的履行义务
-/
def check_42d4e63e4bc2_11 : Rule :=
  ⟨"电力企业及其他电力设施所有人或者管理人，", "本分句依上下文确定的适用主体", "", "在架空电力线路穿越的人口密集地段、人员活动频繁地区、车辆和机械频繁穿越地段以及电力线路上的变压器平台、杆塔设立安全警示标志", .duty⟩
theorem rule_42d4e63e4bc2_11 (e : Evidence) :
    review check_42d4e63e4bc2_11 e = outcome check_42d4e63e4bc2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_42d4e63e4bc2_11.context = .yes ∧ e.party check_42d4e63e4bc2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42d4e63e4bc2_11.action = .yes ∧ qualification check_42d4e63e4bc2_11 e = .yes :=
  review_iff check_42d4e63e4bc2_11 e
example : tests check_42d4e63e4bc2_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十二条（节选）　各级人民政府及有关部门应当依法及时、准确公开政府信息，
首项明确行为的履行义务
-/
def check_2aa8d306f41a_22 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及有关部门", "", "依法及时、准确公开政府信息", .duty⟩
theorem rule_2aa8d306f41a_22 (e : Evidence) :
    review check_2aa8d306f41a_22 e = outcome check_2aa8d306f41a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_22.context = .yes ∧ e.party check_2aa8d306f41a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_22.action = .yes ∧ qualification check_2aa8d306f41a_22 e = .yes :=
  review_iff check_2aa8d306f41a_22 e
example : tests check_2aa8d306f41a_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十八条（节选）　社会治安综合治理中心应当对进驻单位的工作人员加强管理考核，
首项明确行为的履行义务
-/
def check_2aa8d306f41a_48 : Rule :=
  ⟨"社会治安综合治理中心", "本分句依上下文确定的适用主体", "", "对进驻单位的工作人员加强管理考核", .duty⟩
theorem rule_2aa8d306f41a_48 (e : Evidence) :
    review check_2aa8d306f41a_48 e = outcome check_2aa8d306f41a_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa8d306f41a_48.context = .yes ∧ e.party check_2aa8d306f41a_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa8d306f41a_48.action = .yes ∧ qualification check_2aa8d306f41a_48 e = .yes :=
  review_iff check_2aa8d306f41a_48 e
example : tests check_2aa8d306f41a_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第七条（节选）　管道企业应当遵守石油天然气管道保护、规划建设、安全生产、质量监督、环境保护等有关法律、法规，
首项明确行为的履行义务
-/
def check_90dd59f693af_7 : Rule :=
  ⟨"本条适用范围与共同条件", "管道企业", "", "遵守石油天然气管道保护、规划建设、安全生产、质量监督、环境保护等有关法律、法规", .duty⟩
theorem rule_90dd59f693af_7 (e : Evidence) :
    review check_90dd59f693af_7 e = outcome check_90dd59f693af_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd59f693af_7.context = .yes ∧ e.party check_90dd59f693af_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd59f693af_7.action = .yes ∧ qualification check_90dd59f693af_7 e = .yes :=
  review_iff check_90dd59f693af_7 e
example : tests check_90dd59f693af_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第二十三条（节选）　从事公路、铁路、水运、航空等交通运输的经营单位以及有关场站，应当建立健全禁毒检查工作机制，
首项明确行为的履行义务
-/
def check_059695ed251c_23 : Rule :=
  ⟨"从事公路、铁路、水运、航空等交通运输的经营单位以及有关场站，", "本分句依上下文确定的适用主体", "", "建立健全禁毒检查工作机制", .duty⟩
theorem rule_059695ed251c_23 (e : Evidence) :
    review check_059695ed251c_23 e = outcome check_059695ed251c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_059695ed251c_23.context = .yes ∧ e.party check_059695ed251c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059695ed251c_23.action = .yes ∧ qualification check_059695ed251c_23 e = .yes :=
  review_iff check_059695ed251c_23 e
example : tests check_059695ed251c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第二十七条（节选）　歌舞厅、游戏厅、旅馆、公共浴室、酒吧、互联网上网服务营业场所的经营者应当建立巡查制度，
首项明确行为的履行义务
-/
def check_059695ed251c_27 : Rule :=
  ⟨"本条适用范围与共同条件", "歌舞厅、游戏厅、旅馆、公共浴室、酒吧、互联网上网服务营业场所的经营者", "", "建立巡查制度", .duty⟩
theorem rule_059695ed251c_27 (e : Evidence) :
    review check_059695ed251c_27 e = outcome check_059695ed251c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_059695ed251c_27.context = .yes ∧ e.party check_059695ed251c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059695ed251c_27.action = .yes ∧ qualification check_059695ed251c_27 e = .yes :=
  review_iff check_059695ed251c_27 e
example : tests check_059695ed251c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第二十九条（节选）　从事公路、铁路、水运、航空等交通运输的经营单位，应当定期组织驾驶人员进行吸毒检测，
首项明确行为的履行义务
-/
def check_059695ed251c_29 : Rule :=
  ⟨"从事公路、铁路、水运、航空等交通运输的经营单位，", "本分句依上下文确定的适用主体", "定期", "组织驾驶人员进行吸毒检测", .duty⟩
theorem rule_059695ed251c_29 (e : Evidence) :
    review check_059695ed251c_29 e = outcome check_059695ed251c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_059695ed251c_29.context = .yes ∧ e.party check_059695ed251c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059695ed251c_29.action = .yes ∧ qualification check_059695ed251c_29 e = .yes :=
  review_iff check_059695ed251c_29 e
example : tests check_059695ed251c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十四条（节选）　对见义勇为人员的奖励和表彰应当公开进行，
首项明确行为的履行义务
-/
def check_43572fc1f7f1_14 : Rule :=
  ⟨"对见义勇为人员的奖励和表彰", "本分句依上下文确定的适用主体", "", "公开进行", .duty⟩
theorem rule_43572fc1f7f1_14 (e : Evidence) :
    review check_43572fc1f7f1_14 e = outcome check_43572fc1f7f1_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_43572fc1f7f1_14.context = .yes ∧ e.party check_43572fc1f7f1_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43572fc1f7f1_14.action = .yes ∧ qualification check_43572fc1f7f1_14 e = .yes :=
  review_iff check_43572fc1f7f1_14 e
example : tests check_43572fc1f7f1_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十四条（节选）　发生灾害后，各级人民政府应当组织有关部门和单位，
首项明确行为的履行义务
-/
def check_9a1738c56eb8_34 : Rule :=
  ⟨"发生灾害后", "各级人民政府", "", "组织有关部门和单位", .duty⟩
theorem rule_9a1738c56eb8_34 (e : Evidence) :
    review check_9a1738c56eb8_34 e = outcome check_9a1738c56eb8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a1738c56eb8_34.context = .yes ∧ e.party check_9a1738c56eb8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a1738c56eb8_34.action = .yes ∧ qualification check_9a1738c56eb8_34 e = .yes :=
  review_iff check_9a1738c56eb8_34 e
example : tests check_9a1738c56eb8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十一条（节选）　政策区内原有的企业可以向园区管委会提出申请，
首项明确行为的选择办理
-/
def check_680d457bf860_21 : Rule :=
  ⟨"本条适用范围与共同条件", "政策区内原有的企业", "", "向园区管委会提出申请", .choice⟩
theorem rule_680d457bf860_21 (e : Evidence) :
    review check_680d457bf860_21 e = outcome check_680d457bf860_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_680d457bf860_21.context = .yes ∧ e.party check_680d457bf860_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_680d457bf860_21.action = .yes ∧ qualification check_680d457bf860_21 e = .yes :=
  review_iff check_680d457bf860_21 e
example : tests check_680d457bf860_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
