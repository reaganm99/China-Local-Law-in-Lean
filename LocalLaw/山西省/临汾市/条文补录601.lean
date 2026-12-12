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

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十条（节选）　代表要求在大会全体会议上发言的，应当在会前向大会秘书处报告；
分句条件义务
-/
def check_b6a7b4277352_60 : Branch := ⟨.d, "代表要求在大会全体会议上发言的", "", "在会前向大会秘书处报告", ""⟩
theorem rule_b6a7b4277352_60 (e) :
    evaluate check_b6a7b4277352_60 e = .opposed ↔ Violated check_b6a7b4277352_60 e :=
  conflict_iff _ _
example : tests check_b6a7b4277352_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十条（节选）　市、县（市、区）人民政府在新建、改建和扩建公园、绿地、广场等公共场所时，应当根据国家有关规定，配套建设健身步道、健身路径、篮球场、足球场等公共体育设施。
分句条件义务
-/
def check_b331c9de7f92_10 : Branch := ⟨.d, "市、县（市、区）人民政府在新建、改建和扩建公园、绿地、广场等公共场所时", "", "根据国家有关规定，配套建设健身步道、健身路径、篮球场、足球场等公共体育设施", ""⟩
theorem rule_b331c9de7f92_10 (e) :
    evaluate check_b331c9de7f92_10 e = .opposed ↔ Violated check_b331c9de7f92_10 e :=
  conflict_iff _ _
example : tests check_b331c9de7f92_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十一条（节选）　新建、改建、扩建居民住宅区的，建设单位应当按照国家规定配套建设相应的体育设施，并与主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_b331c9de7f92_11 : Branch := ⟨.dd, "新建、改建、扩建居民住宅区的", "建设单位", "按照国家规定配套建设相应的体育设施", "与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_b331c9de7f92_11 (e) :
    evaluate check_b331c9de7f92_11 e = .opposed ↔ Violated check_b331c9de7f92_11 e :=
  conflict_iff _ _
example : tests check_b331c9de7f92_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第四十五条（节选）　户外广告设施设置单位和广告制作人、受益人对破损、污浊、腐蚀、陈旧或者图案、文字显示不全的，应当及时整修、清洗、更换或重设；
分句条件义务
-/
def check_d2161f2e7789_45 : Branch := ⟨.d, "户外广告设施设置单位和广告制作人、受益人对破损、污浊、腐蚀、陈旧或者图案、文字显示不全的", "", "及时整修、清洗、更换或重设", ""⟩
theorem rule_d2161f2e7789_45 (e) :
    evaluate check_d2161f2e7789_45 e = .opposed ↔ Violated check_d2161f2e7789_45 e :=
  conflict_iff _ _
example : tests check_d2161f2e7789_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第十三条（节选）　无宅基地的村民申请建房规划许可和宅基地的，乡（镇）人民政府应当依法将《农村宅基地批准书》与《乡村建设规划许可证》合并办理，同时发放。
分句条件义务
-/
def check_78ea5423b7fe_13 : Branch := ⟨.d, "无宅基地的村民申请建房规划许可和宅基地的", "乡（镇）人民政府", "依法将《农村宅基地批准书》与《乡村建设规划许可证》合并办理，同时发放", ""⟩
theorem rule_78ea5423b7fe_13 (e) :
    evaluate check_78ea5423b7fe_13 e = .opposed ↔ Violated check_78ea5423b7fe_13 e :=
  conflict_iff _ _
example : tests check_78ea5423b7fe_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第十五条（节选）　确需在上述区域建房的，应当符合实用性村庄规划和防灾减灾规定。
分句条件义务
-/
def check_78ea5423b7fe_15 : Branch := ⟨.d, "确需在上述区域建房的", "", "符合实用性村庄规划和防灾减灾规定", ""⟩
theorem rule_78ea5423b7fe_15 (e) :
    evaluate check_78ea5423b7fe_15 e = .opposed ↔ Violated check_78ea5423b7fe_15 e :=
  conflict_iff _ _
example : tests check_78ea5423b7fe_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第九条（节选）　市、县（市、区）人民政府水行政主管部门在制定水资源开发、利用规划和调度水资源时，应当在满足河道径流量的前提下，维持国家湿地公园内河流的合理流量和湖泊的合理水位。
分句条件义务
-/
def check_0cf21354c052_9 : Branch := ⟨.d, "市、县（市、区）人民政府水行政主管部门在制定水资源开发、利用规划和调度水资源时", "", "在满足河道径流量的前提下，维持国家湿地公园内河流的合理流量和湖泊的合理水位", ""⟩
theorem rule_0cf21354c052_9 (e) :
    evaluate check_0cf21354c052_9 e = .opposed ↔ Violated check_0cf21354c052_9 e :=
  conflict_iff _ _
example : tests check_0cf21354c052_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_832ca0ef4d41_20 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_832ca0ef4d41_20 (e) :
    evaluate check_832ca0ef4d41_20 e = .opposed ↔ Violated check_832ca0ef4d41_20 e :=
  conflict_iff _ _
example : tests check_832ca0ef4d41_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十八条（节选）　不列入会议议程的，应当向提案人说明，并向常务委员会报告。
条件下的两项义务
-/
def check_832ca0ef4d41_38 : Branch := ⟨.dd, "不列入会议议程的", "", "向提案人说明", "向常务委员会报告"⟩
theorem rule_832ca0ef4d41_38 (e) :
    evaluate check_832ca0ef4d41_38 e = .opposed ↔ Violated check_832ca0ef4d41_38 e :=
  conflict_iff _ _
