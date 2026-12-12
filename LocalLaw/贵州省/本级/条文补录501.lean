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

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三十一条（节选）　未经依法批准，不得将校舍、场地和教育教学设施设备转让、出租或者改变用途。
批准或同意等前提
-/
def check_a3325c4dc336_31 : Clause := .ban "未经依法批准" "" "将校舍、场地和教育教学设施设备转让、出租或者改变用途"
theorem rule_a3325c4dc336_31 (f : Key → Fact) :
    evaluate check_a3325c4dc336_31 f = .opposed ↔ Opposed check_a3325c4dc336_31 f :=
  opposed_iff _ _
example : probes check_a3325c4dc336_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第七十七条（节选）　乌江流域县级以上人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告本级人民政府开展乌江流域生态环境保护和修复工作等情况。
阶段义务
-/
def check_560d0390d2af_77 : Clause := .duty "乌江流域县级以上人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时" "" "报告本级人民政府开展乌江流域生态环境保护和修复工作等情况"
theorem rule_560d0390d2af_77 (f : Key → Fact) :
    evaluate check_560d0390d2af_77 f = .opposed ↔ Opposed check_560d0390d2af_77 f :=
  opposed_iff _ _
example : probes check_560d0390d2af_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十三条（节选）　建设单位在领取施工许可证或者办理开工报告前，应当按照规定到交通建设工程质量监督机构办理交通建设工程质量安全监督手续。
阶段义务
-/
def check_847767d81c15_13 : Clause := .duty "建设单位在领取施工许可证或者办理开工报告前" "" "按照规定到交通建设工程质量监督机构办理交通建设工程质量安全监督手续"
theorem rule_847767d81c15_13 (f : Key → Fact) :
    evaluate check_847767d81c15_13 f = .opposed ↔ Opposed check_847767d81c15_13 f :=
  opposed_iff _ _
example : probes check_847767d81c15_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十六条（节选）　求职者求职时，应当如实向人力资源服务机构或者用人单位提供个人基本情况以及应聘岗位要求的专业知识、技能水平、工作经历等情况。
阶段义务
-/
def check_2b19ec6605ac_26 : Clause := .duty "求职者求职时" "" "如实向人力资源服务机构或者用人单位提供个人基本情况以及应聘岗位要求的专业知识、技能水平、工作经历等情况"
theorem rule_2b19ec6605ac_26 (f : Key → Fact) :
    evaluate check_2b19ec6605ac_26 f = .opposed ↔ Opposed check_2b19ec6605ac_26 f :=
  opposed_iff _ _
example : probes check_2b19ec6605ac_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十八条（节选）　作业期间，作业单位应当在作业地点显著位置设置警示标志。
阶段义务
-/
def check_ee558237ce8d_18 : Clause := .duty "作业期间" "作业单位" "在作业地点显著位置设置警示标志"
theorem rule_ee558237ce8d_18 (f : Key → Fact) :
    evaluate check_ee558237ce8d_18 f = .opposed ↔ Opposed check_ee558237ce8d_18 f :=
  opposed_iff _ _
example : probes check_ee558237ce8d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十七条（节选）　有关部门制定年度实施计划时，应当征求同级民族宗教事务部门意见。
阶段义务
-/
def check_35fdb7b54d77_17 : Clause := .duty "有关部门制定年度实施计划时" "" "征求同级民族宗教事务部门意见"
theorem rule_35fdb7b54d77_17 (f : Key → Fact) :
    evaluate check_35fdb7b54d77_17 f = .opposed ↔ Opposed check_35fdb7b54d77_17 f :=
  opposed_iff _ _
example : probes check_35fdb7b54d77_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十一条（节选）　财政资金设立的研究开发机构、高等院校对承担科技成果转化项目的人员进行业绩考核时，应当将产学研合作项目的转化及取得的经济效益、社会效益作为重要考核指标。
阶段义务
-/
def check_cbe903034ad2_21 : Clause := .duty "财政资金设立的研究开发机构、高等院校对承担科技成果转化项目的人员进行业绩考核时" "" "将产学研合作项目的转化及取得的经济效益、社会效益作为重要考核指标"
theorem rule_cbe903034ad2_21 (f : Key → Fact) :
    evaluate check_cbe903034ad2_21 f = .opposed ↔ Opposed check_cbe903034ad2_21 f :=
  opposed_iff _ _
example : probes check_cbe903034ad2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十一条（节选）　公证机构办理提存公证后，应当通知债权人在确定的期限内领取提存的物品、货币或者有价证券。
阶段义务
-/
def check_a9b8c7ab3dbf_11 : Clause := .duty "公证机构办理提存公证后" "" "通知债权人在确定的期限内领取提存的物品、货币或者有价证券"
theorem rule_a9b8c7ab3dbf_11 (f : Key → Fact) :
    evaluate check_a9b8c7ab3dbf_11 f = .opposed ↔ Opposed check_a9b8c7ab3dbf_11 f :=
  opposed_iff _ _
example : probes check_a9b8c7ab3dbf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十五条（节选）　县级以上人民政府自然资源部门在审查城镇居住区建设项目设计方案前，应当征求同级人民政府民政、卫生健康部门意见。
阶段义务
-/
def check_452161a4cf5b_15 : Clause := .duty "县级以上人民政府自然资源部门在审查城镇居住区建设项目设计方案前" "" "征求同级人民政府民政、卫生健康部门意见"
theorem rule_452161a4cf5b_15 (f : Key → Fact) :
    evaluate check_452161a4cf5b_15 f = .opposed ↔ Opposed check_452161a4cf5b_15 f :=
  opposed_iff _ _
