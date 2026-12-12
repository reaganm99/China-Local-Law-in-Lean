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

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十五条（节选）　委托开发建设单位配建中小学校、幼儿园的，市、县（市、区）自然资源主管部门应当将配建中小学校、幼儿园的用地面积、建筑面积等指标纳入建设用地规划条件，作为国有土地使用权出让公告内容。
分句条件义务
-/
def check_7629b2acbbe3_25 : Branch := ⟨.d, "委托开发建设单位配建中小学校、幼儿园的", "市、县（市、区）自然资源主管部门", "将配建中小学校、幼儿园的用地面积、建筑面积等指标纳入建设用地规划条件，作为国有土地使用权出让公告内容", ""⟩
theorem rule_7629b2acbbe3_25 (e) :
    evaluate check_7629b2acbbe3_25 e = .opposed ↔ Violated check_7629b2acbbe3_25 e :=
  conflict_iff _ _
example : tests check_7629b2acbbe3_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十九条（节选）　捐资兴建的学校确需撤并、拆除或者改变用途的，应当按照有关规定征求捐赠人的意见，并保留捐赠人的捐赠名誉。
条件下的两项义务
-/
def check_7629b2acbbe3_29 : Branch := ⟨.dd, "捐资兴建的学校确需撤并、拆除或者改变用途的", "", "按照有关规定征求捐赠人的意见", "保留捐赠人的捐赠名誉"⟩
theorem rule_7629b2acbbe3_29 (e) :
    evaluate check_7629b2acbbe3_29 e = .opposed ↔ Violated check_7629b2acbbe3_29 e :=
  conflict_iff _ _
example : tests check_7629b2acbbe3_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六十六条（节选）　建议修改、废止地方性法规的，专门委员会、常务委员会工作机构应当会同市人民政府有关部门研究；
分句条件义务
-/
def check_b974e8d83f89_66 : Branch := ⟨.d, "建议修改、废止地方性法规的", "专门委员会、常务委员会工作机构", "会同市人民政府有关部门研究", ""⟩
theorem rule_b974e8d83f89_66 (e) :
    evaluate check_b974e8d83f89_66 e = .opposed ↔ Violated check_b974e8d83f89_66 e :=
  conflict_iff _ _
example : tests check_b974e8d83f89_66 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十七条（节选）　确需变更的，建设单位或者管理养护单位应当组织专家对变更方案进行论证，并向社会公布、征求意见。
条件下的两项义务
-/
def check_27b322dc3cb1_17 : Branch := ⟨.dd, "确需变更的", "建设单位或者管理养护单位", "组织专家对变更方案进行论证", "向社会公布、征求意见"⟩
theorem rule_27b322dc3cb1_17 (e) :
    evaluate check_27b322dc3cb1_17 e = .opposed ↔ Violated check_27b322dc3cb1_17 e :=
  conflict_iff _ _
example : tests check_27b322dc3cb1_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十条（节选）　公共绿地建设项目完工验收合格后，建设单位应当在约定的施工养护期或者约定的运营期届满前，向养护管理单位申请办理绿地移交手续。
分句条件义务
-/
def check_27b322dc3cb1_20 : Branch := ⟨.d, "公共绿地建设项目完工验收合格后", "建设单位", "在约定的施工养护期或者约定的运营期届满前，向养护管理单位申请办理绿地移交手续", ""⟩
theorem rule_27b322dc3cb1_20 (e) :
    evaluate check_27b322dc3cb1_20 e = .opposed ↔ Violated check_27b322dc3cb1_20 e :=
  conflict_iff _ _
example : tests check_27b322dc3cb1_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十条（节选）　经核实存在投诉、举报问题的，应当参照巡查发现问题的处理程序予以处理，并向投诉举报人反馈。
条件下的两项义务
-/
def check_7a4ff55686e5_20 : Branch := ⟨.dd, "经核实存在投诉、举报问题的", "", "参照巡查发现问题的处理程序予以处理", "向投诉举报人反馈"⟩
theorem rule_7a4ff55686e5_20 (e) :
    evaluate check_7a4ff55686e5_20 e = .opposed ↔ Violated check_7a4ff55686e5_20 e :=
  conflict_iff _ _
