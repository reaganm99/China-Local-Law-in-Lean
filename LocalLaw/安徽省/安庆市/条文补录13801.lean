import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第九条（节选）　国家工作人员、先进模范人物、社会公众人物等应当在文明行为促进工作中发挥表率作用。
适用语境与履行义务
-/
def check_85609d084b91_9 : Rule :=
  ⟨"国家工作人员、先进模范人物、社会公众人物等", "国家工作人员、先进模范人物、社会公众人物等", "", "在文明行为促进工作中发挥表率作用", .duty⟩
theorem rule_85609d084b91_9 (e : Evidence) :
    review check_85609d084b91_9 e = outcome check_85609d084b91_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_85609d084b91_9.context = .yes ∧ e.party check_85609d084b91_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85609d084b91_9.action = .yes ∧ qualification check_85609d084b91_9 e = .yes :=
  review_iff check_85609d084b91_9 e
example : tests check_85609d084b91_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十五条（节选）　网络运营者应当文明办网，依法依规经营，规范管理传播渠道，防止有害信息传播，协同构建文明网络环境。
适用语境与履行义务
-/
def check_85609d084b91_15 : Rule :=
  ⟨"网络运营者", "网络运营者", "", "文明办网，依法依规经营，规范管理传播渠道，防止有害信息传播，协同构建文明网络环境", .duty⟩
theorem rule_85609d084b91_15 (e : Evidence) :
    review check_85609d084b91_15 e = outcome check_85609d084b91_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_85609d084b91_15.context = .yes ∧ e.party check_85609d084b91_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85609d084b91_15.action = .yes ∧ qualification check_85609d084b91_15 e = .yes :=
  review_iff check_85609d084b91_15 e
example : tests check_85609d084b91_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第十六条（节选）　在本市生产、使用的重型柴油车，应当配置远程排放管理车载终端，并与市级生态环境部门联网。
适用语境与履行义务
-/
def check_610e69c3c7a6_16 : Rule :=
  ⟨"在本市生产、使用的重型柴油车", "在本市生产、使用的重型柴油车", "", "配置远程排放管理车载终端，并与市级生态环境部门联网", .duty⟩
theorem rule_610e69c3c7a6_16 (e : Evidence) :
    review check_610e69c3c7a6_16 e = outcome check_610e69c3c7a6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_610e69c3c7a6_16.context = .yes ∧ e.party check_610e69c3c7a6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_610e69c3c7a6_16.action = .yes ∧ qualification check_610e69c3c7a6_16 e = .yes :=
  review_iff check_610e69c3c7a6_16 e
example : tests check_610e69c3c7a6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
