import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十条（节选）　年度立法计划通过后，应当送省人民代表大会常务委员会法制工作机构。
阶段义务
-/
def check_36c6976a8d08_20 : Clause := .duty "年度立法计划通过后" "" "送省人民代表大会常务委员会法制工作机构"
theorem rule_36c6976a8d08_20 (f : Key → Fact) :
    evaluate check_36c6976a8d08_20 f = .opposed ↔ Opposed check_36c6976a8d08_20 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十三条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_36c6976a8d08_53 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_36c6976a8d08_53 (f : Key → Fact) :
    evaluate check_36c6976a8d08_53 f = .opposed ↔ Opposed check_36c6976a8d08_53 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十条（节选）　地方性法规实施满一年后，主要负责组织实施的单位应当向常务委员会报告实施情况。
阶段义务
-/
def check_36c6976a8d08_80 : Clause := .duty "地方性法规实施满一年后" "主要负责组织实施的单位" "向常务委员会报告实施情况"
theorem rule_36c6976a8d08_80 (f : Key → Fact) :
    evaluate check_36c6976a8d08_80 f = .opposed ↔ Opposed check_36c6976a8d08_80 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四十条（节选）　财政经济委员会进行初步审查时，应当邀请市人民代表大会代表参加。
阶段义务
-/
def check_212099df0f53_40 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请市人民代表大会代表参加"
theorem rule_212099df0f53_40 (f : Key → Fact) :
    evaluate check_212099df0f53_40 f = .opposed ↔ Opposed check_212099df0f53_40 f :=
  opposed_iff _ _
example : probes check_212099df0f53_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四十八条（节选）　大会全体会议选举时，应当设有秘密写票处。
阶段义务
-/
def check_212099df0f53_48 : Clause := .duty "大会全体会议选举时" "" "设有秘密写票处"
theorem rule_212099df0f53_48 (f : Key → Fact) :
    evaluate check_212099df0f53_48 f = .opposed ↔ Opposed check_212099df0f53_48 f :=
  opposed_iff _ _
example : probes check_212099df0f53_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十七条（节选）　公积金管委会在依照国家有关规定拟订住房公积金的缴存比例、确定住房公积金的贷款额度和期限等重大事项前，应当采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见。
阶段义务
-/
def check_13fe8609b061_17 : Clause := .duty "公积金管委会在依照国家有关规定拟订住房公积金的缴存比例、确定住房公积金的贷款额度和期限等重大事项前" "" "采取座谈会、听证会等形式或者通过媒体广泛听取单位和职工的意见"
theorem rule_13fe8609b061_17 (f : Key → Fact) :
    evaluate check_13fe8609b061_17 f = .opposed ↔ Opposed check_13fe8609b061_17 f :=
  opposed_iff _ _
example : probes check_13fe8609b061_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十条（节选）　新建、改建、扩建建设项目对供水水压要求超过国家规定的公共供水水压标准时，应当建设二次供水工程。
阶段义务
-/
def check_eebe28fada6e_10 : Clause := .duty "新建、改建、扩建建设项目对供水水压要求超过国家规定的公共供水水压标准时" "" "建设二次供水工程"
theorem rule_eebe28fada6e_10 (f : Key → Fact) :
    evaluate check_eebe28fada6e_10 f = .opposed ↔ Opposed check_eebe28fada6e_10 f :=
  opposed_iff _ _
example : probes check_eebe28fada6e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十四条（节选）　涉及公共供水设施的建设工程开工前，建设或者施工单位应当向供水企业查询地下供水管网情况。
阶段义务
-/
def check_eebe28fada6e_14 : Clause := .duty "涉及公共供水设施的建设工程开工前" "建设或者施工单位" "向供水企业查询地下供水管网情况"
theorem rule_eebe28fada6e_14 (f : Key → Fact) :
    evaluate check_eebe28fada6e_14 f = .opposed ↔ Opposed check_eebe28fada6e_14 f :=
  opposed_iff _ _
