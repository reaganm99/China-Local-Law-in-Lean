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

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十六条（节选）　以出让方式供地的，配建的居民住宅小区幼儿园建设单位应当按照国有土地使用权出让合同约定，将其建设的幼儿园移交县（市、区）教育行政部门。
分句条件义务
-/
def check_0515e26b9ec8_26 : Branch := ⟨.d, "以出让方式供地的", "配建的居民住宅小区幼儿园建设单位", "按照国有土地使用权出让合同约定，将其建设的幼儿园移交县（市、区）教育行政部门", ""⟩
theorem rule_0515e26b9ec8_26 (e) :
    evaluate check_0515e26b9ec8_26 e = .opposed ↔ Violated check_0515e26b9ec8_26 e :=
  conflict_iff _ _
example : tests check_0515e26b9ec8_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第九条（节选）　确需在上述区域建房的，应当符合村庄规划和防灾减灾规定。
分句条件义务
-/
def check_866070201625_9 : Branch := ⟨.d, "确需在上述区域建房的", "", "符合村庄规划和防灾减灾规定", ""⟩
theorem rule_866070201625_9 (e) :
    evaluate check_866070201625_9 e = .opposed ↔ Violated check_866070201625_9 e :=
  conflict_iff _ _
example : tests check_866070201625_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第十六条（节选）　建房人以及有关单位和个人应当配合监督检查，不得拒绝或者阻碍。
义务与禁止
-/
def check_866070201625_16 : Branch := ⟨.db, "", "建房人以及有关单位和个人", "配合监督检查", "拒绝或者阻碍"⟩
theorem rule_866070201625_16 (e) :
    evaluate check_866070201625_16 e = .opposed ↔ Violated check_866070201625_16 e :=
  conflict_iff _ _
example : tests check_866070201625_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十一条（节选）　不列入会议议程的，应当向提案人说明，并向常务委员会报告。
条件下的两项义务
-/
def check_f3155e3327e6_31 : Branch := ⟨.dd, "不列入会议议程的", "", "向提案人说明", "向常务委员会报告"⟩
theorem rule_f3155e3327e6_31 (e) :
    evaluate check_f3155e3327e6_31 e = .opposed ↔ Violated check_f3155e3327e6_31 e :=
  conflict_iff _ _
example : tests check_f3155e3327e6_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十四条（节选）　专门委员会审议或者常务委员会工作机构研究法规案时，应当召开全体会议；
分句条件义务
-/
def check_f3155e3327e6_44 : Branch := ⟨.d, "专门委员会审议或者常务委员会工作机构研究法规案时", "", "召开全体会议", ""⟩
theorem rule_f3155e3327e6_44 (e) :
    evaluate check_f3155e3327e6_44 e = .opposed ↔ Violated check_f3155e3327e6_44 e :=
  conflict_iff _ _
example : tests check_f3155e3327e6_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十二条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_f3155e3327e6_52 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_f3155e3327e6_52 (e) :
    evaluate check_f3155e3327e6_52 e = .opposed ↔ Violated check_f3155e3327e6_52 e :=
  conflict_iff _ _
example : tests check_f3155e3327e6_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第七条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_68e3f826fcbd_7 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_68e3f826fcbd_7 (e) :
    evaluate check_68e3f826fcbd_7 e = .opposed ↔ Violated check_68e3f826fcbd_7 e :=
  conflict_iff _ _
example : tests check_68e3f826fcbd_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十八条（节选）　未经批准的，不得开工建设。
分句条件禁止
-/
def check_833689853cc3_18 : Branch := ⟨.b, "未经批准的", "", "开工建设", ""⟩
theorem rule_833689853cc3_18 (e) :
    evaluate check_833689853cc3_18 e = .opposed ↔ Violated check_833689853cc3_18 e :=
  conflict_iff _ _
