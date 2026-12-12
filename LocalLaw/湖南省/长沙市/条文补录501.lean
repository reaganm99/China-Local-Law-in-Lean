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

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十三条（节选）　常务委员会分组会议审议地方性法规案时，有关机关、组织的负责人应当列席会议。
阶段义务
-/
def check_d3f3ca786257_23 : Clause := .duty "常务委员会分组会议审议地方性法规案时" "有关机关、组织的负责人" "列席会议"
theorem rule_d3f3ca786257_23 (f : Key → Fact) :
    evaluate check_d3f3ca786257_23 f = .opposed ↔ Opposed check_d3f3ca786257_23 f :=
  opposed_iff _ _
example : probes check_d3f3ca786257_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十七条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_d3f3ca786257_27 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_d3f3ca786257_27 (f : Key → Fact) :
    evaluate check_d3f3ca786257_27 f = .opposed ↔ Opposed check_d3f3ca786257_27 f :=
  opposed_iff _ _
example : probes check_d3f3ca786257_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第八条（节选）　举行听证会时，听证机构应当根据本办法制定具体的听证方案。
阶段义务
-/
def check_159bd244cdb1_8 : Clause := .duty "举行听证会时" "听证机构" "根据本办法制定具体的听证方案"
theorem rule_159bd244cdb1_8 (f : Key → Fact) :
    evaluate check_159bd244cdb1_8 f = .opposed ↔ Opposed check_159bd244cdb1_8 f :=
  opposed_iff _ _
example : probes check_159bd244cdb1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十条（节选）　听证会开始前，工作人员应当宣布会场纪律和注意事项。
阶段义务
-/
def check_159bd244cdb1_20 : Clause := .duty "听证会开始前" "工作人员" "宣布会场纪律和注意事项"
theorem rule_159bd244cdb1_20 (f : Key → Fact) :
    evaluate check_159bd244cdb1_20 f = .opposed ↔ Opposed check_159bd244cdb1_20 f :=
  opposed_iff _ _
example : probes check_159bd244cdb1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第二十七条（节选）　听证会结束后，听证机构应当制作听证报告。
阶段义务
-/
def check_159bd244cdb1_27 : Clause := .duty "听证会结束后" "听证机构" "制作听证报告"
theorem rule_159bd244cdb1_27 (f : Key → Fact) :
    evaluate check_159bd244cdb1_27 f = .opposed ↔ Opposed check_159bd244cdb1_27 f :=
  opposed_iff _ _
example : probes check_159bd244cdb1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第八条（节选）　管委会在拟订住房公积金的缴存比例等重大事项前，应当采取座谈会、听证会或者通过媒体等形式广泛听取单位和职工的意见。
阶段义务
-/
def check_1d3b17c1168b_8 : Clause := .duty "管委会在拟订住房公积金的缴存比例等重大事项前" "" "采取座谈会、听证会或者通过媒体等形式广泛听取单位和职工的意见"
theorem rule_1d3b17c1168b_8 (f : Key → Fact) :
    evaluate check_1d3b17c1168b_8 f = .opposed ↔ Opposed check_1d3b17c1168b_8 f :=
  opposed_iff _ _
example : probes check_1d3b17c1168b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二十六条（节选）　村民收到乡镇人民政府的核实意见后，应当组织竣工验收。
阶段义务
-/
def check_3b7e8ad42dc8_26 : Clause := .duty "村民收到乡镇人民政府的核实意见后" "" "组织竣工验收"
theorem rule_3b7e8ad42dc8_26 (f : Key → Fact) :
    evaluate check_3b7e8ad42dc8_26 f = .opposed ↔ Opposed check_3b7e8ad42dc8_26 f :=
  opposed_iff _ _
