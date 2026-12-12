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

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第二十三条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_fa2edce6597d_23 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_fa2edce6597d_23 (e) :
    evaluate check_fa2edce6597d_23 e = .opposed ↔ Violated check_fa2edce6597d_23 e :=
  conflict_iff _ _
example : tests check_fa2edce6597d_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第十三条（节选）　业主代表参加业主代表大会会议前，应当事先征求其所代表的业主意见，并将征求的意见在业主代表大会会议上如实反映。
条件下的两项义务
-/
def check_9f9e3262f5df_13 : Branch := ⟨.dd, "业主代表参加业主代表大会会议前", "", "事先征求其所代表的业主意见", "将征求的意见在业主代表大会会议上如实反映"⟩
theorem rule_9f9e3262f5df_13 (e) :
    evaluate check_9f9e3262f5df_13 e = .opposed ↔ Violated check_9f9e3262f5df_13 e :=
  conflict_iff _ _
example : tests check_9f9e3262f5df_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第二十三条（节选）　涉及已售公有住房住宅小区的，原售房单位应当派员参加。
分句条件义务
-/
def check_9f9e3262f5df_23 : Branch := ⟨.d, "涉及已售公有住房住宅小区的", "原售房单位", "派员参加", ""⟩
theorem rule_9f9e3262f5df_23 (e) :
    evaluate check_9f9e3262f5df_23 e = .opposed ↔ Violated check_9f9e3262f5df_23 e :=
  conflict_iff _ _
example : tests check_9f9e3262f5df_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第十三条（节选）　确因不可抗力或者情况发生变化需要调整或者撤销的，应当由市住房和城乡建设部门提请专家委员会评审；
分句条件义务
-/
def check_9c8f83b0b965_13 : Branch := ⟨.d, "确因不可抗力或者情况发生变化需要调整或者撤销的", "", "由市住房和城乡建设部门提请专家委员会评审", ""⟩
theorem rule_9c8f83b0b965_13 (e) :
    evaluate check_9c8f83b0b965_13 e = .opposed ↔ Violated check_9c8f83b0b965_13 e :=
  conflict_iff _ _
example : tests check_9c8f83b0b965_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第二十条（节选）　利害关系人要求听证的，应当及时举行听证。
分句条件义务
-/
def check_9c8f83b0b965_20 : Branch := ⟨.d, "利害关系人要求听证的", "", "及时举行听证", ""⟩
theorem rule_9c8f83b0b965_20 (e) :
    evaluate check_9c8f83b0b965_20 e = .opposed ↔ Violated check_9c8f83b0b965_20 e :=
  conflict_iff _ _
example : tests check_9c8f83b0b965_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第二十二条（节选）　任何单位或者个人不得损坏或者擅自迁移、拆除历史建筑，不得在历史建筑上刻划、涂污。
两项禁止
-/
def check_9c8f83b0b965_22 : Branch := ⟨.bb, "", "任何单位或者个人", "损坏或者擅自迁移、拆除历史建筑", "在历史建筑上刻划、涂污"⟩
theorem rule_9c8f83b0b965_22 (e) :
    evaluate check_9c8f83b0b965_22 e = .opposed ↔ Violated check_9c8f83b0b965_22 e :=
  conflict_iff _ _
example : tests check_9c8f83b0b965_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《随州市城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885
原文节选
第十条（节选）　各级党政机关、人民团体、国有企事业单位及其工作人员违反条例规定燃放烟花爆竹的，应当从重处罚；
分句条件义务
-/
def check_3f37228aeffc_10 : Branch := ⟨.d, "各级党政机关、人民团体、国有企事业单位及其工作人员违反条例规定燃放烟花爆竹的", "", "从重处罚", ""⟩
theorem rule_3f37228aeffc_10 (e) :
    evaluate check_3f37228aeffc_10 e = .opposed ↔ Violated check_3f37228aeffc_10 e :=
  conflict_iff _ _