example : tests check_833689853cc3_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第十九条（节选）　露天装卸作业的，应当采取洒水、喷淋等降尘抑尘措施；
分句条件义务
-/
def check_8ae9c336785c_19 : Branch := ⟨.d, "露天装卸作业的", "", "采取洒水、喷淋等降尘抑尘措施", ""⟩
theorem rule_8ae9c336785c_19 (e) :
    evaluate check_8ae9c336785c_19 e = .opposed ↔ Violated check_8ae9c336785c_19 e :=
  conflict_iff _ _
example : tests check_8ae9c336785c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第二十四条（节选）　有关部门接到举报的，应当及时处理并对举报人的相关信息保密；
分句条件义务
-/
def check_8ae9c336785c_24 : Branch := ⟨.d, "有关部门接到举报的", "", "及时处理并对举报人的相关信息保密", ""⟩
theorem rule_8ae9c336785c_24 (e) :
    evaluate check_8ae9c336785c_24 e = .opposed ↔ Violated check_8ae9c336785c_24 e :=
  conflict_iff _ _
example : tests check_8ae9c336785c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第十二条（节选）　遇有警车、消防车、救护车、工程救险车等执行紧急任务时，应当主动让行；
分句条件义务
-/
def check_57b87593fd10_12 : Branch := ⟨.d, "遇有警车、消防车、救护车、工程救险车等执行紧急任务时", "", "主动让行", ""⟩
theorem rule_57b87593fd10_12 (e) :
    evaluate check_57b87593fd10_12 e = .opposed ↔ Violated check_57b87593fd10_12 e :=
  conflict_iff _ _
example : tests check_57b87593fd10_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第十条（节选）　市、县（市、区）人民政府规划和自然资源主管部门供应建设用地时，应当明确海绵城市建设内容和指标要求，并纳入规划用地条件。
条件下的两项义务
-/
def check_f015a54d8ddb_10 : Branch := ⟨.dd, "市、县（市、区）人民政府规划和自然资源主管部门供应建设用地时", "", "明确海绵城市建设内容和指标要求", "纳入规划用地条件"⟩
theorem rule_f015a54d8ddb_10 (e) :
    evaluate check_f015a54d8ddb_10 e = .opposed ↔ Violated check_f015a54d8ddb_10 e :=
  conflict_iff _ _
example : tests check_f015a54d8ddb_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第九条（节选）　市、县（市、区）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告燃煤污染防治情况，并向社会公开。
条件下的两项义务
-/
def check_dd849316cd96_9 : Branch := ⟨.dd, "市、县（市、区）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告燃煤污染防治情况", "向社会公开"⟩
theorem rule_dd849316cd96_9 (e) :
    evaluate check_dd849316cd96_9 e = .opposed ↔ Violated check_dd849316cd96_9 e :=
  conflict_iff _ _
example : tests check_dd849316cd96_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第十条（节选）　生态环境主管部门和其他负有燃煤污染防治监督管理职责的部门接到举报的，应当及时处理并对举报人的相关信息予以保密；
分句条件义务
-/
def check_dd849316cd96_10 : Branch := ⟨.d, "生态环境主管部门和其他负有燃煤污染防治监督管理职责的部门接到举报的", "", "及时处理并对举报人的相关信息予以保密", ""⟩
theorem rule_dd849316cd96_10 (e) :
    evaluate check_dd849316cd96_10 e = .opposed ↔ Violated check_dd849316cd96_10 e :=
  conflict_iff _ _
example : tests check_dd849316cd96_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第十八条（节选）　电梯使用单位变更的，原使用单位应当按照规定向新的电梯使用单位移交完整的电梯安全技术档案；
分句条件义务
-/
def check_8d97717d95e4_18 : Branch := ⟨.d, "电梯使用单位变更的", "原使用单位", "按照规定向新的电梯使用单位移交完整的电梯安全技术档案", ""⟩
theorem rule_8d97717d95e4_18 (e) :
    evaluate check_8d97717d95e4_18 e = .opposed ↔ Violated check_8d97717d95e4_18 e :=
  conflict_iff _ _
example : tests check_8d97717d95e4_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