example : probes check_452161a4cf5b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十五条（节选）　主要农作物品种稻、小麦、玉米、棉花、大豆在推广前，应当通过审定。
阶段义务
-/
def check_b2202d0dd9e2_15 : Clause := .duty "主要农作物品种稻、小麦、玉米、棉花、大豆在推广前" "" "通过审定"
theorem rule_b2202d0dd9e2_15 (f : Key → Fact) :
    evaluate check_b2202d0dd9e2_15 f = .opposed ↔ Opposed check_b2202d0dd9e2_15 f :=
  opposed_iff _ _
example : probes check_b2202d0dd9e2_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十条（节选）　动物卫生监督机构的官方兽医在执行动物防疫、检查任务时，应当出示工作证件。
阶段义务
-/
def check_77cfc6987009_20 : Clause := .duty "动物卫生监督机构的官方兽医在执行动物防疫、检查任务时" "" "出示工作证件"
theorem rule_77cfc6987009_20 (f : Key → Fact) :
    evaluate check_77cfc6987009_20 f = .opposed ↔ Opposed check_77cfc6987009_20 f :=
  opposed_iff _ _
example : probes check_77cfc6987009_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第八条（节选）　电力行政执法人员在检查用电情况和窃电行为时，应当出示省人民政府统一制发的行政执法证件。
阶段义务
-/
def check_2774958a63df_8 : Clause := .duty "电力行政执法人员在检查用电情况和窃电行为时" "" "出示省人民政府统一制发的行政执法证件"
theorem rule_2774958a63df_8 (f : Key → Fact) :
    evaluate check_2774958a63df_8 f = .opposed ↔ Opposed check_2774958a63df_8 f :=
  opposed_iff _ _
example : probes check_2774958a63df_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第三十六条（节选）　司法鉴定人和司法鉴定机构完成鉴定后，应当按照国家规定的文书格式制作和出具司法鉴定意见书。
阶段义务
-/
def check_7c4598d5db53_36 : Clause := .duty "司法鉴定人和司法鉴定机构完成鉴定后" "" "按照国家规定的文书格式制作和出具司法鉴定意见书"
theorem rule_7c4598d5db53_36 (f : Key → Fact) :
    evaluate check_7c4598d5db53_36 f = .opposed ↔ Opposed check_7c4598d5db53_36 f :=
  opposed_iff _ _
example : probes check_7c4598d5db53_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十三条（节选）　补选县乡两级人民代表大会代表时，应当重新核实选区选民名单。
阶段义务
-/
def check_e5d95655f0a8_53 : Clause := .duty "补选县乡两级人民代表大会代表时" "" "重新核实选区选民名单"
theorem rule_e5d95655f0a8_53 (f : Key → Fact) :
    evaluate check_e5d95655f0a8_53 f = .opposed ↔ Opposed check_e5d95655f0a8_53 f :=
  opposed_iff _ _
example : probes check_e5d95655f0a8_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十四条（节选）　市场监管部门和其他有关行政主管部门的工作人员依法执行公务时，应当出示执法证件。
阶段义务
-/
def check_a9fce0a19e17_14 : Clause := .duty "市场监管部门和其他有关行政主管部门的工作人员依法执行公务时" "" "出示执法证件"
theorem rule_a9fce0a19e17_14 (f : Key → Fact) :
    evaluate check_a9fce0a19e17_14 f = .opposed ↔ Opposed check_a9fce0a19e17_14 f :=
  opposed_iff _ _
example : probes check_a9fce0a19e17_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十四条（节选）　在商业经营活动中，不得使用高音喇叭、大功率音响器材或者采用其他产生噪声、严重影响周围环境的方式招揽顾客。
阶段禁止
-/
def check_b581e6e7ef0b_24 : Clause := .ban "在商业经营活动中" "" "使用高音喇叭、大功率音响器材或者采用其他产生噪声、严重影响周围环境的方式招揽顾客"
theorem rule_b581e6e7ef0b_24 (f : Key → Fact) :
    evaluate check_b581e6e7ef0b_24 f = .opposed ↔ Opposed check_b581e6e7ef0b_24 f :=
  opposed_iff _ _
example : probes check_b581e6e7ef0b_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十七条（节选）　项目竣工后，批准项目的国土资源行政主管部门应当会同同级农业行政主管部门组织验收。
阶段义务
-/
def check_02ae5f3ccc9d_17 : Clause := .duty "项目竣工后" "批准项目的国土资源行政主管部门" "会同同级农业行政主管部门组织验收"
theorem rule_02ae5f3ccc9d_17 (f : Key → Fact) :
    evaluate check_02ae5f3ccc9d_17 f = .opposed ↔ Opposed check_02ae5f3ccc9d_17 f :=
  opposed_iff _ _
example : probes check_02ae5f3ccc9d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十五条（节选）　常务委员会会议审议法规案时，应当邀请有关的省人民代表大会代表列席会议。
阶段义务
-/
def check_3f94a88eb82f_25 : Clause := .duty "常务委员会会议审议法规案时" "" "邀请有关的省人民代表大会代表列席会议"
theorem rule_3f94a88eb82f_25 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_25 f = .opposed ↔ Opposed check_3f94a88eb82f_25 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十九条（节选）　民族宗教委员会审议时，应当听取有关专门委员会的意见。
阶段义务
-/
def check_3f94a88eb82f_39 : Clause := .duty "民族宗教委员会审议时" "" "听取有关专门委员会的意见"
theorem rule_3f94a88eb82f_39 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_39 f = .opposed ↔ Opposed check_3f94a88eb82f_39 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第十七条（节选）　村寨规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_92bb440979f4_17 : Clause := .duty "村寨规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_92bb440979f4_17 (f : Key → Fact) :
    evaluate check_92bb440979f4_17 f = .opposed ↔ Opposed check_92bb440979f4_17 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第八条（节选）　未经批准，任何单位和个人不得擅自改变城市公共交通设施用地使用性质及用途。
