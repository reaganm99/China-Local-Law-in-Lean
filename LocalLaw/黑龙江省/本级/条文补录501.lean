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

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第六条（节选）　未经原审批机关批准，任何单位和个人不得对规划进行修改或者调整。
批准或同意等前提
-/
def check_c8471662bcb3_6 : Clause := .ban "未经原审批机关批准" "任何单位和个人" "对规划进行修改或者调整"
theorem rule_c8471662bcb3_6 (f : Key → Fact) :
    evaluate check_c8471662bcb3_6 f = .opposed ↔ Opposed check_c8471662bcb3_6 f :=
  opposed_iff _ _
example : probes check_c8471662bcb3_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第六条（节选）　专门委员会组成人员依法履行职务时，常务委员会机关、组成人员所在单位应当给予必要的保障。
阶段义务
-/
def check_0637f9d1bc83_6 : Clause := .duty "专门委员会组成人员依法履行职务时" "常务委员会机关、组成人员所在单位" "给予必要的保障"
theorem rule_0637f9d1bc83_6 (f : Key → Fact) :
    evaluate check_0637f9d1bc83_6 f = .opposed ↔ Opposed check_0637f9d1bc83_6 f :=
  opposed_iff _ _
example : probes check_0637f9d1bc83_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十条（节选）　主任委员因故不能出席时，应当委托副主任委员主持。
阶段义务
-/
def check_0637f9d1bc83_30 : Clause := .duty "主任委员因故不能出席时" "" "委托副主任委员主持"
theorem rule_0637f9d1bc83_30 (f : Key → Fact) :
    evaluate check_0637f9d1bc83_30 f = .opposed ↔ Opposed check_0637f9d1bc83_30 f :=
  opposed_iff _ _
example : probes check_0637f9d1bc83_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十八条（节选）　常务委员会会议审议法规案时，常务委员会组成人员应当围绕法规案提出审议意见。
阶段义务
-/
def check_56ec4f7d4708_58 : Clause := .duty "常务委员会会议审议法规案时" "常务委员会组成人员" "围绕法规案提出审议意见"
theorem rule_56ec4f7d4708_58 (f : Key → Fact) :
    evaluate check_56ec4f7d4708_58 f = .opposed ↔ Opposed check_56ec4f7d4708_58 f :=
  opposed_iff _ _
example : probes check_56ec4f7d4708_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十条（节选）　自治县的自治条例和单行条例草案提交人民代表大会审议前，应当征求省人民代表大会民族侨务外事委员会和常务委员会法制工作机构的意见。
阶段义务
-/
def check_56ec4f7d4708_80 : Clause := .duty "自治县的自治条例和单行条例草案提交人民代表大会审议前" "" "征求省人民代表大会民族侨务外事委员会和常务委员会法制工作机构的意见"
theorem rule_56ec4f7d4708_80 (f : Key → Fact) :
    evaluate check_56ec4f7d4708_80 f = .opposed ↔ Opposed check_56ec4f7d4708_80 f :=
  opposed_iff _ _
example : probes check_56ec4f7d4708_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第六条（节选）　新一届省人民政府领导人员依法选举产生后，应当在两个月内提请省人大常委会任命秘书长、厅长、委员会主任等省人民政府组成人员。
阶段义务
-/
def check_95416d903dba_6 : Clause := .duty "新一届省人民政府领导人员依法选举产生后" "" "在两个月内提请省人大常委会任命秘书长、厅长、委员会主任等省人民政府组成人员"
theorem rule_95416d903dba_6 (f : Key → Fact) :
    evaluate check_95416d903dba_6 f = .opposed ↔ Opposed check_95416d903dba_6 f :=
  opposed_iff _ _
example : probes check_95416d903dba_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第九条（节选）　地区人大工委召开会议后，应当向省人大常委会报告会议的相关情况。
阶段义务
-/
def check_4327833460a0_9 : Clause := .duty "地区人大工委召开会议后" "" "向省人大常委会报告会议的相关情况"
theorem rule_4327833460a0_9 (f : Key → Fact) :
    evaluate check_4327833460a0_9 f = .opposed ↔ Opposed check_4327833460a0_9 f :=
  opposed_iff _ _
example : probes check_4327833460a0_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085
原文节选
第十二条（节选）　地区行政公署在决定重大事项时，应当听取地区人大工委的意见。
阶段义务
-/
def check_4327833460a0_12 : Clause := .duty "地区行政公署在决定重大事项时" "" "听取地区人大工委的意见"
theorem rule_4327833460a0_12 (f : Key → Fact) :
    evaluate check_4327833460a0_12 f = .opposed ↔ Opposed check_4327833460a0_12 f :=
  opposed_iff _ _
example : probes check_4327833460a0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第十条（节选）　未经业主大会同意，物业服务人不得改变物业服务用房的用途。
批准或同意等前提
-/
def check_e2ed5c52b1e0_10 : Clause := .ban "未经业主大会同意" "物业服务人" "改变物业服务用房的用途"
theorem rule_e2ed5c52b1e0_10 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_10 f = .opposed ↔ Opposed check_e2ed5c52b1e0_10 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第十一条（节选）　国土空间规划行政主管部门在核发建设工程规划许可证时，应当在附图中注明物业办公用房、业主委员会办公用房的具体位置和面积。
阶段义务
-/
def check_e2ed5c52b1e0_11 : Clause := .duty "国土空间规划行政主管部门在核发建设工程规划许可证时" "" "在附图中注明物业办公用房、业主委员会办公用房的具体位置和面积"
theorem rule_e2ed5c52b1e0_11 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_11 f = .opposed ↔ Opposed check_e2ed5c52b1e0_11 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十六条（节选）　物业服务人发现由其他单位负责管理的物业共用部位、共用设施设备存在安全隐患时，应当及时通知相关管理单位。
阶段义务
-/
def check_e2ed5c52b1e0_46 : Clause := .duty "物业服务人发现由其他单位负责管理的物业共用部位、共用设施设备存在安全隐患时" "" "及时通知相关管理单位"
theorem rule_e2ed5c52b1e0_46 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_46 f = .opposed ↔ Opposed check_e2ed5c52b1e0_46 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第三十七条（节选）　辅警离职时，应当交回配发的证件、服装和标识。
阶段义务
-/
def check_1c05df9149d2_37 : Clause := .duty "辅警离职时" "" "交回配发的证件、服装和标识"
theorem rule_1c05df9149d2_37 (f : Key → Fact) :
    evaluate check_1c05df9149d2_37 f = .opposed ↔ Opposed check_1c05df9149d2_37 f :=
  opposed_iff _ _
example : probes check_1c05df9149d2_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四十七条（节选）　公安机关赔偿损失后，应当责令有故意或者重大过失的辅警依法承担部分或者全部赔偿费用。
阶段义务
-/
def check_1c05df9149d2_47 : Clause := .duty "公安机关赔偿损失后" "" "责令有故意或者重大过失的辅警依法承担部分或者全部赔偿费用"
theorem rule_1c05df9149d2_47 (f : Key → Fact) :
    evaluate check_1c05df9149d2_47 f = .opposed ↔ Opposed check_1c05df9149d2_47 f :=
  opposed_iff _ _
