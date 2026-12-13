import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
原文节选
第十一条（节选）　在风景区内经批准的建设项目，其绿化、环保、消防、防洪、安全、供电、供排水、环境卫生、水土保持等设施，应当与主体工程同时设计、同时施工、同时投入使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cd05361d3a9_11 : Rule :=
  ⟨"在风景区内经批准的建设项目，其绿化、环保、消防、防洪、安全、供电、供排水、环境卫生、水土保持等设施，", "本分句依上下文确定的适用主体", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_1cd05361d3a9_11 (e : Evidence) :
    review check_1cd05361d3a9_11 e = outcome check_1cd05361d3a9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd05361d3a9_11.context = .yes ∧ e.party check_1cd05361d3a9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd05361d3a9_11.action = .yes ∧ qualification check_1cd05361d3a9_11 e = .yes :=
  review_iff check_1cd05361d3a9_11 e
example : tests check_1cd05361d3a9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第五十九条（节选）　物业服务企业应当登记进出住宅物业管理区域的外来人员和车辆，履行车辆停放管理义务，并定时对住宅物业管理区域进行巡查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80715d826da0_59 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "登记进出住宅物业管理区域的外来人员和车辆，履行车辆停放管理义务，并定时对住宅物业管理区域进行巡查", .duty⟩
theorem rule_80715d826da0_59 (e : Evidence) :
    review check_80715d826da0_59 e = outcome check_80715d826da0_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_80715d826da0_59.context = .yes ∧ e.party check_80715d826da0_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80715d826da0_59.action = .yes ∧ qualification check_80715d826da0_59 e = .yes :=
  review_iff check_80715d826da0_59 e
example : tests check_80715d826da0_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第五条（节选）　相关部门应当及时将有关养犬管理信息以及查处违法养犬的情况通报公安部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eec5fca10179_5 : Rule :=
  ⟨"相关部门", "相关部门", "及时", "将有关养犬管理信息以及查处违法养犬的情况通报公安部门", .duty⟩
theorem rule_eec5fca10179_5 (e : Evidence) :
    review check_eec5fca10179_5 e = outcome check_eec5fca10179_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec5fca10179_5.context = .yes ∧ e.party check_eec5fca10179_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec5fca10179_5.action = .yes ∧ qualification check_eec5fca10179_5 e = .yes :=
  review_iff check_eec5fca10179_5 e
example : tests check_eec5fca10179_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第六条（节选）　镇人民政府（街道办事处）应当将养犬管理工作纳入城乡网格化服务管理，组织协调居（村）民委员会做好本辖区内流浪犬只的控制和处置工作，协助有关部门做好养犬登记事项社区公示等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eec5fca10179_6 : Rule :=
  ⟨"镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "将养犬管理工作纳入城乡网格化服务管理，组织协调居（村）民委员会做好本辖区内流浪犬只的控制和处置工作，协助有关部门做好养犬登记事项社区公示等工作", .duty⟩
theorem rule_eec5fca10179_6 (e : Evidence) :
    review check_eec5fca10179_6 e = outcome check_eec5fca10179_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_eec5fca10179_6.context = .yes ∧ e.party check_eec5fca10179_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eec5fca10179_6.action = .yes ∧ qualification check_eec5fca10179_6 e = .yes :=
  review_iff check_eec5fca10179_6 e
example : tests check_eec5fca10179_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
原文节选
第十三条（节选）　夜间作业照明设备应当齐全有效。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98023ace6ed6_13 : Rule :=
  ⟨"夜间作业照明设备", "本分句依上下文确定的适用主体", "", "齐全有效", .duty⟩
theorem rule_98023ace6ed6_13 (e : Evidence) :
    review check_98023ace6ed6_13 e = outcome check_98023ace6ed6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_98023ace6ed6_13.context = .yes ∧ e.party check_98023ace6ed6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98023ace6ed6_13.action = .yes ∧ qualification check_98023ace6ed6_13 e = .yes :=
  review_iff check_98023ace6ed6_13 e
example : tests check_98023ace6ed6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第二十一条（节选）　公安机关交通管理部门发现农村公路存在安全隐患，危及交通安全的，应当及时采取措施，疏导交通，并通知交通运输主管部门或者镇人民政府。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80198ae73d36_21 : Rule :=
  ⟨"公安机关交通管理部门发现农村公路存在安全隐患，危及交通安全的，", "本分句依上下文确定的适用主体", "及时", "采取措施，疏导交通，并通知交通运输主管部门或者镇人民政府", .duty⟩