example : probes check_eebe28fada6e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第八条（节选）　供热单位确定后，建设单位应当邀请供热单位参与工程的设计、施工和竣工验收等工作。
阶段义务
-/
def check_374104cb7bb5_8 : Clause := .duty "供热单位确定后" "建设单位" "邀请供热单位参与工程的设计、施工和竣工验收等工作"
theorem rule_374104cb7bb5_8 (f : Key → Fact) :
    evaluate check_374104cb7bb5_8 f = .opposed ↔ Opposed check_374104cb7bb5_8 f :=
  opposed_iff _ _
example : probes check_374104cb7bb5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第五十条（节选）　有关部门依法批准前，应当征求自然资源、文物等有关主管部门的意见。
阶段义务
-/
def check_2028b2c6187d_50 : Clause := .duty "有关部门依法批准前" "" "征求自然资源、文物等有关主管部门的意见"
theorem rule_2028b2c6187d_50 (f : Key → Fact) :
    evaluate check_2028b2c6187d_50 f = .opposed ↔ Opposed check_2028b2c6187d_50 f :=
  opposed_iff _ _
example : probes check_2028b2c6187d_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第二十七条（节选）　永久基本农田经依法划定后，任何单位和个人不得擅自占用或者改变其用途。
阶段禁止
-/
def check_a10de80f26eb_27 : Clause := .ban "永久基本农田经依法划定后" "任何单位和个人" "擅自占用或者改变其用途"
theorem rule_a10de80f26eb_27 (f : Key → Fact) :
    evaluate check_a10de80f26eb_27 f = .opposed ↔ Opposed check_a10de80f26eb_27 f :=
  opposed_iff _ _
example : probes check_a10de80f26eb_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第三十条（节选）　施工完毕后，应当及时平整现场、拆除临时设施。
阶段义务
-/
def check_9298c057eda6_30 : Clause := .duty "施工完毕后" "" "及时平整现场、拆除临时设施"
theorem rule_9298c057eda6_30 (f : Key → Fact) :
    evaluate check_9298c057eda6_30 f = .opposed ↔ Opposed check_9298c057eda6_30 f :=
  opposed_iff _ _
example : probes check_9298c057eda6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第七条（节选）　审批部门在审批控制性详细规划时，应当征求城市市政设施行政主管部门的意见。
阶段义务
-/
def check_ab2ca66d99b5_7 : Clause := .duty "审批部门在审批控制性详细规划时" "" "征求城市市政设施行政主管部门的意见"
theorem rule_ab2ca66d99b5_7 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_7 f = .opposed ↔ Opposed check_ab2ca66d99b5_7 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第十条（节选）　未经引水供水工程设施主管部门批准，任何单位和个人不得截流取水。
批准或同意等前提
-/
def check_f432d589e71f_10 : Clause := .ban "未经引水供水工程设施主管部门批准" "任何单位和个人" "截流取水"
theorem rule_f432d589e71f_10 (f : Key → Fact) :
    evaluate check_f432d589e71f_10 f = .opposed ↔ Opposed check_f432d589e71f_10 f :=
  opposed_iff _ _
example : probes check_f432d589e71f_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十二条（节选）　产业聚集区在引入企业时，应当注重引入企业的废物交换利用和能量梯级利用。
阶段义务
-/
def check_97356cbeecd9_22 : Clause := .duty "产业聚集区在引入企业时" "" "注重引入企业的废物交换利用和能量梯级利用"
theorem rule_97356cbeecd9_22 (f : Key → Fact) :
    evaluate check_97356cbeecd9_22 f = .opposed ↔ Opposed check_97356cbeecd9_22 f :=
  opposed_iff _ _
example : probes check_97356cbeecd9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十四条（节选）　固定资产投资行政主管部门在制定和实施投资计划时，应当将节能、节水、节地、节材、资源综合利用等项目列为重点投资领域。
阶段义务
-/
def check_97356cbeecd9_34 : Clause := .duty "固定资产投资行政主管部门在制定和实施投资计划时" "" "将节能、节水、节地、节材、资源综合利用等项目列为重点投资领域"
theorem rule_97356cbeecd9_34 (f : Key → Fact) :
    evaluate check_97356cbeecd9_34 f = .opposed ↔ Opposed check_97356cbeecd9_34 f :=
  opposed_iff _ _