example : probes check_1c05df9149d2_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十六条（节选）　未经批准，不得擅自提高或降低工程造价定额。
批准或同意等前提
-/
def check_847340ced319_16 : Clause := .ban "未经批准" "" "擅自提高或降低工程造价定额"
theorem rule_847340ced319_16 (f : Key → Fact) :
    evaluate check_847340ced319_16 f = .opposed ↔ Opposed check_847340ced319_16 f :=
  opposed_iff _ _
example : probes check_847340ced319_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第二十七条（节选）　单位在考核经济目标、兑现奖惩、任免所属单位和内设机构负责人时，应当将内部审计机构或者人员的有关审计结论作为重要依据。
阶段义务
-/
def check_b8a8b0246b34_27 : Clause := .duty "单位在考核经济目标、兑现奖惩、任免所属单位和内设机构负责人时" "" "将内部审计机构或者人员的有关审计结论作为重要依据"
theorem rule_b8a8b0246b34_27 (f : Key → Fact) :
    evaluate check_b8a8b0246b34_27 f = .opposed ↔ Opposed check_b8a8b0246b34_27 f :=
  opposed_iff _ _
example : probes check_b8a8b0246b34_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第八条（节选）　村道规划编制和修改在报送批准前，应当经村民会议或者村民代表会议讨论通过。
阶段义务
-/
def check_9f51e910a6a9_8 : Clause := .duty "村道规划编制和修改在报送批准前" "" "经村民会议或者村民代表会议讨论通过"
theorem rule_9f51e910a6a9_8 (f : Key → Fact) :
    evaluate check_9f51e910a6a9_8 f = .opposed ↔ Opposed check_9f51e910a6a9_8 f :=
  opposed_iff _ _
example : probes check_9f51e910a6a9_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十五条（节选）　因自然灾害或者其他突发事件致使农村公路中断或者严重损坏时，县级和乡（镇）人民政府应当及时组织修复。
阶段义务
-/
def check_9f51e910a6a9_25 : Clause := .duty "因自然灾害或者其他突发事件致使农村公路中断或者严重损坏时" "县级和乡（镇）人民政府" "及时组织修复"
theorem rule_9f51e910a6a9_25 (f : Key → Fact) :
    evaluate check_9f51e910a6a9_25 f = .opposed ↔ Opposed check_9f51e910a6a9_25 f :=
  opposed_iff _ _
example : probes check_9f51e910a6a9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十二条（节选）　农村集体经济组织名称、住所、法定代表人等原登记事项发生变更时，应当及时向登记部门申请变更登记。
阶段义务
-/
def check_dfdb2f762c2a_22 : Clause := .duty "农村集体经济组织名称、住所、法定代表人等原登记事项发生变更时" "" "及时向登记部门申请变更登记"
theorem rule_dfdb2f762c2a_22 (f : Key → Fact) :
    evaluate check_dfdb2f762c2a_22 f = .opposed ↔ Opposed check_dfdb2f762c2a_22 f :=
  opposed_iff _ _
example : probes check_dfdb2f762c2a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第十九条（节选）　重大动物疫情发生后，疫情发生地县级人民政府应当组织农业农村、卫生健康、公安、市场监督管理等部门开展溯源调查和追踪调查等流行病学调查。
阶段义务
-/
def check_d327951cded6_19 : Clause := .duty "重大动物疫情发生后" "疫情发生地县级人民政府" "组织农业农村、卫生健康、公安、市场监督管理等部门开展溯源调查和追踪调查等流行病学调查"
theorem rule_d327951cded6_19 (f : Key → Fact) :
    evaluate check_d327951cded6_19 f = .opposed ↔ Opposed check_d327951cded6_19 f :=
  opposed_iff _ _
example : probes check_d327951cded6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第九条（节选）　在城镇就业的普通初、高中毕业生初次就业前，应当参加职业培训或者职业教育。
阶段义务
-/
def check_84da2867285b_9 : Clause := .duty "在城镇就业的普通初、高中毕业生初次就业前" "" "参加职业培训或者职业教育"
theorem rule_84da2867285b_9 (f : Key → Fact) :
    evaluate check_84da2867285b_9 f = .opposed ↔ Opposed check_84da2867285b_9 f :=
  opposed_iff _ _
example : probes check_84da2867285b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第十五条（节选）　用人单位委托职业中介机构招用人员时，应当出示本单位证明材料、营业执照（副本）或者其他法人登记文件、招用人员简章和经办人身份证件。
阶段义务
-/
def check_84da2867285b_15 : Clause := .duty "用人单位委托职业中介机构招用人员时" "" "出示本单位证明材料、营业执照（副本）或者其他法人登记文件、招用人员简章和经办人身份证件"
theorem rule_84da2867285b_15 (f : Key → Fact) :
    evaluate check_84da2867285b_15 f = .opposed ↔ Opposed check_84da2867285b_15 f :=
  opposed_iff _ _
example : probes check_84da2867285b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十条（节选）　历史建筑保护规划依法批准后，城市、县城乡规划主管部门应当及时公布。
阶段义务
-/
def check_6a7768162515_20 : Clause := .duty "历史建筑保护规划依法批准后" "城市、县城乡规划主管部门" "及时公布"
theorem rule_6a7768162515_20 (f : Key → Fact) :
    evaluate check_6a7768162515_20 f = .opposed ↔ Opposed check_6a7768162515_20 f :=
  opposed_iff _ _
example : probes check_6a7768162515_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十八条（节选）　经营者在销售商品时，不得违背购买者的意愿搭售商品或者附加对商品的价格、销售地域、经营对象和售后服务等方面不合理的限制条件。
阶段禁止
-/
def check_edfff2d48ad5_18 : Clause := .ban "经营者在销售商品时" "" "违背购买者的意愿搭售商品或者附加对商品的价格、销售地域、经营对象和售后服务等方面不合理的限制条件"
theorem rule_edfff2d48ad5_18 (f : Key → Fact) :
    evaluate check_edfff2d48ad5_18 f = .opposed ↔ Opposed check_edfff2d48ad5_18 f :=
  opposed_iff _ _
example : probes check_edfff2d48ad5_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十二条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果及时反馈审查要求、审查建议提起人。
阶段义务
-/
def check_f488c3c61add_22 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结果及时反馈审查要求、审查建议提起人"
theorem rule_f488c3c61add_22 (f : Key → Fact) :
    evaluate check_f488c3c61add_22 f = .opposed ↔ Opposed check_f488c3c61add_22 f :=
  opposed_iff _ _
example : probes check_f488c3c61add_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十二条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_84ad85b43a94_52 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_84ad85b43a94_52 (f : Key → Fact) :
    evaluate check_84ad85b43a94_52 f = .opposed ↔ Opposed check_84ad85b43a94_52 f :=
  opposed_iff _ _
example : probes check_84ad85b43a94_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第五十三条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_84ad85b43a94_53 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_84ad85b43a94_53 (f : Key → Fact) :
    evaluate check_84ad85b43a94_53 f = .opposed ↔ Opposed check_84ad85b43a94_53 f :=
  opposed_iff _ _
