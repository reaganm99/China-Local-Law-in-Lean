import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十二条（节选）　市、县（市、区）文物行政主管部门对新发现的旧石器时代遗址应当开展调查研究，收集相关材料，充分听取专家和公众意见，召集专门会议研究并作出书面认定。
适用语境与履行义务
-/
def check_751e73347d25_12 : Rule :=
  ⟨"市、县（市、区）文物行政主管部门对新发现的旧石器时代遗址", "市、县（市、区）文物行政主管部门对新发现的旧石器时代遗址", "", "开展调查研究，收集相关材料，充分听取专家和公众意见，召集专门会议研究并作出书面认定", .duty⟩
theorem rule_751e73347d25_12 (e : Evidence) :
    review check_751e73347d25_12 e = outcome check_751e73347d25_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_751e73347d25_12.context = .yes ∧ e.party check_751e73347d25_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751e73347d25_12.action = .yes ∧ qualification check_751e73347d25_12 e = .yes :=
  review_iff check_751e73347d25_12 e
example : tests check_751e73347d25_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县（市、区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
限定方式与选择办理
-/
def check_a34a827487c2_62 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会", "县（市、区）人民代表大会常务委员会", "书面", "向市人民代表大会常务委员会提出地方性法规解释要求", .choice⟩
theorem rule_a34a827487c2_62 (e : Evidence) :
    review check_a34a827487c2_62 e = outcome check_a34a827487c2_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34a827487c2_62.context = .yes ∧ e.party check_a34a827487c2_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34a827487c2_62.action = .yes ∧ qualification check_a34a827487c2_62 e = .yes :=
  review_iff check_a34a827487c2_62 e
example : tests check_a34a827487c2_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