批准或同意等前提
-/
def check_92abd2f60118_8 : Clause := .ban "未经批准" "任何单位和个人" "擅自改变城市公共交通设施用地使用性质及用途"
theorem rule_92abd2f60118_8 (f : Key → Fact) :
    evaluate check_92abd2f60118_8 f = .opposed ↔ Opposed check_92abd2f60118_8 f :=
  opposed_iff _ _
example : probes check_92abd2f60118_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十条（节选）　实施旧城改造、新区建设以及新建、改建、扩建飞机场、火车站、长途汽车站、居住小区、文化体育（场）馆、公园、学校、医院、工业园区等项目时，县级以上人民政府应当配套规划建设相应的城市公共交通设施。
阶段义务
-/
def check_92abd2f60118_10 : Clause := .duty "实施旧城改造、新区建设以及新建、改建、扩建飞机场、火车站、长途汽车站、居住小区、文化体育（场）馆、公园、学校、医院、工业园区等项目时" "县级以上人民政府" "配套规划建设相应的城市公共交通设施"
theorem rule_92abd2f60118_10 (f : Key → Fact) :
    evaluate check_92abd2f60118_10 f = .opposed ↔ Opposed check_92abd2f60118_10 f :=
  opposed_iff _ _
example : probes check_92abd2f60118_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十九条（节选）　居民选举委员会确认选举有效后，应当当场公布选举结果。
阶段义务
-/
def check_4b702b7d787b_29 : Clause := .duty "居民选举委员会确认选举有效后" "" "当场公布选举结果"
theorem rule_4b702b7d787b_29 (f : Key → Fact) :
    evaluate check_4b702b7d787b_29 f = .opposed ↔ Opposed check_4b702b7d787b_29 f :=
  opposed_iff _ _
example : probes check_4b702b7d787b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十六条（节选）　房地产开发企业和房地产经纪机构与买受人未解除商品房买卖合同前，不得将该商品房再行销售给他人。
阶段禁止
-/
def check_ccc6e08697fc_36 : Clause := .ban "房地产开发企业和房地产经纪机构与买受人未解除商品房买卖合同前" "" "将该商品房再行销售给他人"
theorem rule_ccc6e08697fc_36 (f : Key → Fact) :
    evaluate check_ccc6e08697fc_36 f = .opposed ↔ Opposed check_ccc6e08697fc_36 f :=
  opposed_iff _ _
example : probes check_ccc6e08697fc_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第三十九条（节选）　拆除安装有燃气设施的建（构）筑物前，建设单位和拆除单位应当书面通知燃气经营者切断燃气供应。
阶段义务
-/
def check_fd9490a6d090_39 : Clause := .duty "拆除安装有燃气设施的建（构）筑物前" "建设单位和拆除单位" "书面通知燃气经营者切断燃气供应"
theorem rule_fd9490a6d090_39 (f : Key → Fact) :
    evaluate check_fd9490a6d090_39 f = .opposed ↔ Opposed check_fd9490a6d090_39 f :=
  opposed_iff _ _
example : probes check_fd9490a6d090_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十八条（节选）　编制有关开发利用规划或者建设对大气环境有影响的项目时，应当依法进行生态环境影响评价。
阶段义务
-/
def check_af8aece8f9ad_18 : Clause := .duty "编制有关开发利用规划或者建设对大气环境有影响的项目时" "" "依法进行生态环境影响评价"
theorem rule_af8aece8f9ad_18 (f : Key → Fact) :
    evaluate check_af8aece8f9ad_18 f = .opposed ↔ Opposed check_af8aece8f9ad_18 f :=
  opposed_iff _ _
example : probes check_af8aece8f9ad_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十三条（节选）　建设单位在招标施工单位时，应当将环境信用记录纳入招标条件。
阶段义务
-/
def check_af8aece8f9ad_53 : Clause := .duty "建设单位在招标施工单位时" "" "将环境信用记录纳入招标条件"
theorem rule_af8aece8f9ad_53 (f : Key → Fact) :
    evaluate check_af8aece8f9ad_53 f = .opposed ↔ Opposed check_af8aece8f9ad_53 f :=
  opposed_iff _ _
example : probes check_af8aece8f9ad_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五十七条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_440172a91365_57 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_440172a91365_57 (f : Key → Fact) :
    evaluate check_440172a91365_57 f = .opposed ↔ Opposed check_440172a91365_57 f :=
  opposed_iff _ _
example : probes check_440172a91365_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十五条（节选）　涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或转移时，不动产登记机构应当征求本级人民政府宗教事务部门的意见。
阶段义务
-/
def check_5ca8e990f689_45 : Clause := .duty "涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或转移时" "不动产登记机构" "征求本级人民政府宗教事务部门的意见"
theorem rule_5ca8e990f689_45 (f : Key → Fact) :
    evaluate check_5ca8e990f689_45 f = .opposed ↔ Opposed check_5ca8e990f689_45 f :=
  opposed_iff _ _
example : probes check_5ca8e990f689_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第二十六条（节选）　用人单位在录（聘）用女职工时，应当依法与其签订劳动（聘用）合同或者服务协议。
阶段义务
-/
def check_8c87335f528a_26 : Clause := .duty "用人单位在录（聘）用女职工时" "" "依法与其签订劳动（聘用）合同或者服务协议"
theorem rule_8c87335f528a_26 (f : Key → Fact) :
    evaluate check_8c87335f528a_26 f = .opposed ↔ Opposed check_8c87335f528a_26 f :=
  opposed_iff _ _