example : probes check_3b7e8ad42dc8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第十条（节选）　隐蔽工程隐蔽前，施工单位应当依法通知工程的建设单位等进行检查。
阶段义务
-/
def check_d905177eea96_10 : Clause := .duty "隐蔽工程隐蔽前" "施工单位" "依法通知工程的建设单位等进行检查"
theorem rule_d905177eea96_10 (f : Key → Fact) :
    evaluate check_d905177eea96_10 f = .opposed ↔ Opposed check_d905177eea96_10 f :=
  opposed_iff _ _
example : probes check_d905177eea96_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第五十三条（节选）　向公共客运行业收取有关费用时，应当出示物价部门依法核定的标准。
阶段义务
-/
def check_186f49e2f736_53 : Clause := .duty "向公共客运行业收取有关费用时" "" "出示物价部门依法核定的标准"
theorem rule_186f49e2f736_53 (f : Key → Fact) :
    evaluate check_186f49e2f736_53 f = .opposed ↔ Opposed check_186f49e2f736_53 f :=
  opposed_iff _ _
example : probes check_186f49e2f736_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十一条（节选）　办理地下管线工程施工许可手续时，市建设行政管理部门应当书面告知建设单位地下管线工程档案的报送要求。
阶段义务
-/
def check_d5d0d0730aab_11 : Clause := .duty "办理地下管线工程施工许可手续时" "市建设行政管理部门" "书面告知建设单位地下管线工程档案的报送要求"
theorem rule_d5d0d0730aab_11 (f : Key → Fact) :
    evaluate check_d5d0d0730aab_11 f = .opposed ↔ Opposed check_d5d0d0730aab_11 f :=
  opposed_iff _ _
example : probes check_d5d0d0730aab_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十六条（节选）　施工单位在施工中发现未建档的地下管线时，应当立即通过建设单位向市建设行政管理部门报告。
阶段义务
-/
def check_d5d0d0730aab_16 : Clause := .duty "施工单位在施工中发现未建档的地下管线时" "" "立即通过建设单位向市建设行政管理部门报告"
theorem rule_d5d0d0730aab_16 (f : Key → Fact) :
    evaluate check_d5d0d0730aab_16 f = .opposed ↔ Opposed check_d5d0d0730aab_16 f :=
  opposed_iff _ _
example : probes check_d5d0d0730aab_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十一条（节选）　市城乡建设主管部门在统筹编制地下管线工程建设年度计划时，应当征求地下管线相关管理部门及权属单位的意见。
阶段义务
-/
def check_526bc4b7236d_11 : Clause := .duty "市城乡建设主管部门在统筹编制地下管线工程建设年度计划时" "" "征求地下管线相关管理部门及权属单位的意见"
theorem rule_526bc4b7236d_11 (f : Key → Fact) :
    evaluate check_526bc4b7236d_11 f = .opposed ↔ Opposed check_526bc4b7236d_11 f :=
  opposed_iff _ _
example : probes check_526bc4b7236d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十五条（节选）　地下管线建设单位在办理施工许可前，应当通过查询地下管线综合信息管理平台、咨询地下管线权属单位、现场探测等方式查明既有管线等地下设施现状。
阶段义务
-/
def check_526bc4b7236d_15 : Clause := .duty "地下管线建设单位在办理施工许可前" "" "通过查询地下管线综合信息管理平台、咨询地下管线权属单位、现场探测等方式查明既有管线等地下设施现状"
theorem rule_526bc4b7236d_15 (f : Key → Fact) :
    evaluate check_526bc4b7236d_15 f = .opposed ↔ Opposed check_526bc4b7236d_15 f :=
  opposed_iff _ _
example : probes check_526bc4b7236d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十一条（节选）　地下管线工程建设完工后，市自然资源和规划行政主管部门应当对地下管线工程是否符合规划条件进行规划核实。
阶段义务
-/
def check_526bc4b7236d_21 : Clause := .duty "地下管线工程建设完工后" "市自然资源和规划行政主管部门" "对地下管线工程是否符合规划条件进行规划核实"
theorem rule_526bc4b7236d_21 (f : Key → Fact) :
    evaluate check_526bc4b7236d_21 f = .opposed ↔ Opposed check_526bc4b7236d_21 f :=
  opposed_iff _ _