example : probes check_84ad85b43a94_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三十条（节选）　未经市、县人民政府批准，供热单位不得推迟供热或者提前停热。
批准或同意等前提
-/
def check_4e963ceef32e_30 : Clause := .ban "未经市、县人民政府批准" "供热单位" "推迟供热或者提前停热"
theorem rule_4e963ceef32e_30 (f : Key → Fact) :
    evaluate check_4e963ceef32e_30 f = .opposed ↔ Opposed check_4e963ceef32e_30 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五十四条（节选）　抢修结束后，应当立即将所占场地恢复原状。
阶段义务
-/
def check_4e963ceef32e_54 : Clause := .duty "抢修结束后" "" "立即将所占场地恢复原状"
theorem rule_4e963ceef32e_54 (f : Key → Fact) :
    evaluate check_4e963ceef32e_54 f = .opposed ↔ Opposed check_4e963ceef32e_54 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十条（节选）　开发企业在预售商品房时，应当向预购人出示商品房预售许可证明。
阶段义务
-/
def check_cd1a5c8936f2_20 : Clause := .duty "开发企业在预售商品房时" "" "向预购人出示商品房预售许可证明"
theorem rule_cd1a5c8936f2_20 (f : Key → Fact) :
    evaluate check_cd1a5c8936f2_20 f = .opposed ↔ Opposed check_cd1a5c8936f2_20 f :=
  opposed_iff _ _
example : probes check_cd1a5c8936f2_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十九条（节选）　有关主管部门在实施行政处罚时，应当按照《中华人民共和国行政处罚法》规定的程序执行。
阶段义务
-/
def check_cd1a5c8936f2_29 : Clause := .duty "有关主管部门在实施行政处罚时" "" "按照《中华人民共和国行政处罚法》规定的程序执行"
theorem rule_cd1a5c8936f2_29 (f : Key → Fact) :
    evaluate check_cd1a5c8936f2_29 f = .opposed ↔ Opposed check_cd1a5c8936f2_29 f :=
  opposed_iff _ _
example : probes check_cd1a5c8936f2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十条（节选）　灾害性降雪发生时，城市人民政府应当及时启动应急预案。
阶段义务
-/
def check_b7c3712e1ee0_10 : Clause := .duty "灾害性降雪发生时" "城市人民政府" "及时启动应急预案"
theorem rule_b7c3712e1ee0_10 (f : Key → Fact) :
    evaluate check_b7c3712e1ee0_10 f = .opposed ↔ Opposed check_b7c3712e1ee0_10 f :=
  opposed_iff _ _
example : probes check_b7c3712e1ee0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十七条（节选）　夜间实施清除冰雪作业时，作业单位应当设置必要的警示、反光标志。
阶段义务
-/
def check_b7c3712e1ee0_17 : Clause := .duty "夜间实施清除冰雪作业时" "作业单位" "设置必要的警示、反光标志"
theorem rule_b7c3712e1ee0_17 (f : Key → Fact) :
    evaluate check_b7c3712e1ee0_17 f = .opposed ↔ Opposed check_b7c3712e1ee0_17 f :=
  opposed_iff _ _
example : probes check_b7c3712e1ee0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十八条（节选）　清除冰雪作业时，不得损坏城市市政公用设施、树木、绿化带和景观带。
阶段禁止
-/
def check_b7c3712e1ee0_18 : Clause := .ban "清除冰雪作业时" "" "损坏城市市政公用设施、树木、绿化带和景观带"
theorem rule_b7c3712e1ee0_18 (f : Key → Fact) :
    evaluate check_b7c3712e1ee0_18 f = .opposed ↔ Opposed check_b7c3712e1ee0_18 f :=
  opposed_iff _ _
example : probes check_b7c3712e1ee0_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十六条（节选）　燃气安全事故隐患消除后，管道燃气经营企业应当在二十四小时内恢复供气。
阶段义务
-/
def check_0a5e361c8c30_36 : Clause := .duty "燃气安全事故隐患消除后" "管道燃气经营企业" "在二十四小时内恢复供气"
theorem rule_0a5e361c8c30_36 (f : Key → Fact) :
    evaluate check_0a5e361c8c30_36 f = .opposed ↔ Opposed check_0a5e361c8c30_36 f :=
  opposed_iff _ _
example : probes check_0a5e361c8c30_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十条（节选）　宗教团体、宗教院校、宗教活动场所依法办理注销手续后，应当去除原有的宗教设施和宗教标识。
阶段义务
-/
def check_38e54e2cbd06_30 : Clause := .duty "宗教团体、宗教院校、宗教活动场所依法办理注销手续后" "" "去除原有的宗教设施和宗教标识"
theorem rule_38e54e2cbd06_30 (f : Key → Fact) :
    evaluate check_38e54e2cbd06_30 f = .opposed ↔ Opposed check_38e54e2cbd06_30 f :=
  opposed_iff _ _
example : probes check_38e54e2cbd06_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第三十条（节选）　人民防空主管部门实施行政处罚时，应当按《中华人民共和国行政处罚法》的规定执行。
阶段义务
-/
def check_93bd5f27463b_30 : Clause := .duty "人民防空主管部门实施行政处罚时" "" "按《中华人民共和国行政处罚法》的规定执行"
theorem rule_93bd5f27463b_30 (f : Key → Fact) :
    evaluate check_93bd5f27463b_30 f = .opposed ↔ Opposed check_93bd5f27463b_30 f :=
  opposed_iff _ _
example : probes check_93bd5f27463b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第十八条（节选）　常务委员会分组会议听取和审议专项工作报告后，有关专门委员会或者常务委员会有关工作部门应当将常务委员会组成人员对专项工作报告的审议情况向常务委员会全体会议汇报。
阶段义务
-/
def check_4c1bc09cc0a7_18 : Clause := .duty "常务委员会分组会议听取和审议专项工作报告后" "有关专门委员会或者常务委员会有关工作部门" "将常务委员会组成人员对专项工作报告的审议情况向常务委员会全体会议汇报"
theorem rule_4c1bc09cc0a7_18 (f : Key → Fact) :
    evaluate check_4c1bc09cc0a7_18 f = .opposed ↔ Opposed check_4c1bc09cc0a7_18 f :=
  opposed_iff _ _
example : probes check_4c1bc09cc0a7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第二十四条（节选）　常务委员会举行会议审查决算草案和预算执行情况时，有关专门委员会应当提出关于决算草案和预算执行情况的审查报告。
阶段义务
-/
def check_4c1bc09cc0a7_24 : Clause := .duty "常务委员会举行会议审查决算草案和预算执行情况时" "有关专门委员会" "提出关于决算草案和预算执行情况的审查报告"
theorem rule_4c1bc09cc0a7_24 (f : Key → Fact) :
    evaluate check_4c1bc09cc0a7_24 f = .opposed ↔ Opposed check_4c1bc09cc0a7_24 f :=
  opposed_iff _ _
example : probes check_4c1bc09cc0a7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位及干部管理部门在选拔领导干部时，应当重视妇女联合会及其团体会员的推荐意见。
阶段义务
-/
def check_2e9ac0e0265f_9 : Clause := .duty "国家机关、社会团体、企业事业单位及干部管理部门在选拔领导干部时" "" "重视妇女联合会及其团体会员的推荐意见"
theorem rule_2e9ac0e0265f_9 (f : Key → Fact) :
    evaluate check_2e9ac0e0265f_9 f = .opposed ↔ Opposed check_2e9ac0e0265f_9 f :=
  opposed_iff _ _