example : probes check_97356cbeecd9_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十六条（节选）　从事有职业资格要求的志愿服务时，应当选派有职业资格证书或者执业许可证书的志愿者参加。
阶段义务
-/
def check_674908747713_26 : Clause := .duty "从事有职业资格要求的志愿服务时" "" "选派有职业资格证书或者执业许可证书的志愿者参加"
theorem rule_674908747713_26 (f : Key → Fact) :
    evaluate check_674908747713_26 f = .opposed ↔ Opposed check_674908747713_26 f :=
  opposed_iff _ _
example : probes check_674908747713_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十七条（节选）　志愿者和志愿服务组织参加突发事件志愿服务活动时，应当接受本市和当地人民政府的统一指挥、安排和管理。
阶段义务
-/
def check_674908747713_27 : Clause := .duty "志愿者和志愿服务组织参加突发事件志愿服务活动时" "" "接受本市和当地人民政府的统一指挥、安排和管理"
theorem rule_674908747713_27 (f : Key → Fact) :
    evaluate check_674908747713_27 f = .opposed ↔ Opposed check_674908747713_27 f :=
  opposed_iff _ _
example : probes check_674908747713_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第十二条（节选）　随访督导结束后，应当向教育督导机构提出督导报告。
阶段义务
-/
def check_d7e5847b1a5c_12 : Clause := .duty "随访督导结束后" "" "向教育督导机构提出督导报告"
theorem rule_d7e5847b1a5c_12 (f : Key → Fact) :
    evaluate check_d7e5847b1a5c_12 f = .opposed ↔ Opposed check_d7e5847b1a5c_12 f :=
  opposed_iff _ _
example : probes check_d7e5847b1a5c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第二十九条（节选）　乡（镇）人民政府、街道办事处以及居民委员会、村民委员会收到气象主管机构所属气象台站提供的灾害性天气警报、气象灾害预警信号后，应当利用多种有效方式及时向辖区内的公众传播。
阶段义务
-/
def check_d349e684a890_29 : Clause := .duty "乡（镇）人民政府、街道办事处以及居民委员会、村民委员会收到气象主管机构所属气象台站提供的灾害性天气警报、气象灾害预警信号后" "" "利用多种有效方式及时向辖区内的公众传播"
theorem rule_d349e684a890_29 (f : Key → Fact) :
    evaluate check_d349e684a890_29 f = .opposed ↔ Opposed check_d349e684a890_29 f :=
  opposed_iff _ _
example : probes check_d349e684a890_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第二十四条（节选）　受援人经济状况或者援助事项发生变化时，应当及时告知法律援助人员或者法律援助机构。
阶段义务
-/
def check_ba7f9f4980ba_24 : Clause := .duty "受援人经济状况或者援助事项发生变化时" "" "及时告知法律援助人员或者法律援助机构"
theorem rule_ba7f9f4980ba_24 (f : Key → Fact) :
    evaluate check_ba7f9f4980ba_24 f = .opposed ↔ Opposed check_ba7f9f4980ba_24 f :=
  opposed_iff _ _
example : probes check_ba7f9f4980ba_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第五条（节选）　海洋功能区划经省人民政府批准后，应当由市及区（市）县海洋行政主管部门向社会公告。
阶段义务
-/
def check_b0d9c219fc9c_5 : Clause := .duty "海洋功能区划经省人民政府批准后" "" "由市及区（市）县海洋行政主管部门向社会公告"
theorem rule_b0d9c219fc9c_5 (f : Key → Fact) :
    evaluate check_b0d9c219fc9c_5 f = .opposed ↔ Opposed check_b0d9c219fc9c_5 f :=
  opposed_iff _ _
example : probes check_b0d9c219fc9c_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十三条（节选）　发生灾害时，应当及时向本级人民政府和上一级自然资源主管部门报告。
阶段义务
-/
def check_5dad91f0e2d5_13 : Clause := .duty "发生灾害时" "" "及时向本级人民政府和上一级自然资源主管部门报告"
theorem rule_5dad91f0e2d5_13 (f : Key → Fact) :
    evaluate check_5dad91f0e2d5_13 f = .opposed ↔ Opposed check_5dad91f0e2d5_13 f :=
  opposed_iff _ _
