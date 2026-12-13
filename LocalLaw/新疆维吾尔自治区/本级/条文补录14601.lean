import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第三条（节选）　自治区各级国家机关和组织应当予以高度重视，切实尊重代表的权利，认真研究办理代表建议并按照规定时限答复代表。
适用语境与履行义务
-/
def check_2f7eb99c2b52_3 : Rule :=
  ⟨"自治区各级国家机关和组织", "自治区各级国家机关和组织", "", "予以高度重视，切实尊重代表的权利，认真研究办理代表建议并按照规定时限答复代表", .duty⟩
theorem rule_2f7eb99c2b52_3 (e : Evidence) :
    review check_2f7eb99c2b52_3 e = outcome check_2f7eb99c2b52_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f7eb99c2b52_3.context = .yes ∧ e.party check_2f7eb99c2b52_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f7eb99c2b52_3.action = .yes ∧ qualification check_2f7eb99c2b52_3 e = .yes :=
  review_iff check_2f7eb99c2b52_3 e
example : tests check_2f7eb99c2b52_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十四条（节选）　监察机关应当宣传监察以及预防职务违法犯罪等相关法律法规，通过党风廉政教育月活动、汇编典型案例、举办廉政教育展、组织党纪法规和德廉知识学习测试等形式，开展反腐倡廉法治宣传教育。
适用语境与履行义务
-/
def check_ac328a986f09_14 : Rule :=
  ⟨"监察机关", "监察机关", "", "宣传监察以及预防职务违法犯罪等相关法律法规，通过党风廉政教育月活动、汇编典型案例、举办廉政教育展、组织党纪法规和德廉知识学习测试等形式，开展反腐倡廉法治宣传教育", .duty⟩
theorem rule_ac328a986f09_14 (e : Evidence) :
    review check_ac328a986f09_14 e = outcome check_ac328a986f09_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac328a986f09_14.context = .yes ∧ e.party check_ac328a986f09_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac328a986f09_14.action = .yes ∧ qualification check_ac328a986f09_14 e = .yes :=
  review_iff check_ac328a986f09_14 e
example : tests check_ac328a986f09_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