example : probes check_2e9ac0e0265f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十六条（节选）　公安派出所、司法所、社区居民委员会和村民委员会等基层组织发现对妇女正在实施的家庭暴力行为时，应当予以制止、劝阻和调解、处理。
阶段义务
-/
def check_2e9ac0e0265f_36 : Clause := .duty "公安派出所、司法所、社区居民委员会和村民委员会等基层组织发现对妇女正在实施的家庭暴力行为时" "" "予以制止、劝阻和调解、处理"
theorem rule_2e9ac0e0265f_36 (f : Key → Fact) :
    evaluate check_2e9ac0e0265f_36 f = .opposed ↔ Opposed check_2e9ac0e0265f_36 f :=
  opposed_iff _ _
example : probes check_2e9ac0e0265f_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第二十四条（节选）　在民族自治地方的企业、事业单位招收人员时，应当优先招收当地少数民族公民。
阶段义务
-/
def check_4304734b002e_24 : Clause := .duty "在民族自治地方的企业、事业单位招收人员时" "" "优先招收当地少数民族公民"
theorem rule_4304734b002e_24 (f : Key → Fact) :
    evaluate check_4304734b002e_24 f = .opposed ↔ Opposed check_4304734b002e_24 f :=
  opposed_iff _ _
example : probes check_4304734b002e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第十一条（节选）　未经批准，任何组织或者个人不得迁移气象台站。
批准或同意等前提
-/
def check_7e0b5c96dda3_11 : Clause := .ban "未经批准" "任何组织或者个人" "迁移气象台站"
theorem rule_7e0b5c96dda3_11 (f : Key → Fact) :
    evaluate check_7e0b5c96dda3_11 f = .opposed ↔ Opposed check_7e0b5c96dda3_11 f :=
  opposed_iff _ _
example : probes check_7e0b5c96dda3_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十条（节选）　具有大气环境影响评价资格的单位进行工程建设项目大气环境影响评价时，应当使用符合国家气象技术标准的气象资料。
阶段义务
-/
def check_7e0b5c96dda3_20 : Clause := .duty "具有大气环境影响评价资格的单位进行工程建设项目大气环境影响评价时" "" "使用符合国家气象技术标准的气象资料"
theorem rule_7e0b5c96dda3_20 (f : Key → Fact) :
    evaluate check_7e0b5c96dda3_20 f = .opposed ↔ Opposed check_7e0b5c96dda3_20 f :=
  opposed_iff _ _
example : probes check_7e0b5c96dda3_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十六条（节选）　省水行政主管部门征求相关市、县人民政府意见后，应当划定地下水超采区和严重超采区。
阶段义务
-/
def check_abb45b412ec9_26 : Clause := .duty "省水行政主管部门征求相关市、县人民政府意见后" "" "划定地下水超采区和严重超采区"
theorem rule_abb45b412ec9_26 (f : Key → Fact) :
    evaluate check_abb45b412ec9_26 f = .opposed ↔ Opposed check_abb45b412ec9_26 f :=
  opposed_iff _ _
example : probes check_abb45b412ec9_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十五条（节选）　老年人患病住院期间，子女所在单位应当给予其陪护假。
阶段义务
-/
def check_fce799a30c2e_35 : Clause := .duty "老年人患病住院期间" "子女所在单位" "给予其陪护假"
theorem rule_fce799a30c2e_35 (f : Key → Fact) :
    evaluate check_fce799a30c2e_35 f = .opposed ↔ Opposed check_fce799a30c2e_35 f :=
  opposed_iff _ _
example : probes check_fce799a30c2e_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十三条（节选）　企业、实行企业化管理的事业单位、社会组织起草劳动合同文本时，应当听取本单位工会的意见。
阶段义务
-/
def check_d15cef4cd80c_13 : Clause := .duty "企业、实行企业化管理的事业单位、社会组织起草劳动合同文本时" "" "听取本单位工会的意见"
theorem rule_d15cef4cd80c_13 (f : Key → Fact) :
    evaluate check_d15cef4cd80c_13 f = .opposed ↔ Opposed check_d15cef4cd80c_13 f :=
  opposed_iff _ _
example : probes check_d15cef4cd80c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第十八条（节选）　用人单位发生职工因工伤亡事故或者其他严重危害职工健康问题依法报告有关部门时，应当同时报告地方总工会。
阶段义务
-/
def check_d15cef4cd80c_18 : Clause := .duty "用人单位发生职工因工伤亡事故或者其他严重危害职工健康问题依法报告有关部门时" "" "同时报告地方总工会"
theorem rule_d15cef4cd80c_18 (f : Key → Fact) :
    evaluate check_d15cef4cd80c_18 f = .opposed ↔ Opposed check_d15cef4cd80c_18 f :=
  opposed_iff _ _
example : probes check_d15cef4cd80c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十三条（节选）　工程质量监督机构调解建设工程质量纠纷时，应当坚持公平、公正、公开的原则。
阶段义务
-/
def check_751d72f078e2_33 : Clause := .duty "工程质量监督机构调解建设工程质量纠纷时" "" "坚持公平、公正、公开的原则"
theorem rule_751d72f078e2_33 (f : Key → Fact) :
    evaluate check_751d72f078e2_33 f = .opposed ↔ Opposed check_751d72f078e2_33 f :=
  opposed_iff _ _
example : probes check_751d72f078e2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十条（节选）　志愿服务组织安排志愿者参与抢险救灾、大型活动等可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_73d48fc7b4ed_30 : Clause := .duty "志愿服务组织安排志愿者参与抢险救灾、大型活动等可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_73d48fc7b4ed_30 (f : Key → Fact) :
    evaluate check_73d48fc7b4ed_30 f = .opposed ↔ Opposed check_73d48fc7b4ed_30 f :=
  opposed_iff _ _
example : probes check_73d48fc7b4ed_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第十六条（节选）　未经国务院及其财政部门、省人民政府及其财政部门批准，不得对政府非税收入实行分成或者调整分成比例。
批准或同意等前提
-/
def check_c6a58f4084db_16 : Clause := .ban "未经国务院及其财政部门、省人民政府及其财政部门批准" "" "对政府非税收入实行分成或者调整分成比例"
theorem rule_c6a58f4084db_16 (f : Key → Fact) :
    evaluate check_c6a58f4084db_16 f = .opposed ↔ Opposed check_c6a58f4084db_16 f :=
  opposed_iff _ _
example : probes check_c6a58f4084db_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第十五条（节选）　县级以上精神文明建设指导委员会办公室在每届文明单位申报前，应当公布文明单位测评体系、申报和评选要求、命名后的奖励标准以及奖励资金来源等事项。
阶段义务
-/
def check_199f3cada03f_15 : Clause := .duty "县级以上精神文明建设指导委员会办公室在每届文明单位申报前" "" "公布文明单位测评体系、申报和评选要求、命名后的奖励标准以及奖励资金来源等事项"
theorem rule_199f3cada03f_15 (f : Key → Fact) :
    evaluate check_199f3cada03f_15 f = .opposed ↔ Opposed check_199f3cada03f_15 f :=
  opposed_iff _ _