example : tests check_832ca0ef4d41_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十一条（节选）　专门委员会审议或者常务委员会有关工作机构研究法规案时，应当召开全体会议；
分句条件义务
-/
def check_832ca0ef4d41_51 : Branch := ⟨.d, "专门委员会审议或者常务委员会有关工作机构研究法规案时", "", "召开全体会议", ""⟩
theorem rule_832ca0ef4d41_51 (e) :
    evaluate check_832ca0ef4d41_51 e = .opposed ↔ Violated check_832ca0ef4d41_51 e :=
  conflict_iff _ _
example : tests check_832ca0ef4d41_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十九条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_832ca0ef4d41_59 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_832ca0ef4d41_59 (e) :
    evaluate check_832ca0ef4d41_59 e = .opposed ↔ Violated check_832ca0ef4d41_59 e :=
  conflict_iff _ _
example : tests check_832ca0ef4d41_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十七条（节选）　从事犬只诊疗活动的，应当办理动物诊疗许可证，并做好诊疗活动中的卫生安全防护、消毒、隔离和诊疗废弃物处置等工作。
条件下的两项义务
-/
def check_35e55a0b33be_17 : Branch := ⟨.dd, "从事犬只诊疗活动的", "", "办理动物诊疗许可证", "做好诊疗活动中的卫生安全防护、消毒、隔离和诊疗废弃物处置等工作"⟩
theorem rule_35e55a0b33be_17 (e) :
    evaluate check_35e55a0b33be_17 e = .opposed ↔ Violated check_35e55a0b33be_17 e :=
  conflict_iff _ _
example : tests check_35e55a0b33be_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第十四条（节选）　大气污染防治设施因维修、故障等原因不能正常使用或者采取的其他防治措施不能有效防止和控制污染的，排污单位应当采取限产停产等措施，并立即报告生态环境主管部门。
条件下的两项义务
-/
def check_d442be7e0010_14 : Branch := ⟨.dd, "大气污染防治设施因维修、故障等原因不能正常使用或者采取的其他防治措施不能有效防止和控制污染的", "排污单位", "采取限产停产等措施", "立即报告生态环境主管部门"⟩
theorem rule_d442be7e0010_14 (e) :
    evaluate check_d442be7e0010_14 e = .opposed ↔ Violated check_d442be7e0010_14 e :=
  conflict_iff _ _
example : tests check_d442be7e0010_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第十八条（节选）　公民应当尊师重教，不得以任何方式干扰教育教学秩序。
义务与禁止
-/
def check_f2d790909ac1_18 : Branch := ⟨.db, "", "公民", "尊师重教", "以任何方式干扰教育教学秩序"⟩
theorem rule_f2d790909ac1_18 (e) :
    evaluate check_f2d790909ac1_18 e = .opposed ↔ Violated check_f2d790909ac1_18 e :=
  conflict_iff _ _
example : tests check_f2d790909ac1_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第二十条（节选）　公民应当崇尚和关爱、尊重英雄、烈士、军人及其家属，不得以任何形式侮辱英雄、烈士和军人及其家属。
义务与禁止
-/
def check_f2d790909ac1_20 : Branch := ⟨.db, "", "公民", "崇尚和关爱、尊重英雄、烈士、军人及其家属", "以任何形式侮辱英雄、烈士和军人及其家属"⟩
theorem rule_f2d790909ac1_20 (e) :
    evaluate check_f2d790909ac1_20 e = .opposed ↔ Violated check_f2d790909ac1_20 e :=
  conflict_iff _ _
example : tests check_f2d790909ac1_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十三条（节选）　旅游资源保护和开发专项规划经批准后，不得擅自变更；
分句条件禁止
-/
def check_02a3183be6c9_13 : Branch := ⟨.b, "旅游资源保护和开发专项规划经批准后", "", "擅自变更", ""⟩
theorem rule_02a3183be6c9_13 (e) :
    evaluate check_02a3183be6c9_13 e = .opposed ↔ Violated check_02a3183be6c9_13 e :=
  conflict_iff _ _
example : tests check_02a3183be6c9_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第十七条（节选）　提交的证明、凭证不齐全的，应当一次性告知需要补充的材料。
分句条件义务
-/
def check_b2dfcd624314_17 : Branch := ⟨.d, "提交的证明、凭证不齐全的", "", "一次性告知需要补充的材料", ""⟩
theorem rule_b2dfcd624314_17 (e) :
    evaluate check_b2dfcd624314_17 e = .opposed ↔ Violated check_b2dfcd624314_17 e :=
  conflict_iff _ _
example : tests check_b2dfcd624314_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第二十八条（节选）　在未设定停车地点停车的，不得占用盲道、人行道，不得妨碍其他车辆和行人的通行。
条件下的两项禁止
-/
def check_b2dfcd624314_28 : Branch := ⟨.bb, "在未设定停车地点停车的", "", "占用盲道、人行道", "妨碍其他车辆和行人的通行"⟩
theorem rule_b2dfcd624314_28 (e) :
    evaluate check_b2dfcd624314_28 e = .opposed ↔ Violated check_b2dfcd624314_28 e :=
  conflict_iff _ _
example : tests check_b2dfcd624314_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
