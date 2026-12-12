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

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第十二条（节选）　各级人民政府及有关部门应当依法保障各类市场主体平等参与政府采购和招标投标等公共资源交易活动，不得实施限制、排斥供应商或者投标人的行为。
义务与禁止
-/
def check_ec73b1adfc24_12 : Branch := ⟨.db, "", "各级人民政府及有关部门", "依法保障各类市场主体平等参与政府采购和招标投标等公共资源交易活动", "实施限制、排斥供应商或者投标人的行为"⟩
theorem rule_ec73b1adfc24_12 (e) :
    evaluate check_ec73b1adfc24_12 e = .opposed ↔ Violated check_ec73b1adfc24_12 e :=
  conflict_iff _ _
example : tests check_ec73b1adfc24_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当予以反馈。
分句条件义务
-/
def check_637dda4ef60e_40 : Branch := ⟨.d, "对有关专门委员会的重要审议意见没有采纳的", "", "予以反馈", ""⟩
theorem rule_637dda4ef60e_40 (e) :
    evaluate check_637dda4ef60e_40 e = .opposed ↔ Violated check_637dda4ef60e_40 e :=
  conflict_iff _ _
example : tests check_637dda4ef60e_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第四十七条（节选）　建设单位或者个人擅自调整容积率进行建设的，县级以上人民政府管理城乡规划工作的部门应当责令停止建设；
分句条件义务
-/
def check_2022ca70e534_47 : Branch := ⟨.d, "建设单位或者个人擅自调整容积率进行建设的", "县级以上人民政府管理城乡规划工作的部门", "责令停止建设", ""⟩
theorem rule_2022ca70e534_47 (e) :
    evaluate check_2022ca70e534_47 e = .opposed ↔ Violated check_2022ca70e534_47 e :=
  conflict_iff _ _
example : tests check_2022ca70e534_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第十四条（节选）　设计单位开展建设工程方案设计、初步设计、施工图设计时，应当按照海绵城市建设技术标准和规范，同步编制海绵城市建设设计专篇。
分句条件义务
-/
def check_fa3347508eea_14 : Branch := ⟨.d, "设计单位开展建设工程方案设计、初步设计、施工图设计时", "", "按照海绵城市建设技术标准和规范，同步编制海绵城市建设设计专篇", ""⟩
theorem rule_fa3347508eea_14 (e) :
    evaluate check_fa3347508eea_14 e = .opposed ↔ Violated check_fa3347508eea_14 e :=
  conflict_iff _ _
example : tests check_fa3347508eea_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第三十条（节选）　造成业主损失的，应当依法赔偿损失。
分句条件义务
-/
def check_b1a783e046e3_30 : Branch := ⟨.d, "造成业主损失的", "", "依法赔偿损失", ""⟩
theorem rule_b1a783e046e3_30 (e) :
    evaluate check_b1a783e046e3_30 e = .opposed ↔ Violated check_b1a783e046e3_30 e :=
  conflict_iff _ _
example : tests check_b1a783e046e3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十二条（节选）　确需变更或者调整的，应当按照原审批程序办理。
分句条件义务
-/
def check_8682d7e20e7c_12 : Branch := ⟨.d, "确需变更或者调整的", "", "按照原审批程序办理", ""⟩
theorem rule_8682d7e20e7c_12 (e) :
    evaluate check_8682d7e20e7c_12 e = .opposed ↔ Violated check_8682d7e20e7c_12 e :=
  conflict_iff _ _
example : tests check_8682d7e20e7c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文节选
第十四条（节选）　需要将患者送至急救网络医疗机构救治的，院前医疗急救人员应当按照急救原则立即将患者送往相应医疗机构救治，并报告急救中心。
条件下的两项义务
-/
def check_e99eeb57e1a8_14 : Branch := ⟨.dd, "需要将患者送至急救网络医疗机构救治的", "院前医疗急救人员", "按照急救原则立即将患者送往相应医疗机构救治", "报告急救中心"⟩
theorem rule_e99eeb57e1a8_14 (e) :
    evaluate check_e99eeb57e1a8_14 e = .opposed ↔ Violated check_e99eeb57e1a8_14 e :=
  conflict_iff _ _
example : tests check_e99eeb57e1a8_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十四条（节选）　已经建设的，应当按照景区规划，逐步迁出。
分句条件义务
-/
def check_cf28c853c3ef_14 : Branch := ⟨.d, "已经建设的", "", "按照景区规划，逐步迁出", ""⟩
theorem rule_cf28c853c3ef_14 (e) :
    evaluate check_cf28c853c3ef_14 e = .opposed ↔ Violated check_cf28c853c3ef_14 e :=
  conflict_iff _ _
example : tests check_cf28c853c3ef_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