example : tests check_7a4ff55686e5_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第七条（节选）　确需变更的，应当按照原审批程序批准。
分句条件义务
-/
def check_3da722b0da77_7 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序批准", ""⟩
theorem rule_3da722b0da77_7 (e) :
    evaluate check_3da722b0da77_7 e = .opposed ↔ Violated check_3da722b0da77_7 e :=
  conflict_iff _ _
example : tests check_3da722b0da77_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第十四条（节选）　新建、改建、扩建商业建筑需要设置户外广告和招牌的，应当将其设置方案纳入建设工程设计方案同步设计，预留的户外广告和招牌设置点位与建设工程同步施工。
分句条件义务
-/
def check_3da722b0da77_14 : Branch := ⟨.d, "新建、改建、扩建商业建筑需要设置户外广告和招牌的", "", "将其设置方案纳入建设工程设计方案同步设计，预留的户外广告和招牌设置点位与建设工程同步施工", ""⟩
theorem rule_3da722b0da77_14 (e) :
    evaluate check_3da722b0da77_14 e = .opposed ↔ Violated check_3da722b0da77_14 e :=
  conflict_iff _ _
example : tests check_3da722b0da77_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第二十四条（节选）　发现安全隐患的，应当责令设置人整修或者拆除。
分句条件义务
-/
def check_3da722b0da77_24 : Branch := ⟨.d, "发现安全隐患的", "", "责令设置人整修或者拆除", ""⟩
theorem rule_3da722b0da77_24 (e) :
    evaluate check_3da722b0da77_24 e = .opposed ↔ Violated check_3da722b0da77_24 e :=
  conflict_iff _ _
example : tests check_3da722b0da77_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十八条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染；
条件下的两项义务
-/
def check_87d2ab12bcb9_18 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_87d2ab12bcb9_18 (e) :
    evaluate check_87d2ab12bcb9_18 e = .opposed ↔ Violated check_87d2ab12bcb9_18 e :=
  conflict_iff _ _
example : tests check_87d2ab12bcb9_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十八条（节选）　发现重大防洪风险隐患、实施水工程调度运用等可能影响邻市的，应当及时通知邻市，并采取措施及时协调处理。
条件下的两项义务
-/
def check_26d719a891ec_38 : Branch := ⟨.dd, "发现重大防洪风险隐患、实施水工程调度运用等可能影响邻市的", "", "及时通知邻市", "采取措施及时协调处理"⟩
theorem rule_26d719a891ec_38 (e) :
    evaluate check_26d719a891ec_38 e = .opposed ↔ Violated check_26d719a891ec_38 e :=
  conflict_iff _ _
example : tests check_26d719a891ec_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二十三条（节选）　城镇新建项目及改建、扩建项目需要配套建设排水设施的，应当实行雨水、污水分流，并与建设项目同步建设。
条件下的两项义务
-/
def check_e2176cbef33e_23 : Branch := ⟨.dd, "城镇新建项目及改建、扩建项目需要配套建设排水设施的", "", "实行雨水、污水分流", "与建设项目同步建设"⟩
theorem rule_e2176cbef33e_23 (e) :
    evaluate check_e2176cbef33e_23 e = .opposed ↔ Violated check_e2176cbef33e_23 e :=
  conflict_iff _ _
example : tests check_e2176cbef33e_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第十一条（节选）　电动自行车所有人或者使用人应当将电动自行车废旧蓄电池送交电动自行车或者蓄电池的生产者、销售者、维修者处理，不得随意丢弃。
义务与禁止
-/
def check_0d4b833aeb67_11 : Branch := ⟨.db, "", "电动自行车所有人或者使用人", "将电动自行车废旧蓄电池送交电动自行车或者蓄电池的生产者、销售者、维修者处理", "随意丢弃"⟩
theorem rule_0d4b833aeb67_11 (e) :
    evaluate check_0d4b833aeb67_11 e = .opposed ↔ Violated check_0d4b833aeb67_11 e :=
  conflict_iff _ _