example : probes check_8c87335f528a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十二条（节选）　有关部门或者单位接到投诉、举报后，应当及时予以处置。
阶段义务
-/
def check_8c87335f528a_42 : Clause := .duty "有关部门或者单位接到投诉、举报后" "" "及时予以处置"
theorem rule_8c87335f528a_42 (f : Key → Fact) :
    evaluate check_8c87335f528a_42 f = .opposed ↔ Opposed check_8c87335f528a_42 f :=
  opposed_iff _ _
example : probes check_8c87335f528a_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十七条（节选）　验收新建、改建、扩建的建设项目时，应当同时验收节约用水设施。
阶段义务
-/
def check_76fa98a93921_27 : Clause := .duty "验收新建、改建、扩建的建设项目时" "" "同时验收节约用水设施"
theorem rule_76fa98a93921_27 (f : Key → Fact) :
    evaluate check_76fa98a93921_27 f = .opposed ↔ Opposed check_76fa98a93921_27 f :=
  opposed_iff _ _
example : probes check_76fa98a93921_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十三条（节选）　各级工会在选举产生工会委员会时，应当选举产生同级经费审查委员会。
阶段义务
-/
def check_43176c0f8570_13 : Clause := .duty "各级工会在选举产生工会委员会时" "" "选举产生同级经费审查委员会"
theorem rule_43176c0f8570_13 (f : Key → Fact) :
    evaluate check_43176c0f8570_13 f = .opposed ↔ Opposed check_43176c0f8570_13 f :=
  opposed_iff _ _
example : probes check_43176c0f8570_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十五条（节选）　广播电台、电视台经批准设立后，应当按照有关规定和技术标准进行工程建设。
阶段义务
-/
def check_375899f30040_15 : Clause := .duty "广播电台、电视台经批准设立后" "" "按照有关规定和技术标准进行工程建设"
theorem rule_375899f30040_15 (f : Key → Fact) :
    evaluate check_375899f30040_15 f = .opposed ↔ Opposed check_375899f30040_15 f :=
  opposed_iff _ _
example : probes check_375899f30040_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十三条（节选）　建设工程具备开工条件后，建设单位应当依法按照项目管理权限向住房城乡建设主管部门或者交通运输、水利等部门申请领取施工许可证。
阶段义务
-/
def check_314e16b7b217_13 : Clause := .duty "建设工程具备开工条件后" "建设单位" "依法按照项目管理权限向住房城乡建设主管部门或者交通运输、水利等部门申请领取施工许可证"
theorem rule_314e16b7b217_13 (f : Key → Fact) :
    evaluate check_314e16b7b217_13 f = .opposed ↔ Opposed check_314e16b7b217_13 f :=
  opposed_iff _ _
example : probes check_314e16b7b217_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二十三条（节选）　新兵起运时，县级以上人民政府应当组织欢送。
阶段义务
-/
def check_26decd41d314_23 : Clause := .duty "新兵起运时" "县级以上人民政府" "组织欢送"
theorem rule_26decd41d314_23 (f : Key → Fact) :
    evaluate check_26decd41d314_23 f = .opposed ↔ Opposed check_26decd41d314_23 f :=
  opposed_iff _ _
example : probes check_26decd41d314_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十九条（节选）　受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时，求助人或者相关人员应当及时发布不再接受捐赠的信息。
阶段义务
-/
def check_d6c709412b76_19 : Clause := .duty "受助款物达到求助上限、求助目的已经实现或者受助情况发生变化不再需要救助时" "求助人或者相关人员" "及时发布不再接受捐赠的信息"
theorem rule_d6c709412b76_19 (f : Key → Fact) :
    evaluate check_d6c709412b76_19 f = .opposed ↔ Opposed check_d6c709412b76_19 f :=
  opposed_iff _ _
example : probes check_d6c709412b76_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三十六条（节选）　评标完成后，评标委员会应当向招标人提交书面评标报告和中标候选人名单。
阶段义务
-/
def check_f3c80488bb5b_36 : Clause := .duty "评标完成后" "评标委员会" "向招标人提交书面评标报告和中标候选人名单"
theorem rule_f3c80488bb5b_36 (f : Key → Fact) :
    evaluate check_f3c80488bb5b_36 f = .opposed ↔ Opposed check_f3c80488bb5b_36 f :=
  opposed_iff _ _
example : probes check_f3c80488bb5b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第九条（节选）　未经县级以上人民政府教育行政部门或者学校主管部门同意，任何组织和个人不得要求或者抽调教师从事非教育教学活动。
批准或同意等前提
-/
def check_94309a0da2f0_9 : Clause := .ban "未经县级以上人民政府教育行政部门或者学校主管部门同意" "任何组织和个人" "要求或者抽调教师从事非教育教学活动"
theorem rule_94309a0da2f0_9 (f : Key → Fact) :
    evaluate check_94309a0da2f0_9 f = .opposed ↔ Opposed check_94309a0da2f0_9 f :=
  opposed_iff _ _
example : probes check_94309a0da2f0_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十七条（节选）　建设单位在进行大型基本建设工程前，应当报请省人民政府文物行政主管部门组织具有相应资质的文物保护单位在工程占地范围内进行文物调查。
阶段义务
-/
def check_75e862d2e613_17 : Clause := .duty "建设单位在进行大型基本建设工程前" "" "报请省人民政府文物行政主管部门组织具有相应资质的文物保护单位在工程占地范围内进行文物调查"
theorem rule_75e862d2e613_17 (f : Key → Fact) :
    evaluate check_75e862d2e613_17 f = .opposed ↔ Opposed check_75e862d2e613_17 f :=
  opposed_iff _ _
