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

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第十九条（节选）　发现重要遗迹的，应当实施原址保护；
分句条件义务
-/
def check_71b5291fa827_19 : Branch := ⟨.d, "发现重要遗迹的", "", "实施原址保护", ""⟩
theorem rule_71b5291fa827_19 (e) :
    evaluate check_71b5291fa827_19 e = .opposed ↔ Violated check_71b5291fa827_19 e :=
  conflict_iff _ _
example : tests check_71b5291fa827_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第二十三条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体受到的损失予以补偿。
条件下的两项义务
-/
def check_3a4a2cfe2c46_23 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体受到的损失予以补偿"⟩
theorem rule_3a4a2cfe2c46_23 (e) :
    evaluate check_3a4a2cfe2c46_23 e = .opposed ↔ Violated check_3a4a2cfe2c46_23 e :=
  conflict_iff _ _
example : tests check_3a4a2cfe2c46_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十三条（节选）　行政机关能够依法直接处理或者通过调解方式化解纠纷的，应当及时处理，不得拒绝申请。
条件下的义务与禁止
-/
def check_3a4a2cfe2c46_43 : Branch := ⟨.db, "行政机关能够依法直接处理或者通过调解方式化解纠纷的", "", "及时处理", "拒绝申请"⟩
theorem rule_3a4a2cfe2c46_43 (e) :
    evaluate check_3a4a2cfe2c46_43 e = .opposed ↔ Violated check_3a4a2cfe2c46_43 e :=
  conflict_iff _ _
example : tests check_3a4a2cfe2c46_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第十二条（节选）　采用书面征求意见形式的，应当将征求意见书送达每一位业主；
分句条件义务
-/
def check_a25b383dc692_12 : Branch := ⟨.d, "采用书面征求意见形式的", "", "将征求意见书送达每一位业主", ""⟩
theorem rule_a25b383dc692_12 (e) :
    evaluate check_a25b383dc692_12 e = .opposed ↔ Violated check_a25b383dc692_12 e :=
  conflict_iff _ _
example : tests check_a25b383dc692_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第十五条（节选）　逾期未换届的，街道办事处、乡镇人民政府应当责令其限期组织换届选举；
分句条件义务
-/
def check_a25b383dc692_15 : Branch := ⟨.d, "逾期未换届的", "街道办事处、乡镇人民政府", "责令其限期组织换届选举", ""⟩
theorem rule_a25b383dc692_15 (e) :
    evaluate check_a25b383dc692_15 e = .opposed ↔ Violated check_a25b383dc692_15 e :=
  conflict_iff _ _
example : tests check_a25b383dc692_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第二十九条（节选）　对拒不改正的，物业服务人应当立即报告有关部门。
分句条件义务
-/
def check_a25b383dc692_29 : Branch := ⟨.d, "对拒不改正的", "物业服务人", "立即报告有关部门", ""⟩
theorem rule_a25b383dc692_29 (e) :
    evaluate check_a25b383dc692_29 e = .opposed ↔ Violated check_a25b383dc692_29 e :=
  conflict_iff _ _
example : tests check_a25b383dc692_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第十九条（节选）　设计方案确需改变时，应当经原批准机关审批，并不得减少绿地率等指标。
条件下的义务与禁止
-/
def check_49cd2bc0ffd3_19 : Branch := ⟨.db, "设计方案确需改变时", "", "经原批准机关审批", "减少绿地率等指标"⟩
theorem rule_49cd2bc0ffd3_19 (e) :
    evaluate check_49cd2bc0ffd3_19 e = .opposed ↔ Violated check_49cd2bc0ffd3_19 e :=
  conflict_iff _ _
example : tests check_49cd2bc0ffd3_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十五条（节选）　因规划调整或者基础设施建设确需改变的，应当按照原审批程序重新审批，并向社会公布。
条件下的两项义务
-/
def check_49cd2bc0ffd3_25 : Branch := ⟨.dd, "因规划调整或者基础设施建设确需改变的", "", "按照原审批程序重新审批", "向社会公布"⟩
theorem rule_49cd2bc0ffd3_25 (e) :
    evaluate check_49cd2bc0ffd3_25 e = .opposed ↔ Violated check_49cd2bc0ffd3_25 e :=
  conflict_iff _ _