example : probes check_5dad91f0e2d5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十二条（节选）　规划危险化学品聚集区及大型石油化工生产、储存、经营、运输项目时，自然资源主管部门应当征求市消防救援机构意见。
阶段义务
-/
def check_f8dcfaf8042b_12 : Clause := .duty "规划危险化学品聚集区及大型石油化工生产、储存、经营、运输项目时" "自然资源主管部门" "征求市消防救援机构意见"
theorem rule_f8dcfaf8042b_12 (f : Key → Fact) :
    evaluate check_f8dcfaf8042b_12 f = .opposed ↔ Opposed check_f8dcfaf8042b_12 f :=
  opposed_iff _ _
example : probes check_f8dcfaf8042b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十条（节选）　用火、动火作业时，应当设置专人看护并配备相应的灭火器材。
阶段义务
-/
def check_f8dcfaf8042b_20 : Clause := .duty "用火、动火作业时" "" "设置专人看护并配备相应的灭火器材"
theorem rule_f8dcfaf8042b_20 (f : Key → Fact) :
    evaluate check_f8dcfaf8042b_20 f = .opposed ↔ Opposed check_f8dcfaf8042b_20 f :=
  opposed_iff _ _
example : probes check_f8dcfaf8042b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十二条（节选）　房屋出租时，出租人应当保证出租房屋符合消防安全要求。
阶段义务
-/
def check_f8dcfaf8042b_22 : Clause := .duty "房屋出租时" "出租人" "保证出租房屋符合消防安全要求"
theorem rule_f8dcfaf8042b_22 (f : Key → Fact) :
    evaluate check_f8dcfaf8042b_22 f = .opposed ↔ Opposed check_f8dcfaf8042b_22 f :=
  opposed_iff _ _
example : probes check_f8dcfaf8042b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第三十四条（节选）　火灾事故发生后，相关单位、个人应当保护好消防救援机构根据需要封闭的火灾事故现场。
阶段义务
-/
def check_f8dcfaf8042b_34 : Clause := .duty "火灾事故发生后" "相关单位、个人" "保护好消防救援机构根据需要封闭的火灾事故现场"
theorem rule_f8dcfaf8042b_34 (f : Key → Fact) :
    evaluate check_f8dcfaf8042b_34 f = .opposed ↔ Opposed check_f8dcfaf8042b_34 f :=
  opposed_iff _ _
example : probes check_f8dcfaf8042b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第二十二条（节选）　市及区（市）县人民政府自然资源、海洋等主管部门在办理土地使用权、海域使用权等登记及相关许可事项时，应当告知有关单位或者个人湿地保护责任。
阶段义务
-/
def check_417873be954a_22 : Clause := .duty "市及区（市）县人民政府自然资源、海洋等主管部门在办理土地使用权、海域使用权等登记及相关许可事项时" "" "告知有关单位或者个人湿地保护责任"
theorem rule_417873be954a_22 (f : Key → Fact) :
    evaluate check_417873be954a_22 f = .opposed ↔ Opposed check_417873be954a_22 f :=
  opposed_iff _ _
example : probes check_417873be954a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第四十一条（节选）　业主大会成立后，应当根据业主大会的决定选择物业管理方式。
阶段义务
-/
def check_588eaf6617b7_41 : Clause := .duty "业主大会成立后" "" "根据业主大会的决定选择物业管理方式"
theorem rule_588eaf6617b7_41 (f : Key → Fact) :
    evaluate check_588eaf6617b7_41 f = .opposed ↔ Opposed check_588eaf6617b7_41 f :=
  opposed_iff _ _
example : probes check_588eaf6617b7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十三条（节选）　核发海域使用权证书、特种海产品养殖证时，应当优先安排当地的渔业生产者。
阶段义务
-/
def check_dd30426d3c99_13 : Clause := .duty "核发海域使用权证书、特种海产品养殖证时" "" "优先安排当地的渔业生产者"
theorem rule_dd30426d3c99_13 (f : Key → Fact) :
    evaluate check_dd30426d3c99_13 f = .opposed ↔ Opposed check_dd30426d3c99_13 f :=
  opposed_iff _ _
