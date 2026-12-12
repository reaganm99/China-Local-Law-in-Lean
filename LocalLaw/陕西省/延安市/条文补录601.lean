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

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第二十一条（节选）　任何单位和个人不得对农村集体聚餐食品安全事故隐瞒、谎报、缓报，不得隐匿、伪造、毁灭有关证据。
两项禁止
-/
def check_0cfe4cb3aca7_21 : Branch := ⟨.bb, "", "任何单位和个人", "对农村集体聚餐食品安全事故隐瞒、谎报、缓报", "隐匿、伪造、毁灭有关证据"⟩
theorem rule_0cfe4cb3aca7_21 (e) :
    evaluate check_0cfe4cb3aca7_21 e = .opposed ↔ Violated check_0cfe4cb3aca7_21 e :=
  conflict_iff _ _
example : tests check_0cfe4cb3aca7_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十五条（节选）　对意见没有采纳的，应当向常务委员会组成人员和有关方面作出说明。
分句条件义务
-/
def check_eda75d09a9c1_35 : Branch := ⟨.d, "对意见没有采纳的", "", "向常务委员会组成人员和有关方面作出说明", ""⟩
theorem rule_eda75d09a9c1_35 (e) :
    evaluate check_eda75d09a9c1_35 e = .opposed ↔ Violated check_eda75d09a9c1_35 e :=
  conflict_iff _ _
example : tests check_eda75d09a9c1_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十九条（节选）　对破损、脱色、字体残缺、灯光或者屏幕显示不完整的，应当及时维护和弥补；
分句条件义务
-/
def check_acb4bdf41d93_39 : Branch := ⟨.d, "对破损、脱色、字体残缺、灯光或者屏幕显示不完整的", "", "及时维护和弥补", ""⟩
theorem rule_acb4bdf41d93_39 (e) :
    evaluate check_acb4bdf41d93_39 e = .opposed ↔ Violated check_acb4bdf41d93_39 e :=
  conflict_iff _ _
example : tests check_acb4bdf41d93_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第四十条（节选）　利用车辆张贴、设置广告或者宣传品的，应当保持整洁、完好；
分句条件义务
-/
def check_acb4bdf41d93_40 : Branch := ⟨.d, "利用车辆张贴、设置广告或者宣传品的", "", "保持整洁、完好", ""⟩
theorem rule_acb4bdf41d93_40 (e) :
    evaluate check_acb4bdf41d93_40 e = .opposed ↔ Violated check_acb4bdf41d93_40 e :=
  conflict_iff _ _
example : tests check_acb4bdf41d93_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十七条（节选）　市、县（市、区）人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_9baf11b4df71_17 : Branch := ⟨.dd, "市、县（市、区）人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告大气环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_9baf11b4df71_17 (e) :
    evaluate check_9baf11b4df71_17 e = .opposed ↔ Violated check_9baf11b4df71_17 e :=
  conflict_iff _ _
example : tests check_9baf11b4df71_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十一条（节选）　不具备回收利用条件而向大气排放的，应当进行污染防治处理；
分句条件义务
-/
def check_9baf11b4df71_31 : Branch := ⟨.d, "不具备回收利用条件而向大气排放的", "", "进行污染防治处理", ""⟩
theorem rule_9baf11b4df71_31 (e) :
    evaluate check_9baf11b4df71_31 e = .opposed ↔ Violated check_9baf11b4df71_31 e :=
  conflict_iff _ _
example : tests check_9baf11b4df71_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十九条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_9baf11b4df71_39 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_9baf11b4df71_39 (e) :
    evaluate check_9baf11b4df71_39 e = .opposed ↔ Violated check_9baf11b4df71_39 e :=
  conflict_iff _ _
example : tests check_9baf11b4df71_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十二条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_9baf11b4df71_42 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_9baf11b4df71_42 (e) :
    evaluate check_9baf11b4df71_42 e = .opposed ↔ Violated check_9baf11b4df71_42 e :=
  conflict_iff _ _
example : tests check_9baf11b4df71_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十六条（节选）　发生危及宝塔山文物安全的突发事件时，保护管理责任人应当及时采取必要的措施，并向有关部门报告。
条件下的两项义务
-/
def check_f598022aefb8_16 : Branch := ⟨.dd, "发生危及宝塔山文物安全的突发事件时", "保护管理责任人", "及时采取必要的措施", "向有关部门报告"⟩
theorem rule_f598022aefb8_16 (e) :
    evaluate check_f598022aefb8_16 e = .opposed ↔ Violated check_f598022aefb8_16 e :=
  conflict_iff _ _