example : tests check_0d4b833aeb67_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第十八条（节选）　建设、施工单位进行项目建设和工程施工时，应当保证红色文化遗存的安全性和完整性，不得破坏其历史风貌。
条件下的义务与禁止
-/
def check_099bab24fe28_18 : Branch := ⟨.db, "建设、施工单位进行项目建设和工程施工时", "", "保证红色文化遗存的安全性和完整性", "破坏其历史风貌"⟩
theorem rule_099bab24fe28_18 (e) :
    evaluate check_099bab24fe28_18 e = .opposed ↔ Violated check_099bab24fe28_18 e :=
  conflict_iff _ _
example : tests check_099bab24fe28_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十一条（节选）　对不可移动红色文化遗存进行修缮时，应当将修缮方案书面报所在地县级文化（文物）主管部门批准，并报市文化（文物）主管部门备案。
条件下的两项义务
-/
def check_099bab24fe28_21 : Branch := ⟨.dd, "对不可移动红色文化遗存进行修缮时", "", "将修缮方案书面报所在地县级文化（文物）主管部门批准", "报市文化（文物）主管部门备案"⟩
theorem rule_099bab24fe28_21 (e) :
    evaluate check_099bab24fe28_21 e = .opposed ↔ Violated check_099bab24fe28_21 e :=
  conflict_iff _ _
example : tests check_099bab24fe28_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十三条（节选）　不可移动红色文化遗存已经全部毁坏的，应当实施遗址保护，不得擅自在原址上重建。
条件下的义务与禁止
-/
def check_099bab24fe28_23 : Branch := ⟨.db, "不可移动红色文化遗存已经全部毁坏的", "", "实施遗址保护", "擅自在原址上重建"⟩
theorem rule_099bab24fe28_23 (e) :
    evaluate check_099bab24fe28_23 e = .opposed ↔ Violated check_099bab24fe28_23 e :=
  conflict_iff _ _
example : tests check_099bab24fe28_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第十六条（节选）　确需修改的，应当按照法定程序进行。
分句条件义务
-/
def check_2a2e8e301f15_16 : Branch := ⟨.d, "确需修改的", "", "按照法定程序进行", ""⟩
theorem rule_2a2e8e301f15_16 (e) :
    evaluate check_2a2e8e301f15_16 e = .opposed ↔ Violated check_2a2e8e301f15_16 e :=
  conflict_iff _ _
example : tests check_2a2e8e301f15_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第九条（节选）　根据实际情况需要修改的，应当按照规划编制程序报原批准机关批准。
分句条件义务
-/
def check_02ca895d971c_9 : Branch := ⟨.d, "根据实际情况需要修改的", "", "按照规划编制程序报原批准机关批准", ""⟩
theorem rule_02ca895d971c_9 (e) :
    evaluate check_02ca895d971c_9 e = .opposed ↔ Violated check_02ca895d971c_9 e :=
  conflict_iff _ _
example : tests check_02ca895d971c_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十九条（节选）　经治理仍不能保障供水安全的，应当重新确定饮用水水源。
分句条件义务
-/
def check_c2062644816b_29 : Branch := ⟨.d, "经治理仍不能保障供水安全的", "", "重新确定饮用水水源", ""⟩
theorem rule_c2062644816b_29 (e) :
    evaluate check_c2062644816b_29 e = .opposed ↔ Violated check_c2062644816b_29 e :=
  conflict_iff _ _
example : tests check_c2062644816b_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十五条（节选）　不能恢复原状的，应当赔偿损失。
分句条件义务
-/
def check_c2062644816b_35 : Branch := ⟨.d, "不能恢复原状的", "", "赔偿损失", ""⟩
theorem rule_c2062644816b_35 (e) :
    evaluate check_c2062644816b_35 e = .opposed ↔ Violated check_c2062644816b_35 e :=
  conflict_iff _ _
example : tests check_c2062644816b_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
