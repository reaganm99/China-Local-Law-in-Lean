import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七十七条（节选）　立法论证项目应当是拟订下一年度立法计划的基础，未经论证的项目一般不得列入下一年度立法计划。
分句前提与独立义务核查
-/
def check_98337048664b_77 : Rule :=
  ⟨"本条适用范围与共同条件", "立法论证项目", "", "是拟订下一年度立法计划的基础", .duty⟩
theorem rule_98337048664b_77 (e : Evidence) :
    review check_98337048664b_77 e = outcome check_98337048664b_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_98337048664b_77.context = .yes ∧ e.party check_98337048664b_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98337048664b_77.action = .yes ∧ qualification check_98337048664b_77 e = .yes :=
  review_iff check_98337048664b_77 e
example : tests check_98337048664b_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十八条（节选）　农业承包合同争议申请仲裁的期限为1年，自当事人知道或者应当知道其权利被侵害之日起计算。
分句前提与独立义务核查
-/
def check_77494c24e603_38 : Rule :=
  ⟨"农业承包合同争议申请仲裁的期限为1年，自当事人知道或者", "本分句依上下文确定的适用主体", "", "知道其权利被侵害之日起计算", .duty⟩
theorem rule_77494c24e603_38 (e : Evidence) :
    review check_77494c24e603_38 e = outcome check_77494c24e603_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_77494c24e603_38.context = .yes ∧ e.party check_77494c24e603_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77494c24e603_38.action = .yes ∧ qualification check_77494c24e603_38 e = .yes :=
  review_iff check_77494c24e603_38 e
example : tests check_77494c24e603_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第二十八条（节选）　其中警告、一千元以下的罚款，可以由公安（边境）派出所决定。
分句前提与独立选择许可核查
-/
def check_3f707828146f_28 : Rule :=
  ⟨"其中警告、一千元以下的罚款，", "本分句依上下文确定的适用主体", "", "由公安（边境）派出所决定", .choice⟩
theorem rule_3f707828146f_28 (e : Evidence) :
    review check_3f707828146f_28 e = outcome check_3f707828146f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f707828146f_28.context = .yes ∧ e.party check_3f707828146f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f707828146f_28.action = .yes ∧ qualification check_3f707828146f_28 e = .yes :=
  review_iff check_3f707828146f_28 e
example : tests check_3f707828146f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
