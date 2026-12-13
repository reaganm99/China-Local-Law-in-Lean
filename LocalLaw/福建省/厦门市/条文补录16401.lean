import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十条（节选）　不同的事项和问题，应当分成若干建议、批评和意见提出。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f8b6c7fc22d6_10 : Rule :=
  ⟨"不同的事项和问题，", "本分句依上下文确定的适用主体", "", "分成若干建议、批评和意见提出", .duty⟩
theorem rule_f8b6c7fc22d6_10 (e : Evidence) :
    review check_f8b6c7fc22d6_10 e = outcome check_f8b6c7fc22d6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8b6c7fc22d6_10.context = .yes ∧ e.party check_f8b6c7fc22d6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8b6c7fc22d6_10.action = .yes ∧ qualification check_f8b6c7fc22d6_10 e = .yes :=
  review_iff check_f8b6c7fc22d6_10 e
example : tests check_f8b6c7fc22d6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十三条（节选）　风景名胜资源保护范围内严禁开山、采石、开矿、开荒、采砂、取土、修坟立碑、刻字、围湖造田、填海造地、擅自建设建（构）筑物和设施，或者其他破坏景物、水体、林草植被和地形地貌的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f80dd1bf002_13 : Rule :=
  ⟨"风景名胜资源保护范围内", "本分句依上下文确定的适用主体", "", "开山、采石、开矿、开荒、采砂、取土、修坟立碑、刻字、围湖造田、填海造地、擅自建设建（构）筑物和设施，或者其他破坏景物、水体、林草植被和地形地貌的活动", .ban⟩
theorem rule_7f80dd1bf002_13 (e : Evidence) :
    review check_7f80dd1bf002_13 e = outcome check_7f80dd1bf002_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f80dd1bf002_13.context = .yes ∧ e.party check_7f80dd1bf002_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f80dd1bf002_13.action = .yes ∧ qualification check_7f80dd1bf002_13 e = .yes :=
  review_iff check_7f80dd1bf002_13 e
example : tests check_7f80dd1bf002_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
