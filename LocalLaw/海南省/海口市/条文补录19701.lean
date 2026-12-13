import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第三十四条（节选）　市公安消防部门应当即时统计每次消防供水设施的用水情况，定期向城市供水企业报送消防用水量，其生活用水应当另行安装水表计量。
分句前提与独立义务核查
-/
def check_e7d249ff2f7c_34 : Rule :=
  ⟨"本条适用范围与共同条件", "市公安消防部门", "", "即时统计每次消防供水设施的用水情况", .duty⟩
theorem rule_e7d249ff2f7c_34 (e : Evidence) :
    review check_e7d249ff2f7c_34 e = outcome check_e7d249ff2f7c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_34.context = .yes ∧ e.party check_e7d249ff2f7c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_34.action = .yes ∧ qualification check_e7d249ff2f7c_34 e = .yes :=
  review_iff check_e7d249ff2f7c_34 e
example : tests check_e7d249ff2f7c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十二条（节选）　市公安机关交通管理部门根据道路和交通流量的具体情况，可以限制或者禁止电动自行车、超标电动自行车在一定区域内通行。
分句前提与独立选择许可核查
-/
def check_c6156c519629_32 : Rule :=
  ⟨"市公安机关交通管理部门根据道路和交通流量的具体情况，", "本分句依上下文确定的适用主体", "", "限制或者禁止电动自行车、超标电动自行车在一定区域内通行", .choice⟩
theorem rule_c6156c519629_32 (e : Evidence) :
    review check_c6156c519629_32 e = outcome check_c6156c519629_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6156c519629_32.context = .yes ∧ e.party check_c6156c519629_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6156c519629_32.action = .yes ∧ qualification check_c6156c519629_32 e = .yes :=
  review_iff check_c6156c519629_32 e
example : tests check_c6156c519629_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