example : tests check_f598022aefb8_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第三十二条（节选）　曝光不文明行为时，不得泄露国家秘密和商业秘密，不得侵犯个人隐私及其他合法权益。
条件下的两项禁止
-/
def check_ba56def81081_32 : Branch := ⟨.bb, "曝光不文明行为时", "", "泄露国家秘密和商业秘密", "侵犯个人隐私及其他合法权益"⟩
theorem rule_ba56def81081_32 (e) :
    evaluate check_ba56def81081_32 e = .opposed ↔ Violated check_ba56def81081_32 e :=
  conflict_iff _ _
example : tests check_ba56def81081_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第七条（节选）　编制控制性详细规划时，应当根据海绵城市专项规划，落实年径流总量控制率等海绵城市建设控制指标。
分句条件义务
-/
def check_4c81fa3ef5d0_7 : Branch := ⟨.d, "编制控制性详细规划时", "", "根据海绵城市专项规划，落实年径流总量控制率等海绵城市建设控制指标", ""⟩
theorem rule_4c81fa3ef5d0_7 (e) :
    evaluate check_4c81fa3ef5d0_7 e = .opposed ↔ Violated check_4c81fa3ef5d0_7 e :=
  conflict_iff _ _
example : tests check_4c81fa3ef5d0_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第十三条（节选）　建设项目竣工后，建设单位应当按照有关标准对海绵城市设施建设项目组织竣工验收，出具验收报告。
分句条件义务
-/
def check_4c81fa3ef5d0_13 : Branch := ⟨.d, "建设项目竣工后", "建设单位", "按照有关标准对海绵城市设施建设项目组织竣工验收，出具验收报告", ""⟩
theorem rule_4c81fa3ef5d0_13 (e) :
    evaluate check_4c81fa3ef5d0_13 e = .opposed ↔ Violated check_4c81fa3ef5d0_13 e :=
  conflict_iff _ _
example : tests check_4c81fa3ef5d0_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第六条（节选）　没有依据的，不得作为办理行政审批的条件。
分句条件禁止
-/
def check_46148f3ee559_6 : Branch := ⟨.b, "没有依据的", "", "作为办理行政审批的条件", ""⟩
theorem rule_46148f3ee559_6 (e) :
    evaluate check_46148f3ee559_6 e = .opposed ↔ Violated check_46148f3ee559_6 e :=
  conflict_iff _ _
example : tests check_46148f3ee559_6 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第七条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_670cafe70ca9_7 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_670cafe70ca9_7 (e) :
    evaluate check_670cafe70ca9_7 e = .opposed ↔ Violated check_670cafe70ca9_7 e :=
  conflict_iff _ _
example : tests check_670cafe70ca9_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第十一条（节选）　已建成使用的，应当按照城市发展规划和有利于集中供热、节能环保的原则予以改造。
分句条件义务
-/
def check_670cafe70ca9_11 : Branch := ⟨.d, "已建成使用的", "", "按照城市发展规划和有利于集中供热、节能环保的原则予以改造", ""⟩
theorem rule_670cafe70ca9_11 (e) :
    evaluate check_670cafe70ca9_11 e = .opposed ↔ Violated check_670cafe70ca9_11 e :=
  conflict_iff _ _
example : tests check_670cafe70ca9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第十二条（节选）　新建、改建、扩建道路的，应当按照集中供热专项规划的要求，同时设计和敷设供热管网。
分句条件义务
-/
def check_670cafe70ca9_12 : Branch := ⟨.d, "新建、改建、扩建道路的", "", "按照集中供热专项规划的要求，同时设计和敷设供热管网", ""⟩
theorem rule_670cafe70ca9_12 (e) :
    evaluate check_670cafe70ca9_12 e = .opposed ↔ Violated check_670cafe70ca9_12 e :=
  conflict_iff _ _
example : tests check_670cafe70ca9_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第十三条（节选）　建设单位应当按照确定的供热方式建设供热设施，不得擅自改变。
义务与禁止
-/
def check_670cafe70ca9_13 : Branch := ⟨.db, "", "建设单位", "按照确定的供热方式建设供热设施", "擅自改变"⟩
theorem rule_670cafe70ca9_13 (e) :
    evaluate check_670cafe70ca9_13 e = .opposed ↔ Violated check_670cafe70ca9_13 e :=
  conflict_iff _ _
example : tests check_670cafe70ca9_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第九条（节选）　发现安全隐患的，应当立即采取控制措施，并及时向魏长城所在地的县文物主管部门报告。
条件下的两项义务
-/
def check_e7cd2e14b1ae_9 : Branch := ⟨.dd, "发现安全隐患的", "", "立即采取控制措施", "及时向魏长城所在地的县文物主管部门报告"⟩
theorem rule_e7cd2e14b1ae_9 (e) :
    evaluate check_e7cd2e14b1ae_9 e = .opposed ↔ Violated check_e7cd2e14b1ae_9 e :=
  conflict_iff _ _
example : tests check_e7cd2e14b1ae_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
