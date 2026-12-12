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

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十一条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_a498fa4a2b5b_11 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_a498fa4a2b5b_11 (e) :
    evaluate check_a498fa4a2b5b_11 e = .opposed ↔ Violated check_a498fa4a2b5b_11 e :=
  conflict_iff _ _
example : tests check_a498fa4a2b5b_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第十八条（节选）　责任人发生变更的，应当重新签订日常养护责任书。
分句条件义务
-/
def check_a498fa4a2b5b_18 : Branch := ⟨.d, "责任人发生变更的", "", "重新签订日常养护责任书", ""⟩
theorem rule_a498fa4a2b5b_18 (e) :
    evaluate check_a498fa4a2b5b_18 e = .opposed ↔ Violated check_a498fa4a2b5b_18 e :=
  conflict_iff _ _
example : tests check_a498fa4a2b5b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第三十条（节选）　移植后，县（市、区）古树名木行政主管部门应当及时更新古树名木档案、办理移植登记并变更日常养护责任人。
分句条件义务
-/
def check_a498fa4a2b5b_30 : Branch := ⟨.d, "移植后", "县（市、区）古树名木行政主管部门", "及时更新古树名木档案、办理移植登记并变更日常养护责任人", ""⟩
theorem rule_a498fa4a2b5b_30 (e) :
    evaluate check_a498fa4a2b5b_30 e = .opposed ↔ Violated check_a498fa4a2b5b_30 e :=
  conflict_iff _ _
example : tests check_a498fa4a2b5b_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第三十一条（节选）　法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的，起草单位应当依法采取听证会、论证会等形式，听取有关基层和群体代表、部门、人民团体、专家、市人民代表大会代表和社会有关方面的意见。
分句条件义务
-/
def check_3b295c1678ae_31 : Branch := ⟨.d, "法规案涉及行政许可、行政收费、行政处罚、行政强制等设定以及关系社会公众切身利益等内容的", "起草单位", "依法采取听证会、论证会等形式，听取有关基层和群体代表、部门、人民团体、专家、市人民代表大会代表和社会有关方面的意见", ""⟩
theorem rule_3b295c1678ae_31 (e) :
    evaluate check_3b295c1678ae_31 e = .opposed ↔ Violated check_3b295c1678ae_31 e :=
  conflict_iff _ _
example : tests check_3b295c1678ae_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第五十一条（节选）　提出法规案时，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
条件下的两项义务
-/
def check_3b295c1678ae_51 : Branch := ⟨.dd, "提出法规案时", "", "同时提出法规草案文本及其说明", "提供必要的参阅资料"⟩
theorem rule_3b295c1678ae_51 (e) :
    evaluate check_3b295c1678ae_51 e = .opposed ↔ Violated check_3b295c1678ae_51 e :=
  conflict_iff _ _
example : tests check_3b295c1678ae_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第二十四条（节选）　超过三个月仍不能开工建设的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_73e2ce57868f_24 : Branch := ⟨.d, "超过三个月仍不能开工建设的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_73e2ce57868f_24 (e) :
    evaluate check_73e2ce57868f_24 e = .opposed ↔ Violated check_73e2ce57868f_24 e :=
  conflict_iff _ _
example : tests check_73e2ce57868f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第二十一条（节选）　利用地下空间资源建设公共停车设施的，建设单位应当依法进行安全论证，并办理规划、土地、消防等审批手续。
条件下的两项义务
-/
def check_32af51031136_21 : Branch := ⟨.dd, "利用地下空间资源建设公共停车设施的", "建设单位", "依法进行安全论证", "办理规划、土地、消防等审批手续"⟩
theorem rule_32af51031136_21 (e) :
    evaluate check_32af51031136_21 e = .opposed ↔ Violated check_32af51031136_21 e :=
  conflict_iff _ _
example : tests check_32af51031136_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第十九条（节选）　新建物业出售前，建设单位应当通过招投标的方式选聘物业服务人进行前期物业管理，并签订前期物业服务合同。
条件下的两项义务
-/
def check_a9ee6ca36ba4_19 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "通过招投标的方式选聘物业服务人进行前期物业管理", "签订前期物业服务合同"⟩
theorem rule_a9ee6ca36ba4_19 (e) :
    evaluate check_a9ee6ca36ba4_19 e = .opposed ↔ Violated check_a9ee6ca36ba4_19 e :=
  conflict_iff _ _
example : tests check_a9ee6ca36ba4_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第二十六条（节选）　物业服务人应当自觉接受业主监督，不得向业主收取未经公示的费用。
义务与禁止
-/
def check_a9ee6ca36ba4_26 : Branch := ⟨.db, "", "物业服务人", "自觉接受业主监督", "向业主收取未经公示的费用"⟩
theorem rule_a9ee6ca36ba4_26 (e) :
    evaluate check_a9ee6ca36ba4_26 e = .opposed ↔ Violated check_a9ee6ca36ba4_26 e :=
  conflict_iff _ _
example : tests check_a9ee6ca36ba4_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第五条（节选）　每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告饮用水水源地环境保护情况，并向社会公开。
条件下的两项义务
-/
def check_a55d12502045_5 : Branch := ⟨.dd, "每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告饮用水水源地环境保护情况", "向社会公开"⟩
theorem rule_a55d12502045_5 (e) :
    evaluate check_a55d12502045_5 e = .opposed ↔ Violated check_a55d12502045_5 e :=
  conflict_iff _ _
example : tests check_a55d12502045_5 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第二十二条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和供水、卫生健康、水务等部门；
条件下的两项义务
-/
def check_a55d12502045_22 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和供水、卫生健康、水务等部门"⟩
theorem rule_a55d12502045_22 (e) :
    evaluate check_a55d12502045_22 e = .opposed ↔ Violated check_a55d12502045_22 e :=
  conflict_iff _ _
example : tests check_a55d12502045_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