example : probes check_199f3cada03f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第三条（节选）　国家机关、社会组织和成年公民在处理与未成年人权益有关的事务时，应当依法保障未成年人的合法权益。
阶段义务
-/
def check_8e306630cda0_3 : Clause := .duty "国家机关、社会组织和成年公民在处理与未成年人权益有关的事务时" "" "依法保障未成年人的合法权益"
theorem rule_8e306630cda0_3 (f : Key → Fact) :
    evaluate check_8e306630cda0_3 f = .opposed ↔ Opposed check_8e306630cda0_3 f :=
  opposed_iff _ _
example : probes check_8e306630cda0_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十一条（节选）　残疾人联合会对残疾人权益保障情况进行检查时，应当书面记录检查的时间、地点、内容、发现的问题以及处理情况。
阶段义务
-/
def check_0c10d98d54c1_51 : Clause := .duty "残疾人联合会对残疾人权益保障情况进行检查时" "" "书面记录检查的时间、地点、内容、发现的问题以及处理情况"
theorem rule_0c10d98d54c1_51 (f : Key → Fact) :
    evaluate check_0c10d98d54c1_51 f = .opposed ↔ Opposed check_0c10d98d54c1_51 f :=
  opposed_iff _ _
example : probes check_0c10d98d54c1_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第三十条（节选）　城镇和有条件的乡村婴幼儿入托儿所、幼儿园前，应当到当地妇幼保健机构或者乡（镇）卫生院进行健康检查。
阶段义务
-/
def check_2faecfb8e650_30 : Clause := .duty "城镇和有条件的乡村婴幼儿入托儿所、幼儿园前" "" "到当地妇幼保健机构或者乡（镇）卫生院进行健康检查"
theorem rule_2faecfb8e650_30 (f : Key → Fact) :
    evaluate check_2faecfb8e650_30 f = .opposed ↔ Opposed check_2faecfb8e650_30 f :=
  opposed_iff _ _
example : probes check_2faecfb8e650_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第四十二条（节选）　公安机关在办理新生儿户籍登记时，应当依法查验并留存出生医学证明。
阶段义务
-/
def check_2faecfb8e650_42 : Clause := .duty "公安机关在办理新生儿户籍登记时" "" "依法查验并留存出生医学证明"
theorem rule_2faecfb8e650_42 (f : Key → Fact) :
    evaluate check_2faecfb8e650_42 f = .opposed ↔ Opposed check_2faecfb8e650_42 f :=
  opposed_iff _ _
example : probes check_2faecfb8e650_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第十二条（节选）　未经省以上教育或者人力资源和社会保障行政部门批准，不得冠以与省以上行政区域名称含义相同的字样。
批准或同意等前提
-/
def check_22f965fc617c_12 : Clause := .ban "未经省以上教育或者人力资源和社会保障行政部门批准" "" "冠以与省以上行政区域名称含义相同的字样"
theorem rule_22f965fc617c_12 (f : Key → Fact) :
    evaluate check_22f965fc617c_12 f = .opposed ↔ Opposed check_22f965fc617c_12 f :=
  opposed_iff _ _
example : probes check_22f965fc617c_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第四十六条（节选）　县级以上人民政府及其教育、人力资源和社会保障等行政部门在民办学校被吊销办学许可证或者因其他事由终止时，应当监督并协助民办学校妥善安置在校学生。
阶段义务
-/
def check_22f965fc617c_46 : Clause := .duty "县级以上人民政府及其教育、人力资源和社会保障等行政部门在民办学校被吊销办学许可证或者因其他事由终止时" "" "监督并协助民办学校妥善安置在校学生"
theorem rule_22f965fc617c_46 (f : Key → Fact) :
    evaluate check_22f965fc617c_46 f = .opposed ↔ Opposed check_22f965fc617c_46 f :=
  opposed_iff _ _
example : probes check_22f965fc617c_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十六条（节选）　乡镇人民政府、街道办事处、村民委员会、居民委员会接收灾害性天气警报和气象灾害预警信号后，应当及时向辖区内公众传播。
阶段义务
-/
def check_c50aadf5543a_16 : Clause := .duty "乡镇人民政府、街道办事处、村民委员会、居民委员会接收灾害性天气警报和气象灾害预警信号后" "" "及时向辖区内公众传播"
theorem rule_c50aadf5543a_16 (f : Key → Fact) :
    evaluate check_c50aadf5543a_16 f = .opposed ↔ Opposed check_c50aadf5543a_16 f :=
  opposed_iff _ _
example : probes check_c50aadf5543a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十八条（节选）　各有关部门在招聘、录用以普通话为工作用语的相关人员时，应当进行普通话水平测试。
阶段义务
-/
def check_eb04d6a5d824_28 : Clause := .duty "各有关部门在招聘、录用以普通话为工作用语的相关人员时" "" "进行普通话水平测试"
theorem rule_eb04d6a5d824_28 (f : Key → Fact) :
    evaluate check_eb04d6a5d824_28 f = .opposed ↔ Opposed check_eb04d6a5d824_28 f :=
  opposed_iff _ _
example : probes check_eb04d6a5d824_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十七条（节选）　人民法院、人民检察院、公安机关通知法律援助机构指派律师担任辩护人时，不得限制或者损害犯罪嫌疑人、被告人委托辩护人的权利。
阶段禁止
-/
def check_f3f7af0b30d0_17 : Clause := .ban "人民法院、人民检察院、公安机关通知法律援助机构指派律师担任辩护人时" "" "限制或者损害犯罪嫌疑人、被告人委托辩护人的权利"
theorem rule_f3f7af0b30d0_17 (f : Key → Fact) :
    evaluate check_f3f7af0b30d0_17 f = .opposed ↔ Opposed check_f3f7af0b30d0_17 f :=
  opposed_iff _ _
example : probes check_f3f7af0b30d0_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十四条（节选）　测绘人员进行测绘地理信息活动时，应当持有测绘作业证件。
阶段义务
-/
def check_e6885318f8d5_34 : Clause := .duty "测绘人员进行测绘地理信息活动时" "" "持有测绘作业证件"
theorem rule_e6885318f8d5_34 (f : Key → Fact) :
    evaluate check_e6885318f8d5_34 f = .opposed ↔ Opposed check_e6885318f8d5_34 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十二条（节选）　价格变动时，应当同时调整价签和结算系统。
阶段义务
-/
def check_5f56872ff003_22 : Clause := .duty "价格变动时" "" "同时调整价签和结算系统"
theorem rule_5f56872ff003_22 (f : Key → Fact) :
    evaluate check_5f56872ff003_22 f = .opposed ↔ Opposed check_5f56872ff003_22 f :=
  opposed_iff _ _
example : probes check_5f56872ff003_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第三十三条（节选）　未经消费者本人或者监护人同意，不得泄露消费者相关资料。
批准或同意等前提
-/
def check_5f56872ff003_33 : Clause := .ban "未经消费者本人或者监护人同意" "" "泄露消费者相关资料"
theorem rule_5f56872ff003_33 (f : Key → Fact) :
    evaluate check_5f56872ff003_33 f = .opposed ↔ Opposed check_5f56872ff003_33 f :=
  opposed_iff _ _
