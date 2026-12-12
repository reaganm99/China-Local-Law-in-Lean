import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第八条（节选）　各级人民政府及有关部门应当严格规范行政权力，不得违法设定和实施行政许可。
义务与禁止
-/
def check_1135e221887c_8 : Branch := ⟨.db, "", "各级人民政府及有关部门", "严格规范行政权力", "违法设定和实施行政许可"⟩
theorem rule_1135e221887c_8 (e) :
    evaluate check_1135e221887c_8 e = .opposed ↔ Violated check_1135e221887c_8 e :=
  conflict_iff _ _
example : tests check_1135e221887c_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第二十条（节选）　常务委员会分组审议法规案时，应当全文宣读法规草案或法规草案修改稿；
分句条件义务
-/
def check_314279e63fed_20 : Branch := ⟨.d, "常务委员会分组审议法规案时", "", "全文宣读法规草案或法规草案修改稿", ""⟩
theorem rule_314279e63fed_20 (e) :
    evaluate check_314279e63fed_20 e = .opposed ↔ Violated check_314279e63fed_20 e :=
  conflict_iff _ _
example : tests check_314279e63fed_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十四条（节选）　发现有明显不良健康影响的，应当及时采取改进措施。
分句条件义务
-/
def check_7ec458a6a509_14 : Branch := ⟨.d, "发现有明显不良健康影响的", "", "及时采取改进措施", ""⟩
theorem rule_7ec458a6a509_14 (e) :
    evaluate check_7ec458a6a509_14 e = .opposed ↔ Violated check_7ec458a6a509_14 e :=
  conflict_iff _ _
example : tests check_7ec458a6a509_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第十六条（节选）　未经批准，不得在城市建筑物、构筑物和其他设施上悬挂、张贴宣传品等。
分句条件禁止
-/
def check_7a374cbff06e_16 : Branch := ⟨.b, "未经批准", "", "在城市建筑物、构筑物和其他设施上悬挂、张贴宣传品等", ""⟩
theorem rule_7a374cbff06e_16 (e) :
    evaluate check_7a374cbff06e_16 e = .opposed ↔ Violated check_7a374cbff06e_16 e :=
  conflict_iff _ _
example : tests check_7a374cbff06e_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十二条（节选）　拟作其他用途的，应当根据文物保护单位的级别，报核定公布该文物保护单位的人民政府批准。
分句条件义务
-/
def check_ca0e308ea003_22 : Branch := ⟨.d, "拟作其他用途的", "", "根据文物保护单位的级别，报核定公布该文物保护单位的人民政府批准", ""⟩
theorem rule_ca0e308ea003_22 (e) :
    evaluate check_ca0e308ea003_22 e = .opposed ↔ Violated check_ca0e308ea003_22 e :=
  conflict_iff _ _
example : tests check_ca0e308ea003_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十二条（节选）　国家机关、事业单位和社会组织专用停车场符合安全管理条件的，应当在非工作时间向社会开放限时停车服务，并公示相关信息。
条件下的两项义务
-/
def check_c77c1758e643_12 : Branch := ⟨.dd, "国家机关、事业单位和社会组织专用停车场符合安全管理条件的", "", "在非工作时间向社会开放限时停车服务", "公示相关信息"⟩
theorem rule_c77c1758e643_12 (e) :
    evaluate check_c77c1758e643_12 e = .opposed ↔ Violated check_c77c1758e643_12 e :=
  conflict_iff _ _
example : tests check_c77c1758e643_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第十三条（节选）　市、县气象主管机构所属的气象台站发布台风、暴雨、暴雪、强对流等重大灾害性天气橙色或者红色预警信号时，气象主管机构应当立即启动叫应机制，并将气象灾害预警信息直达有关责任人。
条件下的两项义务
-/
def check_b17968234f49_13 : Branch := ⟨.dd, "市、县气象主管机构所属的气象台站发布台风、暴雨、暴雪、强对流等重大灾害性天气橙色或者红色预警信号时", "气象主管机构", "立即启动叫应机制", "将气象灾害预警信息直达有关责任人"⟩
theorem rule_b17968234f49_13 (e) :
    evaluate check_b17968234f49_13 e = .opposed ↔ Violated check_b17968234f49_13 e :=
  conflict_iff _ _
example : tests check_b17968234f49_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十一条（节选）　建设工程验收合格后，建设单位应当将海绵设施以及相关资料移交运行维护责任主体；
分句条件义务
-/
def check_b3a2da714978_21 : Branch := ⟨.d, "建设工程验收合格后", "建设单位", "将海绵设施以及相关资料移交运行维护责任主体", ""⟩
theorem rule_b3a2da714978_21 (e) :
    evaluate check_b3a2da714978_21 e = .opposed ↔ Violated check_b3a2da714978_21 e :=
  conflict_iff _ _
example : tests check_b3a2da714978_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十七条（节选）　风景区管理机构不得从事营利性活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_0d0b2a2ed124_27 : Branch := ⟨.bb, "", "风景区管理机构", "从事营利性活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_0d0b2a2ed124_27 (e) :
    evaluate check_0d0b2a2ed124_27 e = .opposed ↔ Violated check_0d0b2a2ed124_27 e :=
  conflict_iff _ _
example : tests check_0d0b2a2ed124_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十条（节选）　涉及历史文化名城、名镇、名村、街区的，应当执行有关法律、法规的规定，并协调好物质文化遗产保护与非物质文化遗产保护的关系。
条件下的两项义务
-/
def check_db93bfc20414_20 : Branch := ⟨.dd, "涉及历史文化名城、名镇、名村、街区的", "", "执行有关法律、法规的规定", "协调好物质文化遗产保护与非物质文化遗产保护的关系"⟩
theorem rule_db93bfc20414_20 (e) :
    evaluate check_db93bfc20414_20 e = .opposed ↔ Violated check_db93bfc20414_20 e :=
  conflict_iff _ _
example : tests check_db93bfc20414_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第二十六条（节选）　发现保护措施未能有效实施的，应当及时处理。
分句条件义务
-/
def check_db93bfc20414_26 : Branch := ⟨.d, "发现保护措施未能有效实施的", "", "及时处理", ""⟩
theorem rule_db93bfc20414_26 (e) :
    evaluate check_db93bfc20414_26 e = .opposed ↔ Violated check_db93bfc20414_26 e :=
  conflict_iff _ _
example : tests check_db93bfc20414_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
