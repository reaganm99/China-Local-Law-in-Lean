import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十七条（节选）　严格控制成都历史城区开发强度，住宅用地总容积率不得超过2.5，棚户区改造住宅用地总容积率不得超过3.0。
分句前提与独立禁止事项核查
-/
def check_9bd4cf5abcf3_47 : Rule :=
  ⟨"严格控制成都历史城区开发强度，住宅用地总容积率", "本分句依上下文确定的适用主体", "", "超过2.5", .ban⟩
theorem rule_9bd4cf5abcf3_47 (e : Evidence) :
    review check_9bd4cf5abcf3_47 e = outcome check_9bd4cf5abcf3_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bd4cf5abcf3_47.context = .yes ∧ e.party check_9bd4cf5abcf3_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bd4cf5abcf3_47.action = .yes ∧ qualification check_9bd4cf5abcf3_47 e = .yes :=
  review_iff check_9bd4cf5abcf3_47 e
example : tests check_9bd4cf5abcf3_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十六条（节选）　前款规定的行政区域以外的区（市）县人民政府应当加强本辖区内的人力三轮车规范管理。
分句前提与独立义务核查
-/
def check_096caa27ca8f_16 : Rule :=
  ⟨"本条适用范围与共同条件", "前款规定的行政区域以外的区（市）县人民政府", "", "加强本辖区内的人力三轮车规范管理", .duty⟩
theorem rule_096caa27ca8f_16 (e : Evidence) :
    review check_096caa27ca8f_16 e = outcome check_096caa27ca8f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_096caa27ca8f_16.context = .yes ∧ e.party check_096caa27ca8f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_096caa27ca8f_16.action = .yes ∧ qualification check_096caa27ca8f_16 e = .yes :=
  review_iff check_096caa27ca8f_16 e
example : tests check_096caa27ca8f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