theorem rule_80198ae73d36_21 (e : Evidence) :
    review check_80198ae73d36_21 e = outcome check_80198ae73d36_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_80198ae73d36_21.context = .yes ∧ e.party check_80198ae73d36_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80198ae73d36_21.action = .yes ∧ qualification check_80198ae73d36_21 e = .yes :=
  review_iff check_80198ae73d36_21 e
example : tests check_80198ae73d36_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第二十二条（节选）　交通运输主管部门、相关产权单位、镇人民政府应当按照各自职责加强农村公路桥涵的养护，建立健全桥涵的技术档案，委托具有相应资质条件的机构定期进行检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80198ae73d36_22 : Rule :=
  ⟨"交通运输主管部门、相关产权单位、镇人民政府", "交通运输主管部门、相关产权单位、镇人民政府", "", "按照各自职责加强农村公路桥涵的养护，建立健全桥涵的技术档案，委托具有相应资质条件的机构定期进行检测", .duty⟩
theorem rule_80198ae73d36_22 (e : Evidence) :
    review check_80198ae73d36_22 e = outcome check_80198ae73d36_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_80198ae73d36_22.context = .yes ∧ e.party check_80198ae73d36_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80198ae73d36_22.action = .yes ∧ qualification check_80198ae73d36_22 e = .yes :=
  review_iff check_80198ae73d36_22 e
example : tests check_80198ae73d36_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第十条（节选）　兼职网格员协助网格长、专职网格员开展工作，可以由国家工作人员、人大代表、政协委员、人民调解员、村（居）民代表以及志愿者等担任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_82a0736ffbda_10 : Rule :=
  ⟨"兼职网格员协助网格长、专职网格员开展工作，", "本分句依上下文确定的适用主体", "", "由国家工作人员、人大代表、政协委员、人民调解员、村（居）民代表以及志愿者等担任", .choice⟩
theorem rule_82a0736ffbda_10 (e : Evidence) :
    review check_82a0736ffbda_10 e = outcome check_82a0736ffbda_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_82a0736ffbda_10.context = .yes ∧ e.party check_82a0736ffbda_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82a0736ffbda_10.action = .yes ∧ qualification check_82a0736ffbda_10 e = .yes :=
  review_iff check_82a0736ffbda_10 e
example : tests check_82a0736ffbda_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第五十六条（节选）　市、县（市）人民政府根据需要，可以根据本条例制定本行政区域的城乡规划管理规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_759c76a728db_56 : Rule :=
  ⟨"市、县（市）人民政府根据需要，", "本分句依上下文确定的适用主体", "", "根据本条例制定本行政区域的城乡规划管理规定", .choice⟩
theorem rule_759c76a728db_56 (e : Evidence) :
    review check_759c76a728db_56 e = outcome check_759c76a728db_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_759c76a728db_56.context = .yes ∧ e.party check_759c76a728db_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_759c76a728db_56.action = .yes ∧ qualification check_759c76a728db_56 e = .yes :=
  review_iff check_759c76a728db_56 e
example : tests check_759c76a728db_56 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第二十二条（节选）　生活、生产、经营、施工中产生的垃圾和其他废弃物，应当按照规定的时间、地点和方式，收集、运输和处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17f102269b67_22 : Rule :=
  ⟨"生活、生产、经营、施工中产生的垃圾和其他废弃物，", "本分句依上下文确定的适用主体", "", "按照规定的时间、地点和方式，收集、运输和处理", .duty⟩
theorem rule_17f102269b67_22 (e : Evidence) :
    review check_17f102269b67_22 e = outcome check_17f102269b67_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_17f102269b67_22.context = .yes ∧ e.party check_17f102269b67_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17f102269b67_22.action = .yes ∧ qualification check_17f102269b67_22 e = .yes :=
  review_iff check_17f102269b67_22 e
example : tests check_17f102269b67_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十六条（节选）　城市绿地保护管理责任人应当按照国家、省、市绿化保护管理技术规范和标准进行保护管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d4a2f4ec2d1_16 : Rule :=
  ⟨"城市绿地保护管理责任人", "城市绿地保护管理责任人", "", "按照国家、省、市绿化保护管理技术规范和标准进行保护管理", .duty⟩