example : probes check_75e862d2e613_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第二十二条（节选）　对跨行政区域且适宜进行整体利用的旅游资源进行利用时，应当由上级人民政府组织编制或者由相关地方人民政府协商编制统一的旅游发展规划。
阶段义务
-/
def check_c368abf7ef45_22 : Clause := .duty "对跨行政区域且适宜进行整体利用的旅游资源进行利用时" "" "由上级人民政府组织编制或者由相关地方人民政府协商编制统一的旅游发展规划"
theorem rule_c368abf7ef45_22 (f : Key → Fact) :
    evaluate check_c368abf7ef45_22 f = .opposed ↔ Opposed check_c368abf7ef45_22 f :=
  opposed_iff _ _
example : probes check_c368abf7ef45_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十八条（节选）　村民选举委员会确认选举有效后，应当当场公布选举结果。
阶段义务
-/
def check_62ffca8ef43f_28 : Clause := .duty "村民选举委员会确认选举有效后" "" "当场公布选举结果"
theorem rule_62ffca8ef43f_28 (f : Key → Fact) :
    evaluate check_62ffca8ef43f_28 f = .opposed ↔ Opposed check_62ffca8ef43f_28 f :=
  opposed_iff _ _
example : probes check_62ffca8ef43f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三十一条（节选）　新一届村民委员会产生后，应当依法组织推选村民小组组长和村民代表。
阶段义务
-/
def check_62ffca8ef43f_31 : Clause := .duty "新一届村民委员会产生后" "" "依法组织推选村民小组组长和村民代表"
theorem rule_62ffca8ef43f_31 (f : Key → Fact) :
    evaluate check_62ffca8ef43f_31 f = .opposed ↔ Opposed check_62ffca8ef43f_31 f :=
  opposed_iff _ _
example : probes check_62ffca8ef43f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十二条（节选）　村（居）民在新建、改建住房时，应当配套建设卫生厕所。
阶段义务
-/
def check_11dd5901e280_12 : Clause := .duty "村（居）民在新建、改建住房时" "" "配套建设卫生厕所"
theorem rule_11dd5901e280_12 (f : Key → Fact) :
    evaluate check_11dd5901e280_12 f = .opposed ↔ Opposed check_11dd5901e280_12 f :=
  opposed_iff _ _
example : probes check_11dd5901e280_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十七条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_97a7792f7b11_17 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者档案馆移交档案"
theorem rule_97a7792f7b11_17 (f : Key → Fact) :
    evaluate check_97a7792f7b11_17 f = .opposed ↔ Opposed check_97a7792f7b11_17 f :=
  opposed_iff _ _
example : probes check_97a7792f7b11_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十条（节选）　未经批准，任何单位和个人不得设立森林公园或者使用森林公园名称。
批准或同意等前提
-/
def check_3449659e2555_10 : Clause := .ban "未经批准" "任何单位和个人" "设立森林公园或者使用森林公园名称"
theorem rule_3449659e2555_10 (f : Key → Fact) :
    evaluate check_3449659e2555_10 f = .opposed ↔ Opposed check_3449659e2555_10 f :=
  opposed_iff _ _
example : probes check_3449659e2555_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第十一条（节选）　县级人民政府在统筹安排生态环境保护、治理与恢复相关财政预算时，应当优先安排民族乡。
阶段义务
-/
def check_ed8ac5f24ffd_11 : Clause := .duty "县级人民政府在统筹安排生态环境保护、治理与恢复相关财政预算时" "" "优先安排民族乡"
theorem rule_ed8ac5f24ffd_11 (f : Key → Fact) :
    evaluate check_ed8ac5f24ffd_11 f = .opposed ↔ Opposed check_ed8ac5f24ffd_11 f :=
  opposed_iff _ _
example : probes check_ed8ac5f24ffd_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十条（节选）　既有建筑进行围护结构装修和用能系统更新时，应当同步实施建筑节能改造。
阶段义务
-/
def check_0149c14be79d_20 : Clause := .duty "既有建筑进行围护结构装修和用能系统更新时" "" "同步实施建筑节能改造"
theorem rule_0149c14be79d_20 (f : Key → Fact) :
    evaluate check_0149c14be79d_20 f = .opposed ↔ Opposed check_0149c14be79d_20 f :=
  opposed_iff _ _
example : probes check_0149c14be79d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十三条（节选）　机场所在地县级以上人民政府审批净空保护区域内的建设项目时，应当书面征求机场管理机构和民用航空管理机构意见。
阶段义务
-/
def check_c16980c9bd82_43 : Clause := .duty "机场所在地县级以上人民政府审批净空保护区域内的建设项目时" "" "书面征求机场管理机构和民用航空管理机构意见"
theorem rule_c16980c9bd82_43 (f : Key → Fact) :
    evaluate check_c16980c9bd82_43 f = .opposed ↔ Opposed check_c16980c9bd82_43 f :=
  opposed_iff _ _
example : probes check_c16980c9bd82_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十五条（节选）　市场监督管理部门接到举报后，应当按照规定及时处理或者转送有关部门处理。
阶段义务
-/
def check_8717252db81a_15 : Clause := .duty "市场监督管理部门接到举报后" "" "按照规定及时处理或者转送有关部门处理"
theorem rule_8717252db81a_15 (f : Key → Fact) :
    evaluate check_8717252db81a_15 f = .opposed ↔ Opposed check_8717252db81a_15 f :=
  opposed_iff _ _
example : probes check_8717252db81a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第九条（节选）　规划报请审批前，应当征求本级人民政府水行政主管部门的意见。
阶段义务
-/
def check_3fbbf88a4ed3_9 : Clause := .duty "规划报请审批前" "" "征求本级人民政府水行政主管部门的意见"
theorem rule_3fbbf88a4ed3_9 (f : Key → Fact) :
    evaluate check_3fbbf88a4ed3_9 f = .opposed ↔ Opposed check_3fbbf88a4ed3_9 f :=
  opposed_iff _ _
