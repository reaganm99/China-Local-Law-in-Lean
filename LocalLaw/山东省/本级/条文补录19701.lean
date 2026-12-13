import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十二条（节选）　宗教活动场所应当依照文物保护法律、法规的规定，管理、保护位于本场所或者由本场所管理的文物，防止文物遭到损毁或者丢失。
分句前提与独立义务核查
-/
def check_7c497a7af6eb_22 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所", "", "依照文物保护法律、法规的规定", .duty⟩
theorem rule_7c497a7af6eb_22 (e : Evidence) :
    review check_7c497a7af6eb_22 e = outcome check_7c497a7af6eb_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c497a7af6eb_22.context = .yes ∧ e.party check_7c497a7af6eb_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c497a7af6eb_22.action = .yes ∧ qualification check_7c497a7af6eb_22 e = .yes :=
  review_iff check_7c497a7af6eb_22 e
example : tests check_7c497a7af6eb_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第十四条（节选）　产品质量检验机构应当依据法律、行政法规的规定取得相应资质后,方可承担产品质量检验工作。
分句前提与独立义务核查
-/
def check_cc2341f87d88_14 : Rule :=
  ⟨"本条适用范围与共同条件", "产品质量检验机构", "", "依据法律、行政法规的规定取得相应资质后,方可承担产品质量检验工作", .duty⟩
theorem rule_cc2341f87d88_14 (e : Evidence) :
    review check_cc2341f87d88_14 e = outcome check_cc2341f87d88_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc2341f87d88_14.context = .yes ∧ e.party check_cc2341f87d88_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc2341f87d88_14.action = .yes ∧ qualification check_cc2341f87d88_14 e = .yes :=
  review_iff check_cc2341f87d88_14 e
example : tests check_cc2341f87d88_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第十四条（节选）　各级人民政府及其有关部门、社会团体和企业事业组织，应当加强对禁止非医学需要鉴定胎儿性别和选择性别终止妊娠的宣传教育。
分句前提与独立义务核查
-/
def check_5dbd15b1fc65_14 : Rule :=
  ⟨"各级人民政府及其有关部门、社会团体和企业事业组织，", "本分句依上下文确定的适用主体", "", "加强对禁止非医学需要鉴定胎儿性别和选择性别终止妊娠的宣传教育", .duty⟩
theorem rule_5dbd15b1fc65_14 (e : Evidence) :
    review check_5dbd15b1fc65_14 e = outcome check_5dbd15b1fc65_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dbd15b1fc65_14.context = .yes ∧ e.party check_5dbd15b1fc65_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dbd15b1fc65_14.action = .yes ∧ qualification check_5dbd15b1fc65_14 e = .yes :=
  review_iff check_5dbd15b1fc65_14 e
example : tests check_5dbd15b1fc65_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第二十条（节选）　税务机关对未按照规定结清应纳税款、滞纳金并且不提供担保的纳税人或者其法定代表人，可以通知出境管理机关依法阻止其出境。
分句前提与独立选择许可核查
-/
def check_9dc624140249_20 : Rule :=
  ⟨"税务机关对未按照规定结清应纳税款、滞纳金并且不提供担保的纳税人或者其法定代表人，", "本分句依上下文确定的适用主体", "", "通知出境管理机关依法阻止其出境", .choice⟩
theorem rule_9dc624140249_20 (e : Evidence) :
    review check_9dc624140249_20 e = outcome check_9dc624140249_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dc624140249_20.context = .yes ∧ e.party check_9dc624140249_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dc624140249_20.action = .yes ∧ qualification check_9dc624140249_20 e = .yes :=
  review_iff check_9dc624140249_20 e
example : tests check_9dc624140249_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