theorem rule_8d4a2f4ec2d1_16 (e : Evidence) :
    review check_8d4a2f4ec2d1_16 e = outcome check_8d4a2f4ec2d1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d4a2f4ec2d1_16.context = .yes ∧ e.party check_8d4a2f4ec2d1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d4a2f4ec2d1_16.action = .yes ∧ qualification check_8d4a2f4ec2d1_16 e = .yes :=
  review_iff check_8d4a2f4ec2d1_16 e
example : tests check_8d4a2f4ec2d1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
原文节选
第四条（节选）　山林培育、保护、管理和利用，应当有利于突出山城一体的城市风貌；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c4888a1fbf9_4 : Rule :=
  ⟨"山林培育、保护、管理和利用，", "本分句依上下文确定的适用主体", "", "有利于突出山城一体的城市风貌", .duty⟩
theorem rule_3c4888a1fbf9_4 (e : Evidence) :
    review check_3c4888a1fbf9_4 e = outcome check_3c4888a1fbf9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c4888a1fbf9_4.context = .yes ∧ e.party check_3c4888a1fbf9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c4888a1fbf9_4.action = .yes ∧ qualification check_3c4888a1fbf9_4 e = .yes :=
  review_iff check_3c4888a1fbf9_4 e
example : tests check_3c4888a1fbf9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第五条（节选）　人力资源和社会保障、应急管理、市场监督管理、生态环境、卫生健康、医疗保障、公安、司法、国资、商务等有关行政部门，应当在各自的职责范围内支持工会开展劳动法律监督工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48f8df0f15a1_5 : Rule :=
  ⟨"人力资源和社会保障、应急管理、市场监督管理、生态环境、卫生健康、医疗保障、公安、司法、国资、商务等有关行政部门，", "本分句依上下文确定的适用主体", "", "在各自的职责范围内支持工会开展劳动法律监督工作", .duty⟩
theorem rule_48f8df0f15a1_5 (e : Evidence) :
    review check_48f8df0f15a1_5 e = outcome check_48f8df0f15a1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_48f8df0f15a1_5.context = .yes ∧ e.party check_48f8df0f15a1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48f8df0f15a1_5.action = .yes ∧ qualification check_48f8df0f15a1_5 e = .yes :=
  review_iff check_48f8df0f15a1_5 e
example : tests check_48f8df0f15a1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第二条（节选）　本市行政区域内从事建（构）筑物的装饰装修活动，实施对装饰装修活动的监督管理，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b363c780c26b_2 : Rule :=
  ⟨"本市行政区域内从事建（构）筑物的装饰装修活动，实施对装饰装修活动的监督管理，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_b363c780c26b_2 (e : Evidence) :
    review check_b363c780c26b_2 e = outcome check_b363c780c26b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b363c780c26b_2.context = .yes ∧ e.party check_b363c780c26b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b363c780c26b_2.action = .yes ∧ qualification check_b363c780c26b_2 e = .yes :=
  review_iff check_b363c780c26b_2 e
example : tests check_b363c780c26b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十六条（节选）　装修人不得要求施工方违反国家法律、法规和技术规范进行施工。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b363c780c26b_16 : Rule :=
  ⟨"装修人", "本分句依上下文确定的适用主体", "", "要求施工方违反国家法律、法规和技术规范进行施工", .ban⟩
theorem rule_b363c780c26b_16 (e : Evidence) :
    review check_b363c780c26b_16 e = outcome check_b363c780c26b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b363c780c26b_16.context = .yes ∧ e.party check_b363c780c26b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b363c780c26b_16.action = .yes ∧ qualification check_b363c780c26b_16 e = .yes :=
  review_iff check_b363c780c26b_16 e
example : tests check_b363c780c26b_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第二十八条（节选）　发生危及房屋安全情形的，建设单位应当向房屋所在地的县（市）、区房屋安全行政主管部门报告，并及时排险、修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_63d14417e4a3_28 : Rule :=
  ⟨"发生危及房屋安全情形的", "建设单位", "", "向房屋所在地的县（市）、区房屋安全行政主管部门报告，并及时排险、修复", .duty⟩