example : tests check_49cd2bc0ffd3_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十六条（节选）　临时占用期满后，应当在规定期限内恢复原状，并报原批准部门查验。
条件下的两项义务
-/
def check_49cd2bc0ffd3_26 : Branch := ⟨.dd, "临时占用期满后", "", "在规定期限内恢复原状", "报原批准部门查验"⟩
theorem rule_49cd2bc0ffd3_26 (e) :
    evaluate check_49cd2bc0ffd3_26 e = .opposed ↔ Violated check_49cd2bc0ffd3_26 e :=
  conflict_iff _ _
example : tests check_49cd2bc0ffd3_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十三条（节选）　超过三个月的，应当进行临时绿化、透水铺装或者遮盖。
分句条件义务
-/
def check_ad7f44e6dc70_23 : Branch := ⟨.d, "超过三个月的", "", "进行临时绿化、透水铺装或者遮盖", ""⟩
theorem rule_ad7f44e6dc70_23 (e) :
    evaluate check_ad7f44e6dc70_23 e = .opposed ↔ Violated check_ad7f44e6dc70_23 e :=
  conflict_iff _ _
example : tests check_ad7f44e6dc70_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十五条（节选）　出现雾霾等重度污染天气时，扬尘污染防治有关监督管理部门和重点扬尘污染源责任单位应当根据所在地人民政府发布的大气污染预警等级和应急预案，执行相应的扬尘污染管理和控制应急措施。
分句条件义务
-/
def check_ad7f44e6dc70_25 : Branch := ⟨.d, "出现雾霾等重度污染天气时", "扬尘污染防治有关监督管理部门和重点扬尘污染源责任单位", "根据所在地人民政府发布的大气污染预警等级和应急预案，执行相应的扬尘污染管理和控制应急措施", ""⟩
theorem rule_ad7f44e6dc70_25 (e) :
    evaluate check_ad7f44e6dc70_25 e = .opposed ↔ Violated check_ad7f44e6dc70_25 e :=
  conflict_iff _ _
example : tests check_ad7f44e6dc70_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十一条（节选）　总体规划报批前，应当提请市人民代表大会常务委员会审议；
分句条件义务
-/
def check_a247c38206bb_11 : Branch := ⟨.d, "总体规划报批前", "", "提请市人民代表大会常务委员会审议", ""⟩
theorem rule_a247c38206bb_11 (e) :
    evaluate check_a247c38206bb_11 e = .opposed ↔ Violated check_a247c38206bb_11 e :=
  conflict_iff _ _
example : tests check_a247c38206bb_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十七条（节选）　与风景名胜区规划不符的，应当限期拆除或者迁出。
分句条件义务
-/
def check_a247c38206bb_17 : Branch := ⟨.d, "与风景名胜区规划不符的", "", "限期拆除或者迁出", ""⟩
theorem rule_a247c38206bb_17 (e) :
    evaluate check_a247c38206bb_17 e = .opposed ↔ Violated check_a247c38206bb_17 e :=
  conflict_iff _ _
example : tests check_a247c38206bb_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十八条（节选）　已经建设的，应当按照风景名胜区规划逐步迁出。
分句条件义务
-/
def check_a247c38206bb_18 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划逐步迁出", ""⟩
theorem rule_a247c38206bb_18 (e) :
    evaluate check_a247c38206bb_18 e = .opposed ↔ Violated check_a247c38206bb_18 e :=
  conflict_iff _ _
example : tests check_a247c38206bb_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第二十条（节选）　建设活动结束后，应当及时清理场地，并恢复环境原貌。
条件下的两项义务
-/
def check_a247c38206bb_20 : Branch := ⟨.dd, "建设活动结束后", "", "及时清理场地", "恢复环境原貌"⟩
theorem rule_a247c38206bb_20 (e) :
    evaluate check_a247c38206bb_20 e = .opposed ↔ Violated check_a247c38206bb_20 e :=
  conflict_iff _ _
example : tests check_a247c38206bb_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第二十三条（节选）　因项目建设、林相改造、抚育、更新等原因需要采伐林木的，应当报经林业主管部门批准。
分句条件义务
-/
def check_a247c38206bb_23 : Branch := ⟨.d, "因项目建设、林相改造、抚育、更新等原因需要采伐林木的", "", "报经林业主管部门批准", ""⟩
theorem rule_a247c38206bb_23 (e) :
    evaluate check_a247c38206bb_23 e = .opposed ↔ Violated check_a247c38206bb_23 e :=
  conflict_iff _ _
example : tests check_a247c38206bb_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