example : tests check_3f37228aeffc_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十四条（节选）　临时占用府澴河流域岸线范围内水域或者土地的，应当依法办理相关手续，明确占用的期限、范围、用途、方式、恢复措施等内容。
分句条件义务
-/
def check_df40b98d88bb_14 : Branch := ⟨.d, "临时占用府澴河流域岸线范围内水域或者土地的", "", "依法办理相关手续，明确占用的期限、范围、用途、方式、恢复措施等内容", ""⟩
theorem rule_df40b98d88bb_14 (e) :
    evaluate check_df40b98d88bb_14 e = .opposed ↔ Violated check_df40b98d88bb_14 e :=
  conflict_iff _ _
example : tests check_df40b98d88bb_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第五十一条（节选）　任何单位和个人违反国家规定造成府澴河流域生态环境损害的，应当按照有关规定对受损的生态环境进行修复或者开展替代性修复，承担生态环境损害赔偿责任。
分句条件义务
-/
def check_df40b98d88bb_51 : Branch := ⟨.d, "任何单位和个人违反国家规定造成府澴河流域生态环境损害的", "", "按照有关规定对受损的生态环境进行修复或者开展替代性修复，承担生态环境损害赔偿责任", ""⟩
theorem rule_df40b98d88bb_51 (e) :
    evaluate check_df40b98d88bb_51 e = .opposed ↔ Violated check_df40b98d88bb_51 e :=
  conflict_iff _ _
example : tests check_df40b98d88bb_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十二条（节选）　新建、改建、扩建客流集中的公共场所的，应当在项目用地内配建机动车停靠设施，用于机动车临时停靠。
分句条件义务
-/
def check_daadd49ada24_12 : Branch := ⟨.d, "新建、改建、扩建客流集中的公共场所的", "", "在项目用地内配建机动车停靠设施，用于机动车临时停靠", ""⟩
theorem rule_daadd49ada24_12 (e) :
    evaluate check_daadd49ada24_12 e = .opposed ↔ Violated check_daadd49ada24_12 e :=
  conflict_iff _ _
example : tests check_daadd49ada24_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十六条（节选）　劝阻、制止无效的，应当及时向物业主管部门、消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告。
分句条件义务
-/
def check_fb02ac69ccf7_26 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向物业主管部门、消防救援机构、公安派出所或者乡镇人民政府、街道办事处报告", ""⟩
theorem rule_fb02ac69ccf7_26 (e) :
    evaluate check_fb02ac69ccf7_26 e = .opposed ↔ Violated check_fb02ac69ccf7_26 e :=
  conflict_iff _ _
example : tests check_fb02ac69ccf7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第九条（节选）　采矿权人扩大开采规模、变更矿区范围或者开采方式的，应当重新编制矿山生态修复方案和水土保持方案、生态环境影响评价文件，并经原审批部门审批并公示。
条件下的两项义务
-/
def check_36ecfb962fd3_9 : Branch := ⟨.dd, "采矿权人扩大开采规模、变更矿区范围或者开采方式的", "", "重新编制矿山生态修复方案和水土保持方案、生态环境影响评价文件", "经原审批部门审批并公示"⟩
theorem rule_36ecfb962fd3_9 (e) :
    evaluate check_36ecfb962fd3_9 e = .opposed ↔ Violated check_36ecfb962fd3_9 e :=
  conflict_iff _ _
example : tests check_36ecfb962fd3_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十四条（节选）　矿山生态修复工程验收合格后，采矿权人、非法开采行为人、历史遗留矿山生态修复项目实施单位应当承担为期三年的管护责任。
分句条件义务
-/
def check_36ecfb962fd3_14 : Branch := ⟨.d, "矿山生态修复工程验收合格后", "采矿权人、非法开采行为人、历史遗留矿山生态修复项目实施单位", "承担为期三年的管护责任", ""⟩
theorem rule_36ecfb962fd3_14 (e) :
    evaluate check_36ecfb962fd3_14 e = .opposed ↔ Violated check_36ecfb962fd3_14 e :=
  conflict_iff _ _
example : tests check_36ecfb962fd3_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