theorem rule_63d14417e4a3_28 (e : Evidence) :
    review check_63d14417e4a3_28 e = outcome check_63d14417e4a3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_63d14417e4a3_28.context = .yes ∧ e.party check_63d14417e4a3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63d14417e4a3_28.action = .yes ∧ qualification check_63d14417e4a3_28 e = .yes :=
  review_iff check_63d14417e4a3_28 e
example : tests check_63d14417e4a3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第二十五条（节选）　本市建成区内的裸露地面，应当进行绿化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_daf7360b461e_25 : Rule :=
  ⟨"本市建成区内的裸露地面，", "本分句依上下文确定的适用主体", "", "进行绿化", .duty⟩
theorem rule_daf7360b461e_25 (e : Evidence) :
    review check_daf7360b461e_25 e = outcome check_daf7360b461e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_daf7360b461e_25.context = .yes ∧ e.party check_daf7360b461e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daf7360b461e_25.action = .yes ∧ qualification check_daf7360b461e_25 e = .yes :=
  review_iff check_daf7360b461e_25 e
example : tests check_daf7360b461e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第十条（节选）　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff3fe3fcde9a_10 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_ff3fe3fcde9a_10 (e : Evidence) :
    review check_ff3fe3fcde9a_10 e = outcome check_ff3fe3fcde9a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff3fe3fcde9a_10.context = .yes ∧ e.party check_ff3fe3fcde9a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff3fe3fcde9a_10.action = .yes ∧ qualification check_ff3fe3fcde9a_10 e = .yes :=
  review_iff check_ff3fe3fcde9a_10 e
example : tests check_ff3fe3fcde9a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文节选
第九条（节选）　市、县（市）、区人民政府应当把旅游业发展纳入国民经济和社会发展总体规划，加大对旅游业的支持力度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fd78f67ece92_9 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "把旅游业发展纳入国民经济和社会发展总体规划，加大对旅游业的支持力度", .duty⟩
theorem rule_fd78f67ece92_9 (e : Evidence) :
    review check_fd78f67ece92_9 e = outcome check_fd78f67ece92_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd78f67ece92_9.context = .yes ∧ e.party check_fd78f67ece92_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd78f67ece92_9.action = .yes ∧ qualification check_fd78f67ece92_9 e = .yes :=
  review_iff check_fd78f67ece92_9 e
example : tests check_fd78f67ece92_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第七条（节选）　市、县（市）、铜山区、贾汪区卫生健康行政部门应当会同自然资源和规划、城市管理、交通运输、公安等部门，按照方便献血的原则，合理布局、确定献血站（点），并将其纳入医疗卫生机构布局专项规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5990905d99be_7 : Rule :=
  ⟨"市、县（市）、铜山区、贾汪区卫生健康行政部门", "市、县（市）、铜山区、贾汪区卫生健康行政部门", "", "会同自然资源和规划、城市管理、交通运输、公安等部门，按照方便献血的原则，合理布局、确定献血站（点），并将其纳入医疗卫生机构布局专项规划", .duty⟩
theorem rule_5990905d99be_7 (e : Evidence) :
    review check_5990905d99be_7 e = outcome check_5990905d99be_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5990905d99be_7.context = .yes ∧ e.party check_5990905d99be_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5990905d99be_7.action = .yes ∧ qualification check_5990905d99be_7 e = .yes :=
  review_iff check_5990905d99be_7 e
example : tests check_5990905d99be_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第六条（节选）　市、县（市）、区人民政府应当组织有关部门，制定并实施残疾预防行动计划，建立协调联动的残疾防控工作体系，完善残疾预防、监测和控制网络，对致残风险较高的人群、行业、单位实施优先干预政策和残疾预防项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77dfcd2e29d2_6 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "组织有关部门，制定并实施残疾预防行动计划，建立协调联动的残疾防控工作体系，完善残疾预防、监测和控制网络，对致残风险较高的人群、行业、单位实施优先干预政策和残疾预防项目", .duty⟩
theorem rule_77dfcd2e29d2_6 (e : Evidence) :
    review check_77dfcd2e29d2_6 e = outcome check_77dfcd2e29d2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_77dfcd2e29d2_6.context = .yes ∧ e.party check_77dfcd2e29d2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77dfcd2e29d2_6.action = .yes ∧ qualification check_77dfcd2e29d2_6 e = .yes :=
  review_iff check_77dfcd2e29d2_6 e
