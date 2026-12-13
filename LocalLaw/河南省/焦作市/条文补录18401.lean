import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第九条（节选）　市、县（市）、区人民政府应当推进与老年人日常生活密切相关的交通、文化、体育、医疗卫生等公共服务设施适老化改造，
首项明确行为的履行义务
-/
def check_fcbba564cc12_9 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）、区人民政府", "", "推进与老年人日常生活密切相关的交通、文化、体育、医疗卫生等公共服务设施适老化改造", .duty⟩
theorem rule_fcbba564cc12_9 (e : Evidence) :
    review check_fcbba564cc12_9 e = outcome check_fcbba564cc12_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcbba564cc12_9.context = .yes ∧ e.party check_fcbba564cc12_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcbba564cc12_9.action = .yes ∧ qualification check_fcbba564cc12_9 e = .yes :=
  review_iff check_fcbba564cc12_9 e
example : tests check_fcbba564cc12_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第二十六条（节选）　市、县（市）、区人民政府应当建立完善老年人优待制度，
首项明确行为的履行义务
-/
def check_fcbba564cc12_26 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）、区人民政府", "", "建立完善老年人优待制度", .duty⟩
theorem rule_fcbba564cc12_26 (e : Evidence) :
    review check_fcbba564cc12_26 e = outcome check_fcbba564cc12_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcbba564cc12_26.context = .yes ∧ e.party check_fcbba564cc12_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcbba564cc12_26.action = .yes ∧ qualification check_fcbba564cc12_26 e = .yes :=
  review_iff check_fcbba564cc12_26 e
example : tests check_fcbba564cc12_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第八条（节选）　公民应当维护公共安全，
首项明确行为的履行义务
-/
def check_9d349b93e0eb_8 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "维护公共安全", .duty⟩
theorem rule_9d349b93e0eb_8 (e : Evidence) :
    review check_9d349b93e0eb_8 e = outcome check_9d349b93e0eb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d349b93e0eb_8.context = .yes ∧ e.party check_9d349b93e0eb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d349b93e0eb_8.action = .yes ∧ qualification check_9d349b93e0eb_8 e = .yes :=
  review_iff check_9d349b93e0eb_8 e
example : tests check_9d349b93e0eb_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十四条（节选）　医患双方应当共同维护良好医疗环境，
首项明确行为的履行义务
-/
def check_9d349b93e0eb_14 : Rule :=
  ⟨"医患双方", "本分句依上下文确定的适用主体", "共同", "维护良好医疗环境", .duty⟩
theorem rule_9d349b93e0eb_14 (e : Evidence) :
    review check_9d349b93e0eb_14 e = outcome check_9d349b93e0eb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d349b93e0eb_14.context = .yes ∧ e.party check_9d349b93e0eb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d349b93e0eb_14.action = .yes ∧ qualification check_9d349b93e0eb_14 e = .yes :=
  review_iff check_9d349b93e0eb_14 e
example : tests check_9d349b93e0eb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十五条（节选）　学校应当加强文明校园建设，
首项明确行为的履行义务
-/
def check_9d349b93e0eb_15 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "加强文明校园建设", .duty⟩
theorem rule_9d349b93e0eb_15 (e : Evidence) :
    review check_9d349b93e0eb_15 e = outcome check_9d349b93e0eb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d349b93e0eb_15.context = .yes ∧ e.party check_9d349b93e0eb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d349b93e0eb_15.action = .yes ∧ qualification check_9d349b93e0eb_15 e = .yes :=
  review_iff check_9d349b93e0eb_15 e
example : tests check_9d349b93e0eb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十七条（节选）　公民应当重视文明家庭建设，
首项明确行为的履行义务
-/
def check_9d349b93e0eb_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "重视文明家庭建设", .duty⟩
theorem rule_9d349b93e0eb_17 (e : Evidence) :
    review check_9d349b93e0eb_17 e = outcome check_9d349b93e0eb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d349b93e0eb_17.context = .yes ∧ e.party check_9d349b93e0eb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d349b93e0eb_17.action = .yes ∧ qualification check_9d349b93e0eb_17 e = .yes :=
  review_iff check_9d349b93e0eb_17 e
example : tests check_9d349b93e0eb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