example : probes check_3fbbf88a4ed3_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第四十条（节选）　水行政监督检查人员依法履行监督检查职责时，应当出示执法证件。
阶段义务
-/
def check_3fbbf88a4ed3_40 : Clause := .duty "水行政监督检查人员依法履行监督检查职责时" "" "出示执法证件"
theorem rule_3fbbf88a4ed3_40 (f : Key → Fact) :
    evaluate check_3fbbf88a4ed3_40 f = .opposed ↔ Opposed check_3fbbf88a4ed3_40 f :=
  opposed_iff _ _
example : probes check_3fbbf88a4ed3_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第三十五条（节选）　发生突发水污染事件时，县级以上人民政府及其有关部门应当立即启动相关应急预案。
阶段义务
-/
def check_1f2bc661ef49_35 : Clause := .duty "发生突发水污染事件时" "县级以上人民政府及其有关部门" "立即启动相关应急预案"
theorem rule_1f2bc661ef49_35 (f : Key → Fact) :
    evaluate check_1f2bc661ef49_35 f = .opposed ↔ Opposed check_1f2bc661ef49_35 f :=
  opposed_iff _ _
example : probes check_1f2bc661ef49_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十三条（节选）　与航道有关的工程竣工验收前，建设单位应当及时清除影响航道通航条件的临时设施及其残留物。
阶段义务
-/
def check_0b4121f8d584_23 : Clause := .duty "与航道有关的工程竣工验收前" "建设单位" "及时清除影响航道通航条件的临时设施及其残留物"
theorem rule_0b4121f8d584_23 (f : Key → Fact) :
    evaluate check_0b4121f8d584_23 f = .opposed ↔ Opposed check_0b4121f8d584_23 f :=
  opposed_iff _ _
example : probes check_0b4121f8d584_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第四十三条（节选）　在法定或者传统节日、重大集会、集市、农忙、学生放学放假等渡运高峰期间，县级人民政府应当加强组织协调。
阶段义务
-/
def check_0b4121f8d584_43 : Clause := .duty "在法定或者传统节日、重大集会、集市、农忙、学生放学放假等渡运高峰期间" "县级人民政府" "加强组织协调"
theorem rule_0b4121f8d584_43 (f : Key → Fact) :
    evaluate check_0b4121f8d584_43 f = .opposed ↔ Opposed check_0b4121f8d584_43 f :=
  opposed_iff _ _
example : probes check_0b4121f8d584_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十条（节选）　法律援助机构核查申请人的经济困难状况时，有关部门、单位、村民委员会、居民委员会和个人应当予以配合。
阶段义务
-/
def check_be512f61fbd4_10 : Clause := .duty "法律援助机构核查申请人的经济困难状况时" "有关部门、单位、村民委员会、居民委员会和个人" "予以配合"
theorem rule_be512f61fbd4_10 (f : Key → Fact) :
    evaluate check_be512f61fbd4_10 f = .opposed ↔ Opposed check_be512f61fbd4_10 f :=
  opposed_iff _ _
example : probes check_be512f61fbd4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第十八条（节选）　法规、规章通过后，国家机关应当及时通过新闻发布、媒体报道等方式进行宣传。
阶段义务
-/
def check_5b26eb0e5cc7_18 : Clause := .duty "法规、规章通过后" "国家机关" "及时通过新闻发布、媒体报道等方式进行宣传"
theorem rule_5b26eb0e5cc7_18 (f : Key → Fact) :
    evaluate check_5b26eb0e5cc7_18 f = .opposed ↔ Opposed check_5b26eb0e5cc7_18 f :=
  opposed_iff _ _
example : probes check_5b26eb0e5cc7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十八条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_67148e06e594_18 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_67148e06e594_18 (f : Key → Fact) :
    evaluate check_67148e06e594_18 f = .opposed ↔ Opposed check_67148e06e594_18 f :=
  opposed_iff _ _
example : probes check_67148e06e594_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第四十四条（节选）　电信业务经营者在为消费者开通、变更包月付费或者需要用户支付功能费的服务项目时，应当征得消费者同意。
阶段义务
-/
def check_e89378e5bdcf_44 : Clause := .duty "电信业务经营者在为消费者开通、变更包月付费或者需要用户支付功能费的服务项目时" "" "征得消费者同意"
theorem rule_e89378e5bdcf_44 (f : Key → Fact) :
    evaluate check_e89378e5bdcf_44 f = .opposed ↔ Opposed check_e89378e5bdcf_44 f :=
  opposed_iff _ _
example : probes check_e89378e5bdcf_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第九条（节选）　公民临床用血时，应当交付用于血液采集、储存、分离、检验等成本费用。
阶段义务
-/
def check_fc22918bcd9f_9 : Clause := .duty "公民临床用血时" "" "交付用于血液采集、储存、分离、检验等成本费用"
theorem rule_fc22918bcd9f_9 (f : Key → Fact) :
    evaluate check_fc22918bcd9f_9 f = .opposed ↔ Opposed check_fc22918bcd9f_9 f :=
  opposed_iff _ _
example : probes check_fc22918bcd9f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第五十条（节选）　相关部门收到申请后，应当依照《中华人民共和国政府信息公开条例》的规定予以答复。
阶段义务
-/
def check_99ecb89ee271_50 : Clause := .duty "相关部门收到申请后" "" "依照《中华人民共和国政府信息公开条例》的规定予以答复"
theorem rule_99ecb89ee271_50 (f : Key → Fact) :
    evaluate check_99ecb89ee271_50 f = .opposed ↔ Opposed check_99ecb89ee271_50 f :=
  opposed_iff _ _