example : probes check_5f56872ff003_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第六十三条（节选）　消费者协会或者有关行政部门对消费者权益争议进行调解时，消费者应当提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系的证据。
阶段义务
-/
def check_5f56872ff003_63 : Clause := .duty "消费者协会或者有关行政部门对消费者权益争议进行调解时" "消费者" "提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系的证据"
theorem rule_5f56872ff003_63 (f : Key → Fact) :
    evaluate check_5f56872ff003_63 f = .opposed ↔ Opposed check_5f56872ff003_63 f :=
  opposed_iff _ _
example : probes check_5f56872ff003_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十八条（节选）　社会应急救援队伍参与应急救援行动时，应当服从统一调度指挥。
阶段义务
-/
def check_b3b514684164_38 : Clause := .duty "社会应急救援队伍参与应急救援行动时" "" "服从统一调度指挥"
theorem rule_b3b514684164_38 (f : Key → Fact) :
    evaluate check_b3b514684164_38 f = .opposed ↔ Opposed check_b3b514684164_38 f :=
  opposed_iff _ _
example : probes check_b3b514684164_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第四十三条（节选）　公众聚集场所在投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查。
阶段义务
-/
def check_b3b514684164_43 : Clause := .duty "公众聚集场所在投入使用、营业前" "建设单位或者使用单位" "依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查"
theorem rule_b3b514684164_43 (f : Key → Fact) :
    evaluate check_b3b514684164_43 f = .opposed ↔ Opposed check_b3b514684164_43 f :=
  opposed_iff _ _
example : probes check_b3b514684164_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第三十二条（节选）　架空或者地下油、气、水、电等管线需要与电信管线交叉穿越、平行建设时，应当符合国家规定的间隔距离。
阶段义务
-/
def check_dd381af9db56_32 : Clause := .duty "架空或者地下油、气、水、电等管线需要与电信管线交叉穿越、平行建设时" "" "符合国家规定的间隔距离"
theorem rule_dd381af9db56_32 (f : Key → Fact) :
    evaluate check_dd381af9db56_32 f = .opposed ↔ Opposed check_dd381af9db56_32 f :=
  opposed_iff _ _
example : probes check_dd381af9db56_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第四十二条（节选）　供电企业需要实施停电时，应当按照国家有关规定事先公告停电区域、停电线路、停电时间。
阶段义务
-/
def check_d706d33accc0_42 : Clause := .duty "供电企业需要实施停电时" "" "按照国家有关规定事先公告停电区域、停电线路、停电时间"
theorem rule_d706d33accc0_42 (f : Key → Fact) :
    evaluate check_d706d33accc0_42 f = .opposed ↔ Opposed check_d706d33accc0_42 f :=
  opposed_iff _ _
example : probes check_d706d33accc0_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第四条（节选）　未经权利人许可，不得将其知识产权用于商业用途。
批准或同意等前提
-/
def check_7035628d2f11_4 : Clause := .ban "未经权利人许可" "" "将其知识产权用于商业用途"
theorem rule_7035628d2f11_4 (f : Key → Fact) :
    evaluate check_7035628d2f11_4 f = .opposed ↔ Opposed check_7035628d2f11_4 f :=
  opposed_iff _ _
example : probes check_7035628d2f11_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十九条（节选）　县级以上人民政府地质矿产主管部门在审批发证后，应当逐级汇总向上一级地质矿产主管部门备案。
阶段义务
-/
def check_0ec45ceee83f_19 : Clause := .duty "县级以上人民政府地质矿产主管部门在审批发证后" "" "逐级汇总向上一级地质矿产主管部门备案"
theorem rule_0ec45ceee83f_19 (f : Key → Fact) :
    evaluate check_0ec45ceee83f_19 f = .opposed ↔ Opposed check_0ec45ceee83f_19 f :=
  opposed_iff _ _
example : probes check_0ec45ceee83f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第二十五条（节选）　地质矿产主管部门在颁发采矿许可证后，应当通知矿区范围所在地的有关县级人民政府。
阶段义务
-/
def check_0ec45ceee83f_25 : Clause := .duty "地质矿产主管部门在颁发采矿许可证后" "" "通知矿区范围所在地的有关县级人民政府"
theorem rule_0ec45ceee83f_25 (f : Key → Fact) :
    evaluate check_0ec45ceee83f_25 f = .opposed ↔ Opposed check_0ec45ceee83f_25 f :=
  opposed_iff _ _
example : probes check_0ec45ceee83f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第四十条（节选）　修复完成后，应当即时终止实施约束和惩戒措施。
阶段义务
-/
def check_2d20dc786b57_40 : Clause := .duty "修复完成后" "" "即时终止实施约束和惩戒措施"
theorem rule_2d20dc786b57_40 (f : Key → Fact) :
    evaluate check_2d20dc786b57_40 f = .opposed ↔ Opposed check_2d20dc786b57_40 f :=
  opposed_iff _ _
example : probes check_2d20dc786b57_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十三条（节选）　具备开放条件的省重大建设和技改项目完成后，应当提供向公众开放、通俗易懂的科普宣传模型和展示等。
阶段义务
-/
def check_5fb3084b58f7_33 : Clause := .duty "具备开放条件的省重大建设和技改项目完成后" "" "提供向公众开放、通俗易懂的科普宣传模型和展示等"
theorem rule_5fb3084b58f7_33 (f : Key → Fact) :
    evaluate check_5fb3084b58f7_33 f = .opposed ↔ Opposed check_5fb3084b58f7_33 f :=
  opposed_iff _ _
example : probes check_5fb3084b58f7_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十二条（节选）　县级以上人民政府有关部门在实施科学技术、人才等计划时，应当支持优秀青年科学技术人才主持开展科学技术研究开发活动。
阶段义务
-/
def check_93e5f2919bfa_42 : Clause := .duty "县级以上人民政府有关部门在实施科学技术、人才等计划时" "" "支持优秀青年科学技术人才主持开展科学技术研究开发活动"
theorem rule_93e5f2919bfa_42 (f : Key → Fact) :
    evaluate check_93e5f2919bfa_42 f = .opposed ↔ Opposed check_93e5f2919bfa_42 f :=
  opposed_iff _ _
example : probes check_93e5f2919bfa_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第十三条（节选）　金融机构在税务机关依法对纳税人、扣缴义务人实施开立账户情况查询、存款查询、冻结存款或者扣缴税款时，应当依法予以协助。
阶段义务
-/
def check_edb296c1ed6e_13 : Clause := .duty "金融机构在税务机关依法对纳税人、扣缴义务人实施开立账户情况查询、存款查询、冻结存款或者扣缴税款时" "" "依法予以协助"
theorem rule_edb296c1ed6e_13 (f : Key → Fact) :
    evaluate check_edb296c1ed6e_13 f = .opposed ↔ Opposed check_edb296c1ed6e_13 f :=
  opposed_iff _ _