example : tests check_77dfcd2e29d2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第十八条（节选）　市、县（市）、区人民政府应当为残疾人购买意外伤害保险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77dfcd2e29d2_18 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "为残疾人购买意外伤害保险", .duty⟩
theorem rule_77dfcd2e29d2_18 (e : Evidence) :
    review check_77dfcd2e29d2_18 e = outcome check_77dfcd2e29d2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_77dfcd2e29d2_18.context = .yes ∧ e.party check_77dfcd2e29d2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77dfcd2e29d2_18.action = .yes ∧ qualification check_77dfcd2e29d2_18 e = .yes :=
  review_iff check_77dfcd2e29d2_18 e
example : tests check_77dfcd2e29d2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第六条（节选）　应急管理、公安、住房和城乡建设、城市管理、市场监督管理、交通运输、卫生健康、生态环境、自然资源和规划、发展改革、财政、商务、文化广电和旅游、民政、数据、通信管理、气象，供水、供电、供气等部门和单位应当按照各自职责，做好消防救援相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_352ab8a51149_6 : Rule :=
  ⟨"应急管理、公安、住房和城乡建设、城市管理、市场监督管理、交通运输、卫生健康、生态环境、自然资源和规划、发展改革、财政、商务、文化广电和旅游、民政、数据、通信管理、气象", "供水、供电、供气等部门和单位", "", "按照各自职责，做好消防救援相关工作", .duty⟩
theorem rule_352ab8a51149_6 (e : Evidence) :
    review check_352ab8a51149_6 e = outcome check_352ab8a51149_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_352ab8a51149_6.context = .yes ∧ e.party check_352ab8a51149_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_352ab8a51149_6.action = .yes ∧ qualification check_352ab8a51149_6 e = .yes :=
  review_iff check_352ab8a51149_6 e
example : tests check_352ab8a51149_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第八条（节选）　其他消防安全重点单位和城乡居民社区应当按照规定建立微型消防站。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_352ab8a51149_8 : Rule :=
  ⟨"其他消防安全重点单位和城乡居民社区", "本分句依上下文确定的适用主体", "", "按照规定建立微型消防站", .duty⟩
theorem rule_352ab8a51149_8 (e : Evidence) :
    review check_352ab8a51149_8 e = outcome check_352ab8a51149_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_352ab8a51149_8.context = .yes ∧ e.party check_352ab8a51149_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_352ab8a51149_8.action = .yes ∧ qualification check_352ab8a51149_8 e = .yes :=
  review_iff check_352ab8a51149_8 e
example : tests check_352ab8a51149_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照消防专项规划，在城市建成区内利用河流、湖泊等天然水源建设消防取水平台（码头），配备防护设施，并设置安全标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_352ab8a51149_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "按照消防专项规划，在城市建成区内利用河流、湖泊等天然水源建设消防取水平台（码头），配备防护设施，并设置安全标识", .duty⟩
theorem rule_352ab8a51149_10 (e : Evidence) :
    review check_352ab8a51149_10 e = outcome check_352ab8a51149_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_352ab8a51149_10.context = .yes ∧ e.party check_352ab8a51149_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_352ab8a51149_10.action = .yes ∧ qualification check_352ab8a51149_10 e = .yes :=
  review_iff check_352ab8a51149_10 e
example : tests check_352ab8a51149_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十二条（节选）　任何单位发生火灾，应当立即启动灭火和应急疏散预案，组织力量扑救，并及时报警。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_352ab8a51149_22 : Rule :=
  ⟨"任何单位发生火灾，", "本分句依上下文确定的适用主体", "立即", "启动灭火和应急疏散预案，组织力量扑救，并及时报警", .duty⟩
theorem rule_352ab8a51149_22 (e : Evidence) :
    review check_352ab8a51149_22 e = outcome check_352ab8a51149_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_352ab8a51149_22.context = .yes ∧ e.party check_352ab8a51149_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_352ab8a51149_22.action = .yes ∧ qualification check_352ab8a51149_22 e = .yes :=
  review_iff check_352ab8a51149_22 e
example : tests check_352ab8a51149_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十六条（节选）　对占用、堵塞、封闭安全出口、疏散通道和消防车通道或者影响消防车登高作业的行为，应当予以劝阻、制止；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87418de26d2b_26 : Rule :=
  ⟨"对占用、堵塞、封闭安全出口、疏散通道和消防车通道或者影响消防车登高作业的行为，", "本分句依上下文确定的适用主体", "", "予以劝阻、制止", .duty⟩