example : probes check_dd30426d3c99_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十五条（节选）　船舶在本市港口水域航行、作业、靠泊时，应当符合船舶排放相关要求。
阶段义务
-/
def check_320925f3caed_45 : Clause := .duty "船舶在本市港口水域航行、作业、靠泊时" "" "符合船舶排放相关要求"
theorem rule_320925f3caed_45 (f : Key → Fact) :
    evaluate check_320925f3caed_45 f = .opposed ↔ Opposed check_320925f3caed_45 f :=
  opposed_iff _ _
example : probes check_320925f3caed_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十八条（节选）　在处置安全生产、火灾、交通等事故或者其他突发事件时，应当采取措施并监督事故责任单位防止、减轻和消除环境污染危害。
阶段义务
-/
def check_320925f3caed_58 : Clause := .duty "在处置安全生产、火灾、交通等事故或者其他突发事件时" "" "采取措施并监督事故责任单位防止、减轻和消除环境污染危害"
theorem rule_320925f3caed_58 (f : Key → Fact) :
    evaluate check_320925f3caed_58 f = .opposed ↔ Opposed check_320925f3caed_58 f :=
  opposed_iff _ _
example : probes check_320925f3caed_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十九条（节选）　因节假日、大型群众活动等原因造成客流量增加时，轨道交通运营单位应当及时增加运力。
阶段义务
-/
def check_146540e08c10_49 : Clause := .duty "因节假日、大型群众活动等原因造成客流量增加时" "轨道交通运营单位" "及时增加运力"
theorem rule_146540e08c10_49 (f : Key → Fact) :
    evaluate check_146540e08c10_49 f = .opposed ↔ Opposed check_146540e08c10_49 f :=
  opposed_iff _ _
example : probes check_146540e08c10_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第十一条（节选）　建设工程竣工验收时，应当进行信报箱安装的专项验收。
阶段义务
-/
def check_282d85aeb833_11 : Clause := .duty "建设工程竣工验收时" "" "进行信报箱安装的专项验收"
theorem rule_282d85aeb833_11 (f : Key → Fact) :
    evaluate check_282d85aeb833_11 f = .opposed ↔ Opposed check_282d85aeb833_11 f :=
  opposed_iff _ _
example : probes check_282d85aeb833_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第九条（节选）　未经风景名胜区主管部门或者管理机构审核同意，有关部门不得办理审批手续。
批准或同意等前提
-/
def check_5dda7c4c56ac_9 : Clause := .ban "未经风景名胜区主管部门或者管理机构审核同意" "有关部门" "办理审批手续"
theorem rule_5dda7c4c56ac_9 (f : Key → Fact) :
    evaluate check_5dda7c4c56ac_9 f = .opposed ↔ Opposed check_5dda7c4c56ac_9 f :=
  opposed_iff _ _
example : probes check_5dda7c4c56ac_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十条（节选）　风景名胜区内的建设工程竣工后，施工单位应当清理场地、绿化环境。
阶段义务
-/
def check_5dda7c4c56ac_10 : Clause := .duty "风景名胜区内的建设工程竣工后" "施工单位" "清理场地、绿化环境"
theorem rule_5dda7c4c56ac_10 (f : Key → Fact) :
    evaluate check_5dda7c4c56ac_10 f = .opposed ↔ Opposed check_5dda7c4c56ac_10 f :=
  opposed_iff _ _
example : probes check_5dda7c4c56ac_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十二条（节选）　未经风景名胜区主管部门或者管理机构审核同意，有关部门不得办理审批手续。
批准或同意等前提
-/
def check_5dda7c4c56ac_12 : Clause := .ban "未经风景名胜区主管部门或者管理机构审核同意" "有关部门" "办理审批手续"
theorem rule_5dda7c4c56ac_12 (f : Key → Fact) :
    evaluate check_5dda7c4c56ac_12 f = .opposed ↔ Opposed check_5dda7c4c56ac_12 f :=
  opposed_iff _ _
example : probes check_5dda7c4c56ac_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