example : probes check_edb296c1ed6e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十二条（节选）　老年人患病住院期间，子女所在单位应当给予其陪护假。
阶段义务
-/
def check_73a0691bbe17_12 : Clause := .duty "老年人患病住院期间" "子女所在单位" "给予其陪护假"
theorem rule_73a0691bbe17_12 (f : Key → Fact) :
    evaluate check_73a0691bbe17_12 f = .opposed ↔ Opposed check_73a0691bbe17_12 f :=
  opposed_iff _ _
example : probes check_73a0691bbe17_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十三条（节选）　老年人与子女或者其他亲属共同购买、建造房屋以及改建共有房屋时，应当优先满足老年人的住房需求。
阶段义务
-/
def check_73a0691bbe17_13 : Clause := .duty "老年人与子女或者其他亲属共同购买、建造房屋以及改建共有房屋时" "" "优先满足老年人的住房需求"
theorem rule_73a0691bbe17_13 (f : Key → Fact) :
    evaluate check_73a0691bbe17_13 f = .opposed ↔ Opposed check_73a0691bbe17_13 f :=
  opposed_iff _ _
example : probes check_73a0691bbe17_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十二条（节选）　县级以上农业农村行政主管部门会同同级有关行政主管部门编制黑土地保护利用专项规划时，应当将耕地保护利用作为重点内容。
阶段义务
-/
def check_cb770fcd9e39_12 : Clause := .duty "县级以上农业农村行政主管部门会同同级有关行政主管部门编制黑土地保护利用专项规划时" "" "将耕地保护利用作为重点内容"
theorem rule_cb770fcd9e39_12 (f : Key → Fact) :
    evaluate check_cb770fcd9e39_12 f = .opposed ↔ Opposed check_cb770fcd9e39_12 f :=
  opposed_iff _ _
example : probes check_cb770fcd9e39_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第十五条（节选）　行政执法机关及其行政执法人员在作出具体行政行为时，应当告知行政相对人有关的事实、法律依据以及相关的权利和义务。
阶段义务
-/
def check_ab04127999c6_15 : Clause := .duty "行政执法机关及其行政执法人员在作出具体行政行为时" "" "告知行政相对人有关的事实、法律依据以及相关的权利和义务"
theorem rule_ab04127999c6_15 (f : Key → Fact) :
    evaluate check_ab04127999c6_15 f = .opposed ↔ Opposed check_ab04127999c6_15 f :=
  opposed_iff _ _
example : probes check_ab04127999c6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十九条（节选）　机动车从道路两侧出入口驶入或者穿越道路时，应当让道路内行驶的车辆、行人先行。
阶段义务
-/
def check_d3f68cd1e21b_79 : Clause := .duty "机动车从道路两侧出入口驶入或者穿越道路时" "" "让道路内行驶的车辆、行人先行"
theorem rule_d3f68cd1e21b_79 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_79 f = .opposed ↔ Opposed check_d3f68cd1e21b_79 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十条（节选）　机动车在居民区、校园和单位内行驶时，不得超过限速标志、标线标明的速度。
阶段禁止
-/
def check_d3f68cd1e21b_80 : Clause := .ban "机动车在居民区、校园和单位内行驶时" "" "超过限速标志、标线标明的速度"
theorem rule_d3f68cd1e21b_80 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_80 f = .opposed ↔ Opposed check_d3f68cd1e21b_80 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_80 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第八十二条（节选）　机动车在夜间行驶时，应当开启前照灯、示廓灯和后位灯。
阶段义务
-/
def check_d3f68cd1e21b_82 : Clause := .duty "机动车在夜间行驶时" "" "开启前照灯、示廓灯和后位灯"
theorem rule_d3f68cd1e21b_82 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_82 f = .opposed ↔ Opposed check_d3f68cd1e21b_82 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_82 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十五条（节选）　遇有交通警察示意停车检查时，机动车驾驶人应当按照交通警察的指挥靠边停车接受检查。
阶段义务
-/
def check_d3f68cd1e21b_95 : Clause := .duty "遇有交通警察示意停车检查时" "机动车驾驶人" "按照交通警察的指挥靠边停车接受检查"
theorem rule_d3f68cd1e21b_95 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_95 f = .opposed ↔ Opposed check_d3f68cd1e21b_95 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_95 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第九十九条（节选）　在公安机关交通管理部门勘查交通事故现场后，高速公路管理机构和高速公路经营企业应当按照规定及时进行清理。
阶段义务
-/
def check_d3f68cd1e21b_99 : Clause := .duty "在公安机关交通管理部门勘查交通事故现场后" "高速公路管理机构和高速公路经营企业" "按照规定及时进行清理"
theorem rule_d3f68cd1e21b_99 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_99 f = .opposed ↔ Opposed check_d3f68cd1e21b_99 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_99 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零三条（节选）　工程救险车、救援车、清障车在执行救援、清障任务时，应当持续开启危险报警闪光灯。
阶段义务
-/
def check_d3f68cd1e21b_103 : Clause := .duty "工程救险车、救援车、清障车在执行救援、清障任务时" "" "持续开启危险报警闪光灯"
theorem rule_d3f68cd1e21b_103 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_103 f = .opposed ↔ Opposed check_d3f68cd1e21b_103 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_103 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百零七条（节选）　发生无人员伤亡、财产损失在机动车交通事故责任强制保险责任限额范围内的轻微交通事故后，驾驶人应当立即把车辆移至不阻碍其他车辆通行的位置或者立即报警。
阶段义务
-/
def check_d3f68cd1e21b_107 : Clause := .duty "发生无人员伤亡、财产损失在机动车交通事故责任强制保险责任限额范围内的轻微交通事故后" "驾驶人" "立即把车辆移至不阻碍其他车辆通行的位置或者立即报警"
theorem rule_d3f68cd1e21b_107 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_107 f = .opposed ↔ Opposed check_d3f68cd1e21b_107 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_107 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百二十一条（节选）　公安机关交通管理部门及其交通警察在查处交通违法行为时，应当以合法手段获得证据。
阶段义务
-/
def check_d3f68cd1e21b_121 : Clause := .duty "公安机关交通管理部门及其交通警察在查处交通违法行为时" "" "以合法手段获得证据"
theorem rule_d3f68cd1e21b_121 (f : Key → Fact) :
    evaluate check_d3f68cd1e21b_121 f = .opposed ↔ Opposed check_d3f68cd1e21b_121 f :=
  opposed_iff _ _
example : probes check_d3f68cd1e21b_121 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第四十七条（节选）　对危险货物运输车辆进行维修作业时，机动车维修经营者应当做好安全防护工作。
阶段义务
-/
def check_12453068b92d_47 : Clause := .duty "对危险货物运输车辆进行维修作业时" "机动车维修经营者" "做好安全防护工作"
theorem rule_12453068b92d_47 (f : Key → Fact) :
    evaluate check_12453068b92d_47 f = .opposed ↔ Opposed check_12453068b92d_47 f :=
  opposed_iff _ _