theorem rule_87418de26d2b_26 (e : Evidence) :
    review check_87418de26d2b_26 e = outcome check_87418de26d2b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_87418de26d2b_26.context = .yes ∧ e.party check_87418de26d2b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87418de26d2b_26.action = .yes ∧ qualification check_87418de26d2b_26 e = .yes :=
  review_iff check_87418de26d2b_26 e
example : tests check_87418de26d2b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第二十九条（节选）　公安、教育、住房和城乡建设、应急管理、文化广电和旅游、人力资源和社会保障等部门管理的培训机构，应当根据教育培训对象特点和实际需要进行消防安全教育培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87418de26d2b_29 : Rule :=
  ⟨"公安、教育、住房和城乡建设、应急管理、文化广电和旅游、人力资源和社会保障等部门管理的培训机构，", "本分句依上下文确定的适用主体", "", "根据教育培训对象特点和实际需要进行消防安全教育培训", .duty⟩
theorem rule_87418de26d2b_29 (e : Evidence) :
    review check_87418de26d2b_29 e = outcome check_87418de26d2b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_87418de26d2b_29.context = .yes ∧ e.party check_87418de26d2b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87418de26d2b_29.action = .yes ∧ qualification check_87418de26d2b_29 e = .yes :=
  review_iff check_87418de26d2b_29 e
example : tests check_87418de26d2b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第三十二条（节选）　合用消防控制室的消防安全重点单位，可以联合建立微型消防站。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87418de26d2b_32 : Rule :=
  ⟨"合用消防控制室的消防安全重点单位，", "本分句依上下文确定的适用主体", "", "联合建立微型消防站", .choice⟩
theorem rule_87418de26d2b_32 (e : Evidence) :
    review check_87418de26d2b_32 e = outcome check_87418de26d2b_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_87418de26d2b_32.context = .yes ∧ e.party check_87418de26d2b_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87418de26d2b_32.action = .yes ∧ qualification check_87418de26d2b_32 e = .yes :=
  review_iff check_87418de26d2b_32 e
example : tests check_87418de26d2b_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第十六条（节选）　退役军人事务部门和淮海战役烈士纪念塔管理机构应当按照规定做好淮海战役烈士信息查询和增补工作，对依法增补的淮海战役烈士英名，在清明节或者烈士纪念日前补刻至淮海战役烈士英名墙。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_735915ceab09_16 : Rule :=
  ⟨"退役军人事务部门和淮海战役烈士纪念塔管理机构", "退役军人事务部门和淮海战役烈士纪念塔管理机构", "", "按照规定做好淮海战役烈士信息查询和增补工作，对依法增补的淮海战役烈士英名，在清明节或者烈士纪念日前补刻至淮海战役烈士英名墙", .duty⟩
theorem rule_735915ceab09_16 (e : Evidence) :
    review check_735915ceab09_16 e = outcome check_735915ceab09_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_735915ceab09_16.context = .yes ∧ e.party check_735915ceab09_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_735915ceab09_16.action = .yes ∧ qualification check_735915ceab09_16 e = .yes :=
  review_iff check_735915ceab09_16 e
example : tests check_735915ceab09_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第二十条（节选）　食品生产、饮食、水产、废品、粮食、畜牧、环卫、建管、市政、房管、园林等行业主管部门应当对其所属单位消杀病媒生物工作定期检查、督促。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e049e6c4dd10_20 : Rule :=
  ⟨"食品生产、饮食、水产、废品、粮食、畜牧、环卫、建管、市政、房管、园林等行业主管部门", "食品生产、饮食、水产、废品、粮食、畜牧、环卫、建管、市政、房管、园林等行业主管部门", "", "对其所属单位消杀病媒生物工作定期检查、督促", .duty⟩
theorem rule_e049e6c4dd10_20 (e : Evidence) :
    review check_e049e6c4dd10_20 e = outcome check_e049e6c4dd10_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e049e6c4dd10_20.context = .yes ∧ e.party check_e049e6c4dd10_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e049e6c4dd10_20.action = .yes ∧ qualification check_e049e6c4dd10_20 e = .yes :=
  review_iff check_e049e6c4dd10_20 e
