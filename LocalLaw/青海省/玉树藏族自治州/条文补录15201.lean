import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第三条（节选）　无废城市建设应当坚持生态优先、绿色发展，政府主导、公众参与，预防为主、系统治理，全域统筹、协同推进，因地制宜、分类施策的原则，构建适应青藏高原高寒高海拔生态脆弱区的固体废物治理体系。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_6fea64d53765_3 : Rule :=
  ⟨"无废城市建设", "无废城市建设", "", "坚持生态优先、绿色发展，政府主导、公众参与，预防为主、系统治理，全域统筹、协同推进，因地制宜、分类施策的原则，构建适应青藏高原高寒高海拔生态脆弱区的固体废物治理体系", .duty⟩
theorem rule_6fea64d53765_3 (e : Evidence) :
    review check_6fea64d53765_3 e = outcome check_6fea64d53765_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fea64d53765_3.context = .yes ∧ e.party check_6fea64d53765_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fea64d53765_3.action = .yes ∧ qualification check_6fea64d53765_3 e = .yes :=
  review_iff check_6fea64d53765_3 e
example : tests check_6fea64d53765_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