example : probes check_526bc4b7236d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十六条（节选）　建设单位在接驳地下管线前，应当书面告知市城乡建设主管部门。
阶段义务
-/
def check_526bc4b7236d_26 : Clause := .duty "建设单位在接驳地下管线前" "" "书面告知市城乡建设主管部门"
theorem rule_526bc4b7236d_26 (f : Key → Fact) :
    evaluate check_526bc4b7236d_26 f = .opposed ↔ Opposed check_526bc4b7236d_26 f :=
  opposed_iff _ _
example : probes check_526bc4b7236d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第十三条（节选）　编制控制性详细规划时，应当严格控制国家重点公园周边影响其景观和功能的建设项目及公园地下空间的商业性开发。
阶段义务
-/
def check_d1bb891ad64f_13 : Clause := .duty "编制控制性详细规划时" "" "严格控制国家重点公园周边影响其景观和功能的建设项目及公园地下空间的商业性开发"
theorem rule_d1bb891ad64f_13 (f : Key → Fact) :
    evaluate check_d1bb891ad64f_13 f = .opposed ↔ Opposed check_d1bb891ad64f_13 f :=
  opposed_iff _ _
example : probes check_d1bb891ad64f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十三条（节选）　工程竣工前，市城市绿化行政主管部门应当进行现场检查。
阶段义务
-/
def check_d1bb891ad64f_23 : Clause := .duty "工程竣工前" "市城市绿化行政主管部门" "进行现场检查"
theorem rule_d1bb891ad64f_23 (f : Key → Fact) :
    evaluate check_d1bb891ad64f_23 f = .opposed ↔ Opposed check_d1bb891ad64f_23 f :=
  opposed_iff _ _
example : probes check_d1bb891ad64f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第二十四条（节选）　工程建设项目的附属绿化工程完工后，建设单位应当组织绿化工程的设计、施工、监理等有关单位进行竣工验收。
阶段义务
-/
def check_d1bb891ad64f_24 : Clause := .duty "工程建设项目的附属绿化工程完工后" "建设单位" "组织绿化工程的设计、施工、监理等有关单位进行竣工验收"
theorem rule_d1bb891ad64f_24 (f : Key → Fact) :
    evaluate check_d1bb891ad64f_24 f = .opposed ↔ Opposed check_d1bb891ad64f_24 f :=
  opposed_iff _ _
example : probes check_d1bb891ad64f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十条（节选）　相关部门接到投诉、举报后，应当及时处理。
阶段义务
-/
def check_7017398b2769_10 : Clause := .duty "相关部门接到投诉、举报后" "" "及时处理"
theorem rule_7017398b2769_10 (f : Key → Fact) :
    evaluate check_7017398b2769_10 f = .opposed ↔ Opposed check_7017398b2769_10 f :=
  opposed_iff _ _
example : probes check_7017398b2769_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十一条（节选）　殡仪馆接到遗体接运信息后，应当按照工作规程接运遗体。
阶段义务
-/
def check_7017398b2769_21 : Clause := .duty "殡仪馆接到遗体接运信息后" "" "按照工作规程接运遗体"
theorem rule_7017398b2769_21 (f : Key → Fact) :
    evaluate check_7017398b2769_21 f = .opposed ↔ Opposed check_7017398b2769_21 f :=
  opposed_iff _ _
example : probes check_7017398b2769_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第九条（节选）　水资源综合规划和专业规划经批准后，应当严格执行。
阶段义务
-/
def check_93c037c72ffe_9 : Clause := .duty "水资源综合规划和专业规划经批准后" "" "严格执行"
theorem rule_93c037c72ffe_9 (f : Key → Fact) :
    evaluate check_93c037c72ffe_9 f = .opposed ↔ Opposed check_93c037c72ffe_9 f :=
  opposed_iff _ _