example : tests check_e049e6c4dd10_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第二十一条（节选）　爱卫会应当组织专业除害机构做好公共无主地区的消杀病媒生物工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e049e6c4dd10_21 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "组织专业除害机构做好公共无主地区的消杀病媒生物工作", .duty⟩
theorem rule_e049e6c4dd10_21 (e : Evidence) :
    review check_e049e6c4dd10_21 e = outcome check_e049e6c4dd10_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e049e6c4dd10_21.context = .yes ∧ e.party check_e049e6c4dd10_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e049e6c4dd10_21.action = .yes ∧ qualification check_e049e6c4dd10_21 e = .yes :=
  review_iff check_e049e6c4dd10_21 e
example : tests check_e049e6c4dd10_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第三十一条（节选）　生活垃圾经过处理产生的生物废渣、炉渣、飞灰等，应当按照有关规定处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ccf36245318f_31 : Rule :=
  ⟨"生活垃圾经过处理产生的生物废渣、炉渣、飞灰等，", "本分句依上下文确定的适用主体", "", "按照有关规定处理", .duty⟩
theorem rule_ccf36245318f_31 (e : Evidence) :
    review check_ccf36245318f_31 e = outcome check_ccf36245318f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccf36245318f_31.context = .yes ∧ e.party check_ccf36245318f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccf36245318f_31.action = .yes ∧ qualification check_ccf36245318f_31 e = .yes :=
  review_iff check_ccf36245318f_31 e
example : tests check_ccf36245318f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十六条（节选）　市、县（市）、区人民政府及其部门应当开展矛盾纠纷隐患的常态化排查、重点排查和风险评估、跟踪管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a94ebaa7eec6_16 : Rule :=
  ⟨"市、县（市）、区人民政府及其部门", "市、县（市）、区人民政府及其部门", "", "开展矛盾纠纷隐患的常态化排查、重点排查和风险评估、跟踪管理工作", .duty⟩
theorem rule_a94ebaa7eec6_16 (e : Evidence) :
    review check_a94ebaa7eec6_16 e = outcome check_a94ebaa7eec6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a94ebaa7eec6_16.context = .yes ∧ e.party check_a94ebaa7eec6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a94ebaa7eec6_16.action = .yes ∧ qualification check_a94ebaa7eec6_16 e = .yes :=
  review_iff check_a94ebaa7eec6_16 e
example : tests check_a94ebaa7eec6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第三十八条（节选）　市、县（市）、区、镇（街道）应当建立“一站式”矛盾纠纷预防化解实体平台，结合实际整合资源，对接承担矛盾纠纷预防化解职能的相关单位或者组织，接收处理当事人现场申请以及有关信息平台交办的矛盾纠纷预防化解事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a94ebaa7eec6_38 : Rule :=
  ⟨"市、县（市）、区、镇（街道）", "本分句依上下文确定的适用主体", "", "建立“一站式”矛盾纠纷预防化解实体平台，结合实际整合资源，对接承担矛盾纠纷预防化解职能的相关单位或者组织，接收处理当事人现场申请以及有关信息平台交办的矛盾纠纷预防化解事项", .duty⟩
theorem rule_a94ebaa7eec6_38 (e : Evidence) :
    review check_a94ebaa7eec6_38 e = outcome check_a94ebaa7eec6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a94ebaa7eec6_38.context = .yes ∧ e.party check_a94ebaa7eec6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a94ebaa7eec6_38.action = .yes ∧ qualification check_a94ebaa7eec6_38 e = .yes :=
  review_iff check_a94ebaa7eec6_38 e
example : tests check_a94ebaa7eec6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第五十条（节选）　人民法院、人民检察院、公安和司法行政部门等应当加强防范和惩处虚假调解、虚假公证、虚假仲裁、虚假诉讼等行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a94ebaa7eec6_50 : Rule :=
  ⟨"人民法院、人民检察院、公安和司法行政部门等", "本分句依上下文确定的适用主体", "", "加强防范和惩处虚假调解、虚假公证、虚假仲裁、虚假诉讼等行为", .duty⟩
theorem rule_a94ebaa7eec6_50 (e : Evidence) :
    review check_a94ebaa7eec6_50 e = outcome check_a94ebaa7eec6_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_a94ebaa7eec6_50.context = .yes ∧ e.party check_a94ebaa7eec6_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a94ebaa7eec6_50.action = .yes ∧ qualification check_a94ebaa7eec6_50 e = .yes :=
  review_iff check_a94ebaa7eec6_50 e
