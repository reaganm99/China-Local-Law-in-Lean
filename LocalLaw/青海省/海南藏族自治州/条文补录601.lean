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

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第四十九条（节选）　自治条例、单行条例、地方性法规被修改的，应当公布新的文本；
分句条件义务
-/
def check_ce90999cf0a1_49 : Branch := ⟨.d, "自治条例、单行条例、地方性法规被修改的", "", "公布新的文本", ""⟩
theorem rule_ce90999cf0a1_49 (e) :
    evaluate check_ce90999cf0a1_49 e = .opposed ↔ Violated check_ce90999cf0a1_49 e :=
  conflict_iff _ _
example : tests check_ce90999cf0a1_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第九条（节选）　确需变更的，应当按照原批准程序报批。
分句条件义务
-/
def check_9c863a61df97_9 : Branch := ⟨.d, "确需变更的", "", "按照原批准程序报批", ""⟩
theorem rule_9c863a61df97_9 (e) :
    evaluate check_9c863a61df97_9 e = .opposed ↔ Violated check_9c863a61df97_9 e :=
  conflict_iff _ _
example : tests check_9c863a61df97_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第十九条（节选）　无合同约定的，供热单位应当按照各县行业主管部门制定的实施细则向热用户退还热费。
分句条件义务
-/
def check_9c863a61df97_19 : Branch := ⟨.d, "无合同约定的", "供热单位", "按照各县行业主管部门制定的实施细则向热用户退还热费", ""⟩
theorem rule_9c863a61df97_19 (e) :
    evaluate check_9c863a61df97_19 e = .opposed ↔ Violated check_9c863a61df97_19 e :=
  conflict_iff _ _
example : tests check_9c863a61df97_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十三条（节选）　供热单位应急抢修供热设施的，有关单位和个人应当给予配合，不得阻挠或者干扰。
条件下的义务与禁止
-/
def check_9c863a61df97_23 : Branch := ⟨.db, "供热单位应急抢修供热设施的", "有关单位和个人", "给予配合", "阻挠或者干扰"⟩
theorem rule_9c863a61df97_23 (e) :
    evaluate check_9c863a61df97_23 e = .opposed ↔ Violated check_9c863a61df97_23 e :=
  conflict_iff _ _
example : tests check_9c863a61df97_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第十九条（节选）　确需调整的，应当报原批准机关批准。
分句条件义务
-/
def check_cc3f7da3c0f6_19 : Branch := ⟨.d, "确需调整的", "", "报原批准机关批准", ""⟩
theorem rule_cc3f7da3c0f6_19 (e) :
    evaluate check_cc3f7da3c0f6_19 e = .opposed ↔ Violated check_cc3f7da3c0f6_19 e :=
  conflict_iff _ _
example : tests check_cc3f7da3c0f6_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十一条（节选）　在库区管理范围内进行旅游开发的，旅游开发单位应当按照开发利用规划编制建设方案，报有管理权限的水行政主管部门审核同意。
分句条件义务
-/
def check_cc3f7da3c0f6_21 : Branch := ⟨.d, "在库区管理范围内进行旅游开发的", "旅游开发单位", "按照开发利用规划编制建设方案，报有管理权限的水行政主管部门审核同意", ""⟩
theorem rule_cc3f7da3c0f6_21 (e) :
    evaluate check_cc3f7da3c0f6_21 e = .opposed ↔ Violated check_cc3f7da3c0f6_21 e :=
  conflict_iff _ _
example : tests check_cc3f7da3c0f6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
