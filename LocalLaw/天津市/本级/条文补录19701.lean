import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第八条（节选）　禁止偷捕、哄抢他人养殖的水产品，禁止破坏他人的养殖水体和养殖设施。
分句前提与独立禁止事项核查
-/
def check_d30e0f7c973c_8 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "偷捕、哄抢他人养殖的水产品", .ban⟩
theorem rule_d30e0f7c973c_8 (e : Evidence) :
    review check_d30e0f7c973c_8 e = outcome check_d30e0f7c973c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d30e0f7c973c_8.context = .yes ∧ e.party check_d30e0f7c973c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d30e0f7c973c_8.action = .yes ∧ qualification check_d30e0f7c973c_8 e = .yes :=
  review_iff check_d30e0f7c973c_8 e
example : tests check_d30e0f7c973c_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第十七条（节选）　建设项目选址、选线应当避让湿地，无法避让的应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
分句前提与独立义务核查
-/
def check_39ebd596ca3b_17 : Rule :=
  ⟨"建设项目选址、选线", "本分句依上下文确定的适用主体", "", "避让湿地", .duty⟩
theorem rule_39ebd596ca3b_17 (e : Evidence) :
    review check_39ebd596ca3b_17 e = outcome check_39ebd596ca3b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_39ebd596ca3b_17.context = .yes ∧ e.party check_39ebd596ca3b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39ebd596ca3b_17.action = .yes ∧ qualification check_39ebd596ca3b_17 e = .yes :=
  review_iff check_39ebd596ca3b_17 e
example : tests check_39ebd596ca3b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第三十条（节选）　禁止乘客携带物品目录由市公安机关会同市交通运输管理部门制定并公告，由轨道交通运营单位在车站显著位置公示。
分句前提与独立禁止事项核查
-/
def check_c1d7edb43805_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "乘客携带物品目录由市公安机关会同市交通运输管理部门制定并公告", .ban⟩
theorem rule_c1d7edb43805_30 (e : Evidence) :
    review check_c1d7edb43805_30 e = outcome check_c1d7edb43805_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1d7edb43805_30.context = .yes ∧ e.party check_c1d7edb43805_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1d7edb43805_30.action = .yes ∧ qualification check_c1d7edb43805_30 e = .yes :=
  review_iff check_c1d7edb43805_30 e
example : tests check_c1d7edb43805_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