example : tests check_a94ebaa7eec6_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第十三条（节选）　市、县（市）、区人民政府应当建立科技投入和扶持创新机制，鼓励企事业单位加大研发投入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa4c9ac8c224_13 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "建立科技投入和扶持创新机制，鼓励企事业单位加大研发投入", .duty⟩
theorem rule_aa4c9ac8c224_13 (e : Evidence) :
    review check_aa4c9ac8c224_13 e = outcome check_aa4c9ac8c224_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa4c9ac8c224_13.context = .yes ∧ e.party check_aa4c9ac8c224_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa4c9ac8c224_13.action = .yes ∧ qualification check_aa4c9ac8c224_13 e = .yes :=
  review_iff check_aa4c9ac8c224_13 e
example : tests check_aa4c9ac8c224_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第二十一条（节选）　轨道交通经营单位发现建设（作业）活动可能危及轨道交通安全的，应当立即要求施工单位或者个人停止施工；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9394495c249c_21 : Rule :=
  ⟨"轨道交通经营单位发现建设（作业）活动可能危及轨道交通安全的，", "本分句依上下文确定的适用主体", "立即", "要求施工单位或者个人停止施工", .duty⟩
theorem rule_9394495c249c_21 (e : Evidence) :
    review check_9394495c249c_21 e = outcome check_9394495c249c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9394495c249c_21.context = .yes ∧ e.party check_9394495c249c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9394495c249c_21.action = .yes ∧ qualification check_9394495c249c_21 e = .yes :=
  review_iff check_9394495c249c_21 e
example : tests check_9394495c249c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第三十六条（节选）　轨道交通因故障、事故等突发事件原因未完成运输服务的，乘客可以在七日内办理全额退票。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9394495c249c_36 : Rule :=
  ⟨"轨道交通因故障、事故等突发事件原因未完成运输服务的，乘客", "本分句依上下文确定的适用主体", "", "在七日内办理全额退票", .choice⟩
theorem rule_9394495c249c_36 (e : Evidence) :
    review check_9394495c249c_36 e = outcome check_9394495c249c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9394495c249c_36.context = .yes ∧ e.party check_9394495c249c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9394495c249c_36.action = .yes ∧ qualification check_9394495c249c_36 e = .yes :=
  review_iff check_9394495c249c_36 e
example : tests check_9394495c249c_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十四条（节选）　科技部门应当持续优化青年科技人才培育服务，通过资金扶持、项目资助、资源对接等方式，支持青年开展技术研发和创新活动，推动科技创新成果转移转化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2dc5c7b23265_24 : Rule :=
  ⟨"科技部门", "科技部门", "", "持续优化青年科技人才培育服务，通过资金扶持、项目资助、资源对接等方式，支持青年开展技术研发和创新活动，推动科技创新成果转移转化", .duty⟩
theorem rule_2dc5c7b23265_24 (e : Evidence) :
    review check_2dc5c7b23265_24 e = outcome check_2dc5c7b23265_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2dc5c7b23265_24.context = .yes ∧ e.party check_2dc5c7b23265_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2dc5c7b23265_24.action = .yes ∧ qualification check_2dc5c7b23265_24 e = .yes :=
  review_iff check_2dc5c7b23265_24 e
example : tests check_2dc5c7b23265_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第十条（节选）　对可能影响飞行安全的高大建筑物、设施，其所有者或者管理人应当按照国家有关规定设置航空障碍灯和障碍物标志，并使其保持正常状态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d45c635e10f_10 : Rule :=
  ⟨"对可能影响飞行安全的高大建筑物、设施", "其所有者或者管理人", "", "按照国家有关规定设置航空障碍灯和障碍物标志，并使其保持正常状态", .duty⟩
theorem rule_7d45c635e10f_10 (e : Evidence) :
    review check_7d45c635e10f_10 e = outcome check_7d45c635e10f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d45c635e10f_10.context = .yes ∧ e.party check_7d45c635e10f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d45c635e10f_10.action = .yes ∧ qualification check_7d45c635e10f_10 e = .yes :=
  review_iff check_7d45c635e10f_10 e
example : tests check_7d45c635e10f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
