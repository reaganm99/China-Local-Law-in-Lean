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

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第十六条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_0250b44c6cf1_16 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_0250b44c6cf1_16 (e) :
    evaluate check_0250b44c6cf1_16 e = .opposed ↔ Violated check_0250b44c6cf1_16 e :=
  conflict_iff _ _
example : tests check_0250b44c6cf1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第二十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_0250b44c6cf1_27 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_0250b44c6cf1_27 (e) :
    evaluate check_0250b44c6cf1_27 e = .opposed ↔ Violated check_0250b44c6cf1_27 e :=
  conflict_iff _ _
example : tests check_0250b44c6cf1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十二条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_4e29d5ce8ad7_42 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_4e29d5ce8ad7_42 (e) :
    evaluate check_4e29d5ce8ad7_42 e = .opposed ↔ Violated check_4e29d5ce8ad7_42 e :=
  conflict_iff _ _
example : tests check_4e29d5ce8ad7_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第二十三条（节选）　临时占用期满后，建设单位应当在一个月内恢复绿地，并承担三年养护责任。
条件下的两项义务
-/
def check_3b4c1bf9b062_23 : Branch := ⟨.dd, "临时占用期满后", "建设单位", "在一个月内恢复绿地", "承担三年养护责任"⟩
theorem rule_3b4c1bf9b062_23 (e) :
    evaluate check_3b4c1bf9b062_23 e = .opposed ↔ Violated check_3b4c1bf9b062_23 e :=
  conflict_iff _ _
example : tests check_3b4c1bf9b062_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第十条（节选）　确需变更的，应当按照原审批程序报批。
分句条件义务
-/
def check_233a3a071395_10 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报批", ""⟩
theorem rule_233a3a071395_10 (e) :
    evaluate check_233a3a071395_10 e = .opposed ↔ Violated check_233a3a071395_10 e :=
  conflict_iff _ _
example : tests check_233a3a071395_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第十二条（节选）　在编制两湖保护规划时，应当通过论证会、听证会等形式，广泛征求有关单位、专家和公众的意见。
分句条件义务
-/
def check_2eef9ef52d6b_12 : Branch := ⟨.d, "在编制两湖保护规划时", "", "通过论证会、听证会等形式，广泛征求有关单位、专家和公众的意见", ""⟩
theorem rule_2eef9ef52d6b_12 (e) :
    evaluate check_2eef9ef52d6b_12 e = .opposed ↔ Violated check_2eef9ef52d6b_12 e :=
  conflict_iff _ _
example : tests check_2eef9ef52d6b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第十三条（节选）　确需变更的，应当按照原批准程序报批。
分句条件义务
-/
def check_2eef9ef52d6b_13 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序报批", ""⟩
theorem rule_2eef9ef52d6b_13 (e) :
    evaluate check_2eef9ef52d6b_13 e = .opposed ↔ Violated check_2eef9ef52d6b_13 e :=
  conflict_iff _ _
example : tests check_2eef9ef52d6b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第十七条（节选）　未经依法批准，不得擅自截水或者取水。
分句条件禁止
-/
def check_2eef9ef52d6b_17 : Branch := ⟨.b, "未经依法批准", "", "擅自截水或者取水", ""⟩
theorem rule_2eef9ef52d6b_17 (e) :
    evaluate check_2eef9ef52d6b_17 e = .opposed ↔ Violated check_2eef9ef52d6b_17 e :=
  conflict_iff _ _
example : tests check_2eef9ef52d6b_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第二十九条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_2eef9ef52d6b_29 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_2eef9ef52d6b_29 (e) :
    evaluate check_2eef9ef52d6b_29 e = .opposed ↔ Violated check_2eef9ef52d6b_29 e :=
  conflict_iff _ _
example : tests check_2eef9ef52d6b_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第十一条（节选）　采用集体讨论形式的，应当于会议召开十五日前通知全体业主，同时告知物业项目所在地嘎查村民委员会、社区居民委员会。
分句条件义务
-/
def check_2220f4bfd8f0_11 : Branch := ⟨.d, "采用集体讨论形式的", "", "于会议召开十五日前通知全体业主，同时告知物业项目所在地嘎查村民委员会、社区居民委员会", ""⟩
theorem rule_2220f4bfd8f0_11 (e) :
    evaluate check_2220f4bfd8f0_11 e = .opposed ↔ Violated check_2220f4bfd8f0_11 e :=
  conflict_iff _ _
example : tests check_2220f4bfd8f0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十二条（节选）　申请、举荐见义勇为行为的，应当自行为发生之日起六个月内提出；
分句条件义务
-/
def check_9905b1f4c055_12 : Branch := ⟨.d, "申请、举荐见义勇为行为的", "", "自行为发生之日起六个月内提出", ""⟩
theorem rule_9905b1f4c055_12 (e) :
    evaluate check_9905b1f4c055_12 e = .opposed ↔ Violated check_9905b1f4c055_12 e :=
  conflict_iff _ _
example : tests check_9905b1f4c055_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十三条（节选）　旗县级人民政府公安机关确认为见义勇为行为的，应当出具见义勇为行为确认书；
分句条件义务
-/
def check_9905b1f4c055_13 : Branch := ⟨.d, "旗县级人民政府公安机关确认为见义勇为行为的", "", "出具见义勇为行为确认书", ""⟩
theorem rule_9905b1f4c055_13 (e) :
    evaluate check_9905b1f4c055_13 e = .opposed ↔ Violated check_9905b1f4c055_13 e :=
  conflict_iff _ _
example : tests check_9905b1f4c055_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第十九条（节选）　符合烈士条件的，应当追认为烈士；
分句条件义务
-/
def check_9905b1f4c055_19 : Branch := ⟨.d, "符合烈士条件的", "", "追认为烈士", ""⟩
theorem rule_9905b1f4c055_19 (e) :
    evaluate check_9905b1f4c055_19 e = .opposed ↔ Violated check_9905b1f4c055_19 e :=
  conflict_iff _ _
example : tests check_9905b1f4c055_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