example : probes check_99ecb89ee271_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第二十四条（节选）　矛盾纠纷化解主体在受理矛盾纠纷时，应当依法向当事人告知矛盾纠纷化解的方式、途径、成本和风险。
阶段义务
-/
def check_5c30ecbae853_24 : Clause := .duty "矛盾纠纷化解主体在受理矛盾纠纷时" "" "依法向当事人告知矛盾纠纷化解的方式、途径、成本和风险"
theorem rule_5c30ecbae853_24 (f : Key → Fact) :
    evaluate check_5c30ecbae853_24 f = .opposed ↔ Opposed check_5c30ecbae853_24 f :=
  opposed_iff _ _
example : probes check_5c30ecbae853_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第二十五条（节选）　建设项目论证时，建设单位应当查询占地范围内矿产资源分布和矿业权设置情况。
阶段义务
-/
def check_7d8b127ab40a_25 : Clause := .duty "建设项目论证时" "建设单位" "查询占地范围内矿产资源分布和矿业权设置情况"
theorem rule_7d8b127ab40a_25 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_25 f = .opposed ↔ Opposed check_7d8b127ab40a_25 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十九条（节选）　勘测工作结束后，应当向委托人提交客观真实的勘测报告及有关资料。
阶段义务
-/
def check_7d8b127ab40a_49 : Clause := .duty "勘测工作结束后" "" "向委托人提交客观真实的勘测报告及有关资料"
theorem rule_7d8b127ab40a_49 (f : Key → Fact) :
    evaluate check_7d8b127ab40a_49 f = .opposed ↔ Opposed check_7d8b127ab40a_49 f :=
  opposed_iff _ _
example : probes check_7d8b127ab40a_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十条（节选）　未经信用主体书面授权，任何单位和个人不得查询信用主体非公开的社会信用信息。
批准或同意等前提
-/
def check_12718b360098_20 : Clause := .ban "未经信用主体书面授权" "任何单位和个人" "查询信用主体非公开的社会信用信息"
theorem rule_12718b360098_20 (f : Key → Fact) :
    evaluate check_12718b360098_20 f = .opposed ↔ Opposed check_12718b360098_20 f :=
  opposed_iff _ _
example : probes check_12718b360098_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十八条（节选）　失信信息公示期限届满后，发展改革部门、公共信用信息提供单位、市场信用信息提供单位应当屏蔽并不再提供查询服务。
阶段义务
-/
def check_12718b360098_38 : Clause := .duty "失信信息公示期限届满后" "发展改革部门、公共信用信息提供单位、市场信用信息提供单位" "屏蔽并不再提供查询服务"
theorem rule_12718b360098_38 (f : Key → Fact) :
    evaluate check_12718b360098_38 f = .opposed ↔ Opposed check_12718b360098_38 f :=
  opposed_iff _ _
example : probes check_12718b360098_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十八条（节选）　科学技术人员被选派到企业、农村服务期间，原单位应当保留其岗位、职务和工资。
阶段义务
-/
def check_48c96caf5639_28 : Clause := .duty "科学技术人员被选派到企业、农村服务期间" "原单位" "保留其岗位、职务和工资"
theorem rule_48c96caf5639_28 (f : Key → Fact) :
    evaluate check_48c96caf5639_28 f = .opposed ↔ Opposed check_48c96caf5639_28 f :=
  opposed_iff _ _
example : probes check_48c96caf5639_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十四条（节选）　红十字会在处分捐赠物资时，应当尊重捐赠者的意愿。
阶段义务
-/
def check_3f23b75b7416_14 : Clause := .duty "红十字会在处分捐赠物资时" "" "尊重捐赠者的意愿"
theorem rule_3f23b75b7416_14 (f : Key → Fact) :
    evaluate check_3f23b75b7416_14 f = .opposed ↔ Opposed check_3f23b75b7416_14 f :=
  opposed_iff _ _
example : probes check_3f23b75b7416_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十六条（节选）　自然资源、生态环境、文化和旅游（文物）等部门在组织编制国土空间规划以及环境保护、文化旅游发展等专项规划时，应当体现红色资源保护传承利用的要求。
阶段义务
-/
def check_de3c6091d0b1_16 : Clause := .duty "自然资源、生态环境、文化和旅游（文物）等部门在组织编制国土空间规划以及环境保护、文化旅游发展等专项规划时" "" "体现红色资源保护传承利用的要求"
theorem rule_de3c6091d0b1_16 (f : Key → Fact) :
    evaluate check_de3c6091d0b1_16 f = .opposed ↔ Opposed check_de3c6091d0b1_16 f :=
  opposed_iff _ _
example : probes check_de3c6091d0b1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十四条（节选）　统计资料依法公布前，任何单位和个人不得泄露和公开使用。
阶段禁止
-/
def check_5cb2b48239ab_24 : Clause := .ban "统计资料依法公布前" "任何单位和个人" "泄露和公开使用"
theorem rule_5cb2b48239ab_24 (f : Key → Fact) :
    evaluate check_5cb2b48239ab_24 f = .opposed ↔ Opposed check_5cb2b48239ab_24 f :=
  opposed_iff _ _
example : probes check_5cb2b48239ab_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e3cf54ea6
原文节选
第九条（节选）　老年节期间，有关国家机关、社会团体、企业事业单位和其他组织应当开展形式多样的敬老、养老、助老活动。
阶段义务
-/
def check_cf0eaed83d48_9 : Clause := .duty "老年节期间" "有关国家机关、社会团体、企业事业单位和其他组织" "开展形式多样的敬老、养老、助老活动"
theorem rule_cf0eaed83d48_9 (f : Key → Fact) :
    evaluate check_cf0eaed83d48_9 f = .opposed ↔ Opposed check_cf0eaed83d48_9 f :=
  opposed_iff _ _
