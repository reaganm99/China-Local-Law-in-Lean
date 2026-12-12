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

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第二十四条（节选）　对历史建筑进行外墙修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市住房和城乡建设部门会同文物主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_6327cbbf263b_24 : Branch := ⟨.dd, "对历史建筑进行外墙修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市住房和城乡建设部门会同文物主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_6327cbbf263b_24 (e) :
    evaluate check_6327cbbf263b_24 e = .opposed ↔ Violated check_6327cbbf263b_24 e :=
  conflict_iff _ _
example : tests check_6327cbbf263b_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第十六条（节选）　确需变更的，应当报经原批准机关批准。
分句条件义务
-/
def check_6c24c17b7428_16 : Branch := ⟨.d, "确需变更的", "", "报经原批准机关批准", ""⟩
theorem rule_6c24c17b7428_16 (e) :
    evaluate check_6c24c17b7428_16 e = .opposed ↔ Violated check_6c24c17b7428_16 e :=
  conflict_iff _ _
example : tests check_6c24c17b7428_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第二十二条（节选）　村民住房原址重建的，应当在建成新房三个月内拆除超出用地面积的建筑设施；
分句条件义务
-/
def check_381442d90b91_22 : Branch := ⟨.d, "村民住房原址重建的", "", "在建成新房三个月内拆除超出用地面积的建筑设施", ""⟩
theorem rule_381442d90b91_22 (e) :
    evaluate check_381442d90b91_22 e = .opposed ↔ Violated check_381442d90b91_22 e :=
  conflict_iff _ _
example : tests check_381442d90b91_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十二条（节选）　暂无条件同步敷设地下管线的，建设单位应当按照规划要求预留地下管线位置。
分句条件义务
-/
def check_3e4fb5724ef6_12 : Branch := ⟨.d, "暂无条件同步敷设地下管线的", "建设单位", "按照规划要求预留地下管线位置", ""⟩
theorem rule_3e4fb5724ef6_12 (e) :
    evaluate check_3e4fb5724ef6_12 e = .opposed ↔ Violated check_3e4fb5724ef6_12 e :=
  conflict_iff _ _
example : tests check_3e4fb5724ef6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第八条（节选）　政府投资建设项目初步设计及概算批复后，应当严格执行，不得擅自增加建设内容、扩大建设规模、提高建设标准或者变更设计方案。
条件下的义务与禁止
-/
def check_6c7936260416_8 : Branch := ⟨.db, "政府投资建设项目初步设计及概算批复后", "", "严格执行", "擅自增加建设内容、扩大建设规模、提高建设标准或者变更设计方案"⟩
theorem rule_6c7936260416_8 (e) :
    evaluate check_6c7936260416_8 e = .opposed ↔ Violated check_6c7936260416_8 e :=
  conflict_iff _ _
example : tests check_6c7936260416_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第九条（节选）　竣工验收合格的，使用单位应当及时接收。
分句条件义务
-/
def check_6c7936260416_9 : Branch := ⟨.d, "竣工验收合格的", "使用单位", "及时接收", ""⟩
theorem rule_6c7936260416_9 (e) :
    evaluate check_6c7936260416_9 e = .opposed ↔ Violated check_6c7936260416_9 e :=
  conflict_iff _ _
example : tests check_6c7936260416_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
