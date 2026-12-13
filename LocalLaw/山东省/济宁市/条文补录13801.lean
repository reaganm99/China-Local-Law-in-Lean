import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十五条（节选）　人民法院、人民检察院应当坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益。
适用语境与履行义务
-/
def check_51c0390a6eaf_45 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益", .duty⟩
theorem rule_51c0390a6eaf_45 (e : Evidence) :
    review check_51c0390a6eaf_45 e = outcome check_51c0390a6eaf_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_51c0390a6eaf_45.context = .yes ∧ e.party check_51c0390a6eaf_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51c0390a6eaf_45.action = .yes ∧ qualification check_51c0390a6eaf_45 e = .yes :=
  review_iff check_51c0390a6eaf_45 e
example : tests check_51c0390a6eaf_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十五条（节选）　对具有公铁水联运、水水中转及综合枢纽功能的公用港区，应当组织编制控制性详细规划，纳入所在地区国土空间规划，严格实施用途管控。
适用语境与履行义务
-/
def check_461c8651c8b6_25 : Rule :=
  ⟨"对具有公铁水联运、水水中转及综合枢纽功能的公用港区", "对具有公铁水联运、水水中转及综合枢纽功能的公用港区", "", "组织编制控制性详细规划，纳入所在地区国土空间规划，严格实施用途管控", .duty⟩
theorem rule_461c8651c8b6_25 (e : Evidence) :
    review check_461c8651c8b6_25 e = outcome check_461c8651c8b6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_461c8651c8b6_25.context = .yes ∧ e.party check_461c8651c8b6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_461c8651c8b6_25.action = .yes ∧ qualification check_461c8651c8b6_25 e = .yes :=
  review_iff check_461c8651c8b6_25 e
example : tests check_461c8651c8b6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十三条（节选）　重要湿地应当依法划入生态保护红线。
限定方式与履行义务
-/
def check_868d250f2187_13 : Rule :=
  ⟨"重要湿地", "重要湿地", "依法", "划入生态保护红线", .duty⟩
theorem rule_868d250f2187_13 (e : Evidence) :
    review check_868d250f2187_13 e = outcome check_868d250f2187_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_868d250f2187_13.context = .yes ∧ e.party check_868d250f2187_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_868d250f2187_13.action = .yes ∧ qualification check_868d250f2187_13 e = .yes :=
  review_iff check_868d250f2187_13 e
example : tests check_868d250f2187_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第九条（节选）　新开发建设项目，建设单位应当按照规划要求配置物业服务用房。
适用语境与履行义务
-/
def check_c8b7975faa86_9 : Rule :=
  ⟨"新开发建设项目", "建设单位", "", "按照规划要求配置物业服务用房", .duty⟩
theorem rule_c8b7975faa86_9 (e : Evidence) :
    review check_c8b7975faa86_9 e = outcome check_c8b7975faa86_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8b7975faa86_9.context = .yes ∧ e.party check_c8b7975faa86_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8b7975faa86_9.action = .yes ∧ qualification check_c8b7975faa86_9 e = .yes :=
  review_iff check_c8b7975faa86_9 e
example : tests check_c8b7975faa86_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