example : probes check_cf0eaed83d48_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四十七条（节选）　自然灾害应急处置期间，灾害发生地县级以上人民政府应当采取有效措施及时组织做好应急救助工作。
阶段义务
-/
def check_46c6e8b741f1_47 : Clause := .duty "自然灾害应急处置期间" "灾害发生地县级以上人民政府" "采取有效措施及时组织做好应急救助工作"
theorem rule_46c6e8b741f1_47 (f : Key → Fact) :
    evaluate check_46c6e8b741f1_47 f = .opposed ↔ Opposed check_46c6e8b741f1_47 f :=
  opposed_iff _ _
example : probes check_46c6e8b741f1_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十条（节选）　赤水河流域县级以上人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当包含赤水河流域保护工作情况。
阶段义务
-/
def check_346715be7abf_10 : Clause := .duty "赤水河流域县级以上人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时" "" "包含赤水河流域保护工作情况"
theorem rule_346715be7abf_10 (f : Key → Fact) :
    evaluate check_346715be7abf_10 f = .opposed ↔ Opposed check_346715be7abf_10 f :=
  opposed_iff _ _
example : probes check_346715be7abf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十二条（节选）　出租车、单位交通车在临时停靠站临时停车上下乘客后，应当立即驶离。
阶段义务
-/
def check_38af5d638033_22 : Clause := .duty "出租车、单位交通车在临时停靠站临时停车上下乘客后" "" "立即驶离"
theorem rule_38af5d638033_22 (f : Key → Fact) :
    evaluate check_38af5d638033_22 f = .opposed ↔ Opposed check_38af5d638033_22 f :=
  opposed_iff _ _
example : probes check_38af5d638033_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十三条（节选）　机动车在高等级公路上遇前方交通堵塞无法正常行驶时，不得占用最左侧车道或者对向车道。
阶段禁止
-/
def check_38af5d638033_43 : Clause := .ban "机动车在高等级公路上遇前方交通堵塞无法正常行驶时" "" "占用最左侧车道或者对向车道"
theorem rule_38af5d638033_43 (f : Key → Fact) :
    evaluate check_38af5d638033_43 f = .opposed ↔ Opposed check_38af5d638033_43 f :=
  opposed_iff _ _
example : probes check_38af5d638033_43 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十三条（节选）　省邮政管理部门在审查快递业务经营许可申请时，应当征求同级国家安全机关等部门的意见。
阶段义务
-/
def check_9f258ebe6e1e_33 : Clause := .duty "省邮政管理部门在审查快递业务经营许可申请时" "" "征求同级国家安全机关等部门的意见"
theorem rule_9f258ebe6e1e_33 (f : Key → Fact) :
    evaluate check_9f258ebe6e1e_33 f = .opposed ↔ Opposed check_9f258ebe6e1e_33 f :=
  opposed_iff _ _
example : probes check_9f258ebe6e1e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十二条（节选）　防汛期间，各级防汛指挥机构的办事机构和有防汛任务的单位必须坚持24小时值班。
阶段义务
-/
def check_a817a50ad380_22 : Clause := .duty "防汛期间" "各级防汛指挥机构的办事机构和有防汛任务的单位" "坚持24小时值班"
theorem rule_a817a50ad380_22 (f : Key → Fact) :
    evaluate check_a817a50ad380_22 f = .opposed ↔ Opposed check_a817a50ad380_22 f :=
  opposed_iff _ _
example : probes check_a817a50ad380_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二十一条（节选）　县级以上人民代表大会举行会议期间，应当保证审查预算报告及草案的时间。
阶段义务
-/
def check_143ab9313683_21 : Clause := .duty "县级以上人民代表大会举行会议期间" "" "保证审查预算报告及草案的时间"
theorem rule_143ab9313683_21 (f : Key → Fact) :
    evaluate check_143ab9313683_21 f = .opposed ↔ Opposed check_143ab9313683_21 f :=
  opposed_iff _ _
example : probes check_143ab9313683_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十一条（节选）　未经批准，本级人民政府不得调整预算。
批准或同意等前提
-/
def check_143ab9313683_31 : Clause := .ban "未经批准" "本级人民政府" "调整预算"
theorem rule_143ab9313683_31 (f : Key → Fact) :
    evaluate check_143ab9313683_31 f = .opposed ↔ Opposed check_143ab9313683_31 f :=
  opposed_iff _ _
example : probes check_143ab9313683_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会在批准本级决算前，应当听取本级人民政府提出的同期本级预算执行及其他财政收支情况的审计工作报告。
阶段义务
-/
def check_143ab9313683_39 : Clause := .duty "县级以上人民代表大会常务委员会在批准本级决算前" "" "听取本级人民政府提出的同期本级预算执行及其他财政收支情况的审计工作报告"
theorem rule_143ab9313683_39 (f : Key → Fact) :
    evaluate check_143ab9313683_39 f = .opposed ↔ Opposed check_143ab9313683_39 f :=
  opposed_iff _ _
example : probes check_143ab9313683_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第九条（节选）　风景名胜区经批准公布后，应当按照国家有关规定编制风景名胜区规划。
阶段义务
-/
def check_5398ec2875e1_9 : Clause := .duty "风景名胜区经批准公布后" "" "按照国家有关规定编制风景名胜区规划"
theorem rule_5398ec2875e1_9 (f : Key → Fact) :
    evaluate check_5398ec2875e1_9 f = .opposed ↔ Opposed check_5398ec2875e1_9 f :=
  opposed_iff _ _
example : probes check_5398ec2875e1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