example : probes check_12453068b92d_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第八条（节选）　市、县人民政府在规划建设城市新区、独立工矿区、开发区、住宅区或者改建旧城区时，应当同时规划提供邮政普遍服务的邮政设施。
阶段义务
-/
def check_1189bf0ba1b8_8 : Clause := .duty "市、县人民政府在规划建设城市新区、独立工矿区、开发区、住宅区或者改建旧城区时" "" "同时规划提供邮政普遍服务的邮政设施"
theorem rule_1189bf0ba1b8_8 (f : Key → Fact) :
    evaluate check_1189bf0ba1b8_8 f = .opposed ↔ Opposed check_1189bf0ba1b8_8 f :=
  opposed_iff _ _
example : probes check_1189bf0ba1b8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十一条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_1189bf0ba1b8_31 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_1189bf0ba1b8_31 (f : Key → Fact) :
    evaluate check_1189bf0ba1b8_31 f = .opposed ↔ Opposed check_1189bf0ba1b8_31 f :=
  opposed_iff _ _
example : probes check_1189bf0ba1b8_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十四条（节选）　带有邮政专用标志的车辆在运递邮件时，公安机关交通管理部门应当依法给予不受限号等通行的便利。
阶段义务
-/
def check_1189bf0ba1b8_34 : Clause := .duty "带有邮政专用标志的车辆在运递邮件时" "公安机关交通管理部门" "依法给予不受限号等通行的便利"
theorem rule_1189bf0ba1b8_34 (f : Key → Fact) :
    evaluate check_1189bf0ba1b8_34 f = .opposed ↔ Opposed check_1189bf0ba1b8_34 f :=
  opposed_iff _ _
example : probes check_1189bf0ba1b8_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第八条（节选）　县级以上人民政府出台事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前，应当向本级人民代表大会常务委员会报告。
阶段义务
-/
def check_8cc466d56f62_8 : Clause := .duty "县级以上人民政府出台事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前" "" "向本级人民代表大会常务委员会报告"
theorem rule_8cc466d56f62_8 (f : Key → Fact) :
    evaluate check_8cc466d56f62_8 f = .opposed ↔ Opposed check_8cc466d56f62_8 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第十五条（节选）　县级以上人民代表大会财政经济委员会或者预算审查委员会进行初步审查时，应当邀请本级人大代表参加。
阶段义务
-/
def check_8cc466d56f62_15 : Clause := .duty "县级以上人民代表大会财政经济委员会或者预算审查委员会进行初步审查时" "" "邀请本级人大代表参加"
theorem rule_8cc466d56f62_15 (f : Key → Fact) :
    evaluate check_8cc466d56f62_15 f = .opposed ↔ Opposed check_8cc466d56f62_15 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第二十七条（节选）　县级以上人民代表大会及其常务委员会召开会议期间，预算审查监督工作机构应当为人大代表、人民代表大会常务委员会组成人员提供人大预算联网监督系统数据查询服务。
阶段义务
-/
def check_8cc466d56f62_27 : Clause := .duty "县级以上人民代表大会及其常务委员会召开会议期间" "预算审查监督工作机构" "为人大代表、人民代表大会常务委员会组成人员提供人大预算联网监督系统数据查询服务"
theorem rule_8cc466d56f62_27 (f : Key → Fact) :
    evaluate check_8cc466d56f62_27 f = .opposed ↔ Opposed check_8cc466d56f62_27 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三十九条（节选）　县级以上人民代表大会财政经济委员会或者预算审查委员会进行初步审查时，应当邀请本级人大代表参加。
阶段义务
-/
def check_8cc466d56f62_39 : Clause := .duty "县级以上人民代表大会财政经济委员会或者预算审查委员会进行初步审查时" "" "邀请本级人大代表参加"
theorem rule_8cc466d56f62_39 (f : Key → Fact) :
    evaluate check_8cc466d56f62_39 f = .opposed ↔ Opposed check_8cc466d56f62_39 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十四条（节选）　县级以上人民代表大会常务委员会审查和批准本级决算草案时，本级人民政府负责人或者受本级人民政府委托的审计机关负责人应当到会作关于上一年度预算执行和其他财政收支的审计工作报告。
阶段义务
-/
def check_8cc466d56f62_44 : Clause := .duty "县级以上人民代表大会常务委员会审查和批准本级决算草案时" "本级人民政府负责人或者受本级人民政府委托的审计机关负责人" "到会作关于上一年度预算执行和其他财政收支的审计工作报告"
theorem rule_8cc466d56f62_44 (f : Key → Fact) :
    evaluate check_8cc466d56f62_44 f = .opposed ↔ Opposed check_8cc466d56f62_44 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十五条（节选）　县级以上人民政府在本级人民代表大会常务委员会听取和审议审计工作报告后，应当及时部署审计查出问题的整改工作。
阶段义务
-/
def check_8cc466d56f62_45 : Clause := .duty "县级以上人民政府在本级人民代表大会常务委员会听取和审议审计工作报告后" "" "及时部署审计查出问题的整改工作"
theorem rule_8cc466d56f62_45 (f : Key → Fact) :
    evaluate check_8cc466d56f62_45 f = .opposed ↔ Opposed check_8cc466d56f62_45 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第五十条（节选）　县级以上人民政府审计机关在研究提出下一年度审计监督重点内容和重点项目时，应当征求本级人民代表大会常务委员会预算审查监督工作机构的意见。
阶段义务
-/
def check_8cc466d56f62_50 : Clause := .duty "县级以上人民政府审计机关在研究提出下一年度审计监督重点内容和重点项目时" "" "征求本级人民代表大会常务委员会预算审查监督工作机构的意见"
theorem rule_8cc466d56f62_50 (f : Key → Fact) :
    evaluate check_8cc466d56f62_50 f = .opposed ↔ Opposed check_8cc466d56f62_50 f :=
  opposed_iff _ _
example : probes check_8cc466d56f62_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第九十七条（节选）　食品安全义务监督员发现违法生产经营行为时，应当及时报告有关部门。
阶段义务
-/
def check_0060519ef94d_97 : Clause := .duty "食品安全义务监督员发现违法生产经营行为时" "" "及时报告有关部门"
theorem rule_0060519ef94d_97 (f : Key → Fact) :
    evaluate check_0060519ef94d_97 f = .opposed ↔ Opposed check_0060519ef94d_97 f :=
  opposed_iff _ _
example : probes check_0060519ef94d_97 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十八条（节选）　收费人员需要识别车辆收费类型时，车辆驾驶人应当出示相应的有效证件。
阶段义务
-/
def check_41a05fc83c29_18 : Clause := .duty "收费人员需要识别车辆收费类型时" "车辆驾驶人" "出示相应的有效证件"
theorem rule_41a05fc83c29_18 (f : Key → Fact) :
    evaluate check_41a05fc83c29_18 f = .opposed ↔ Opposed check_41a05fc83c29_18 f :=
  opposed_iff _ _
example : probes check_41a05fc83c29_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第二十六条（节选）　实施田长制、林长制和河湖长制时，应当明确和落实黑土地保护责任。
阶段义务
-/
def check_66727f392d76_26 : Clause := .duty "实施田长制、林长制和河湖长制时" "" "明确和落实黑土地保护责任"
theorem rule_66727f392d76_26 (f : Key → Fact) :
    evaluate check_66727f392d76_26 f = .opposed ↔ Opposed check_66727f392d76_26 f :=
  opposed_iff _ _
example : probes check_66727f392d76_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