example : probes check_93c037c72ffe_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第十一条（节选）　沩山风景名胜区总体规划经批准后，应当编制详细规划。
阶段义务
-/
def check_169b04385274_11 : Clause := .duty "沩山风景名胜区总体规划经批准后" "" "编制详细规划"
theorem rule_169b04385274_11 (f : Key → Fact) :
    evaluate check_169b04385274_11 f = .opposed ↔ Opposed check_169b04385274_11 f :=
  opposed_iff _ _
example : probes check_169b04385274_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第十五条（节选）　炭河里遗址保护范围及建设控制地带界线根据考古发现或者研究成果需要进行调整时，应当依照法定程序报批。
阶段义务
-/
def check_fe561022b93d_15 : Clause := .duty "炭河里遗址保护范围及建设控制地带界线根据考古发现或者研究成果需要进行调整时" "" "依照法定程序报批"
theorem rule_fe561022b93d_15 (f : Key → Fact) :
    evaluate check_fe561022b93d_15 f = .opposed ↔ Opposed check_fe561022b93d_15 f :=
  opposed_iff _ _
example : probes check_fe561022b93d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第三十五条（节选）　涉药生产环节新技术、新设备交付使用前，机械设备生产企业应当组织具有相应能力的机构、专家进行安全性能、安全技术要求、强制报废期限论证。
阶段义务
-/
def check_414fb8b19e32_35 : Clause := .duty "涉药生产环节新技术、新设备交付使用前" "机械设备生产企业" "组织具有相应能力的机构、专家进行安全性能、安全技术要求、强制报废期限论证"
theorem rule_414fb8b19e32_35 (f : Key → Fact) :
    evaluate check_414fb8b19e32_35 f = .opposed ↔ Opposed check_414fb8b19e32_35 f :=
  opposed_iff _ _
example : probes check_414fb8b19e32_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第十条（节选）　建设单位在接驳地下燃气管线前，应当书面告知市住房和城乡建设部门。
阶段义务
-/
def check_a17f0c8551a5_10 : Clause := .duty "建设单位在接驳地下燃气管线前" "" "书面告知市住房和城乡建设部门"
theorem rule_a17f0c8551a5_10 (f : Key → Fact) :
    evaluate check_a17f0c8551a5_10 f = .opposed ↔ Opposed check_a17f0c8551a5_10 f :=
  opposed_iff _ _
example : probes check_a17f0c8551a5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第九条（节选）　市、区县（市）人民政府编制国民经济和社会发展规划、国土空间规划时，应当将推进生活垃圾源头减量、全程分类、资源化利用、无害化处理等作为重要内容。
阶段义务
-/
def check_9a13eacbc090_9 : Clause := .duty "市、区县（市）人民政府编制国民经济和社会发展规划、国土空间规划时" "" "将推进生活垃圾源头减量、全程分类、资源化利用、无害化处理等作为重要内容"
theorem rule_9a13eacbc090_9 (f : Key → Fact) :
    evaluate check_9a13eacbc090_9 f = .opposed ↔ Opposed check_9a13eacbc090_9 f :=
  opposed_iff _ _
example : probes check_9a13eacbc090_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第十三条（节选）　长沙铜官窑遗址保护范围和建设控制地带界线根据考古发现或者研究成果需要进行调整时，应当依照法定程序报批。
阶段义务
-/
def check_ccf8c61819f7_13 : Clause := .duty "长沙铜官窑遗址保护范围和建设控制地带界线根据考古发现或者研究成果需要进行调整时" "" "依照法定程序报批"
theorem rule_ccf8c61819f7_13 (f : Key → Fact) :
    evaluate check_ccf8c61819f7_13 f = .opposed ↔ Opposed check_ccf8c61819f7_13 f :=
  opposed_iff _ _
example : probes check_ccf8c61819f7_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
