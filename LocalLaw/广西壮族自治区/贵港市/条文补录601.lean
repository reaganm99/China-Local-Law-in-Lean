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

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第十条（节选）　任何单位和个人应当尊重城市市容和环境卫生作业人员的劳动，不得妨碍、阻挠城市市容和环境卫生作业人员履行职责。
义务与禁止
-/
def check_cb7414ef6d48_10 : Branch := ⟨.db, "", "任何单位和个人", "尊重城市市容和环境卫生作业人员的劳动", "妨碍、阻挠城市市容和环境卫生作业人员履行职责"⟩
theorem rule_cb7414ef6d48_10 (e) :
    evaluate check_cb7414ef6d48_10 e = .opposed ↔ Violated check_cb7414ef6d48_10 e :=
  conflict_iff _ _
example : tests check_cb7414ef6d48_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第十六条（节选）　道路改建、扩建的，应当将原有架空管线同时改为地下管道（管廊）；
分句条件义务
-/
def check_cb7414ef6d48_16 : Branch := ⟨.d, "道路改建、扩建的", "", "将原有架空管线同时改为地下管道（管廊）", ""⟩
theorem rule_cb7414ef6d48_16 (e) :
    evaluate check_cb7414ef6d48_16 e = .opposed ↔ Violated check_cb7414ef6d48_16 e :=
  conflict_iff _ _
example : tests check_cb7414ef6d48_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第十五条（节选）　符合要求的，应当会同有关行政主管部门在五个工作日内完成审查和交接工作。
分句条件义务
-/
def check_64044345efd6_15 : Branch := ⟨.d, "符合要求的", "", "会同有关行政主管部门在五个工作日内完成审查和交接工作", ""⟩
theorem rule_64044345efd6_15 (e) :
    evaluate check_64044345efd6_15 e = .opposed ↔ Violated check_64044345efd6_15 e :=
  conflict_iff _ _
example : tests check_64044345efd6_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第十条（节选）　金田起义遗址保护规划经批准公布后，应当严格执行，不得擅自变更；
条件下的义务与禁止
-/
def check_39860db91a69_10 : Branch := ⟨.db, "金田起义遗址保护规划经批准公布后", "", "严格执行", "擅自变更"⟩
theorem rule_39860db91a69_10 (e) :
    evaluate check_39860db91a69_10 e = .opposed ↔ Violated check_39860db91a69_10 e :=
  conflict_iff _ _
example : tests check_39860db91a69_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文节选
第十五条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_40c5c9fb2cc4_15 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_40c5c9fb2cc4_15 (e) :
    evaluate check_40c5c9fb2cc4_15 e = .opposed ↔ Violated check_40c5c9fb2cc4_15 e :=
  conflict_iff _ _
example : tests check_40c5c9fb2cc4_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵港市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016add6698460e9d
原文节选
第十六条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_40c5c9fb2cc4_16 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_40c5c9fb2cc4_16 (e) :
    evaluate check_40c5c9fb2cc4_16 e = .opposed ↔ Violated check_40c5c9fb2cc4_16 e :=
  conflict_iff _ _
example : tests check_40c5c9fb2cc4_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第五十七条（节选）　法规公布后，应当及时在常务委员会公报和贵港人大网以及《贵港日报》刊载，并依法备案。
条件下的两项义务
-/
def check_220289818c48_57 : Branch := ⟨.dd, "法规公布后", "", "及时在常务委员会公报和贵港人大网以及《贵港日报》刊载", "依法备案"⟩
theorem rule_220289818c48_57 (e) :
    evaluate check_220289818c48_57 e = .opposed ↔ Violated check_220289818c48_57 e :=
  conflict_iff _ _
example : tests check_220289818c48_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
