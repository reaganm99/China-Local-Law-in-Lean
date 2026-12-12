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

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第十五条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_41f2a22450c3_15 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_41f2a22450c3_15 (e) :
    evaluate check_41f2a22450c3_15 e = .opposed ↔ Violated check_41f2a22450c3_15 e :=
  conflict_iff _ _
example : tests check_41f2a22450c3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_41f2a22450c3_26 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_41f2a22450c3_26 (e) :
    evaluate check_41f2a22450c3_26 e = .opposed ↔ Violated check_41f2a22450c3_26 e :=
  conflict_iff _ _
example : tests check_41f2a22450c3_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第十八条（节选）　物业买受人不接收房屋无正当理由的，应当自建设单位通知其办理交付手续的期限届满之日起，按照商品房买卖合同的约定交纳物业服务费。
分句条件义务
-/
def check_c3302dcfc62a_18 : Branch := ⟨.d, "物业买受人不接收房屋无正当理由的", "", "自建设单位通知其办理交付手续的期限届满之日起，按照商品房买卖合同的约定交纳物业服务费", ""⟩
theorem rule_c3302dcfc62a_18 (e) :
    evaluate check_c3302dcfc62a_18 e = .opposed ↔ Violated check_c3302dcfc62a_18 e :=
  conflict_iff _ _
example : tests check_c3302dcfc62a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第二十七条（节选）　物业服务人不得向业主强行推荐装修企业和材料以及吊装人，不得以限制购买水电费和停用门禁卡及电梯的方式催收物业服务费。
两项禁止
-/
def check_c3302dcfc62a_27 : Branch := ⟨.bb, "", "物业服务人", "向业主强行推荐装修企业和材料以及吊装人", "以限制购买水电费和停用门禁卡及电梯的方式催收物业服务费"⟩
theorem rule_c3302dcfc62a_27 (e) :
    evaluate check_c3302dcfc62a_27 e = .opposed ↔ Violated check_c3302dcfc62a_27 e :=
  conflict_iff _ _
example : tests check_c3302dcfc62a_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三十八条（节选）　用于出售的，应当优先出售给本物业管理区域内的业主；
分句条件义务
-/
def check_c3302dcfc62a_38 : Branch := ⟨.d, "用于出售的", "", "优先出售给本物业管理区域内的业主", ""⟩
theorem rule_c3302dcfc62a_38 (e) :
    evaluate check_c3302dcfc62a_38 e = .opposed ↔ Violated check_c3302dcfc62a_38 e :=
  conflict_iff _ _
example : tests check_c3302dcfc62a_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第四十一条（节选）　建设单位在组织竣工验收时，应当通知供水、供电、供热、供气等有关专业经营单位参加；
分句条件义务
-/
def check_c3302dcfc62a_41 : Branch := ⟨.d, "建设单位在组织竣工验收时", "", "通知供水、供电、供热、供气等有关专业经营单位参加", ""⟩
theorem rule_c3302dcfc62a_41 (e) :
    evaluate check_c3302dcfc62a_41 e = .opposed ↔ Violated check_c3302dcfc62a_41 e :=
  conflict_iff _ _
example : tests check_c3302dcfc62a_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第十八条（节选）　逾期未办理的，原登记机关应当注销其养犬登记。
分句条件义务
-/
def check_5e5821c84c33_18 : Branch := ⟨.d, "逾期未办理的", "原登记机关", "注销其养犬登记", ""⟩
theorem rule_5e5821c84c33_18 (e) :
    evaluate check_5e5821c84c33_18 e = .opposed ↔ Violated check_5e5821c84c33_18 e :=
  conflict_iff _ _
example : tests check_5e5821c84c33_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十七条（节选）　停车泊位不足的，应当按照规划及时改建、扩建；
分句条件义务
-/
def check_86381279d0c8_17 : Branch := ⟨.d, "停车泊位不足的", "", "按照规划及时改建、扩建", ""⟩
theorem rule_86381279d0c8_17 (e) :
    evaluate check_86381279d0c8_17 e = .opposed ↔ Violated check_86381279d0c8_17 e :=
  conflict_iff _ _
example : tests check_86381279d0c8_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第二十五条（节选）　已经开工建设的，应当立即停止施工。
分句条件义务
-/
def check_f521d3dd0251_25 : Branch := ⟨.d, "已经开工建设的", "", "立即停止施工", ""⟩
theorem rule_f521d3dd0251_25 (e) :
    evaluate check_f521d3dd0251_25 e = .opposed ↔ Violated check_f521d3dd0251_25 e :=
  conflict_iff _ _
example : tests check_f521d3dd0251_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十一条（节选）　确需调整或者修改的，应当按照原审批程序办理，并重新向社会公布。
条件下的两项义务
-/
def check_c28a15f0abe8_11 : Branch := ⟨.dd, "确需调整或者修改的", "", "按照原审批程序办理", "重新向社会公布"⟩
theorem rule_c28a15f0abe8_11 (e) :
    evaluate check_c28a15f0abe8_11 e = .opposed ↔ Violated check_c28a15f0abe8_11 e :=
  conflict_iff _ _
example : tests check_c28a15f0abe8_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
