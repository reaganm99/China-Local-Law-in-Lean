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

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第二十四条（节选）　依据法律、行政法规的规定要求供电企业对非居民用户采取停止供电措施的，应当向供电企业出具要求协助停止供电的正式书面文件，明确停止供电依据、对象、时间、范围等内容。
分句条件义务
-/
def check_8f5ab9f310b9_24 : Branch := ⟨.d, "依据法律、行政法规的规定要求供电企业对非居民用户采取停止供电措施的", "", "向供电企业出具要求协助停止供电的正式书面文件，明确停止供电依据、对象、时间、范围等内容", ""⟩
theorem rule_8f5ab9f310b9_24 (e) :
    evaluate check_8f5ab9f310b9_24 e = .opposed ↔ Violated check_8f5ab9f310b9_24 e :=
  conflict_iff _ _
example : tests check_8f5ab9f310b9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第十二条（节选）　建筑物、构筑物确定为历史建筑之前，城乡规划主管部门应当会同同级文物主管部门征求公众和建筑物、构筑物所有人及其他利害关系人的意见，并组织专家论证。
条件下的两项义务
-/
def check_635bac02ae35_12 : Branch := ⟨.dd, "建筑物、构筑物确定为历史建筑之前", "城乡规划主管部门", "会同同级文物主管部门征求公众和建筑物、构筑物所有人及其他利害关系人的意见", "组织专家论证"⟩
theorem rule_635bac02ae35_12 (e) :
    evaluate check_635bac02ae35_12 e = .opposed ↔ Violated check_635bac02ae35_12 e :=
  conflict_iff _ _
example : tests check_635bac02ae35_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二十七条（节选）　保护责任人不具备维护修缮能力的，县级以上人民政府应当采取措施进行保护。
分句条件义务
-/
def check_635bac02ae35_27 : Branch := ⟨.d, "保护责任人不具备维护修缮能力的", "县级以上人民政府", "采取措施进行保护", ""⟩
theorem rule_635bac02ae35_27 (e) :
    evaluate check_635bac02ae35_27 e = .opposed ↔ Violated check_635bac02ae35_27 e :=
  conflict_iff _ _
example : tests check_635bac02ae35_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第九条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取覆盖、喷淋、洒水等防尘措施。
条件下的两项义务
-/
def check_48f6f62d7d98_9 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取覆盖、喷淋、洒水等防尘措施"⟩
theorem rule_48f6f62d7d98_9 (e) :
    evaluate check_48f6f62d7d98_9 e = .opposed ↔ Violated check_48f6f62d7d98_9 e :=
  conflict_iff _ _
example : tests check_48f6f62d7d98_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第十一条（节选）　行道树栽植后，应当在二十四小时内完成余土以及其他物料清运；
分句条件义务
-/
def check_48f6f62d7d98_11 : Branch := ⟨.d, "行道树栽植后", "", "在二十四小时内完成余土以及其他物料清运", ""⟩
theorem rule_48f6f62d7d98_11 (e) :
    evaluate check_48f6f62d7d98_11 e = .opposed ↔ Violated check_48f6f62d7d98_11 e :=
  conflict_iff _ _
example : tests check_48f6f62d7d98_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第十四条（节选）　受理举报后，有关部门应当依法调查处理，并将处理结果告知举报人；
条件下的两项义务
-/
def check_48f6f62d7d98_14 : Branch := ⟨.dd, "受理举报后", "有关部门", "依法调查处理", "将处理结果告知举报人"⟩
theorem rule_48f6f62d7d98_14 (e) :
    evaluate check_48f6f62d7d98_14 e = .opposed ↔ Violated check_48f6f62d7d98_14 e :=
  conflict_iff _ _
example : tests check_48f6f62d7d98_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第十三条（节选）　因修改规划给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_2f0eb137315d_13 : Branch := ⟨.d, "因修改规划给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_2f0eb137315d_13 (e) :
    evaluate check_2f0eb137315d_13 e = .opposed ↔ Violated check_2f0eb137315d_13 e :=
  conflict_iff _ _
example : tests check_2f0eb137315d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第二十一条（节选）　依照法律有关规定实施强制性清洁生产审核的，应当将审核结果向县级以上人民政府发展改革、生态环境主管部门报告，并在本市主要媒体上公布。
条件下的两项义务
-/
def check_0faa1de155e8_21 : Branch := ⟨.dd, "依照法律有关规定实施强制性清洁生产审核的", "", "将审核结果向县级以上人民政府发展改革、生态环境主管部门报告", "在本市主要媒体上公布"⟩
theorem rule_0faa1de155e8_21 (e) :
    evaluate check_0faa1de155e8_21 e = .opposed ↔ Violated check_0faa1de155e8_21 e :=
  conflict_iff _ _
example : tests check_0faa1de155e8_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第十五条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_ac2da1bd71ad_15 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_ac2da1bd71ad_15 (e) :
    evaluate check_ac2da1bd71ad_15 e = .opposed ↔ Violated check_ac2da1bd71ad_15 e :=
  conflict_iff _ _
example : tests check_ac2da1bd71ad_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
