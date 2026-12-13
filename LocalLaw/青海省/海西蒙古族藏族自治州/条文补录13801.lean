import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十一条（节选）　州、县（市）人民政府、大柴旦行委应当支持“天文科幻＋文化旅游”的新兴业态发展，打造天文科技、科普教育、科幻采风等旅游产品，运用生态场景、互动体验、现代科技等方式传播生态文明理念，推动生态旅游与天文科普、天文研学融合发展。
适用语境与履行义务
-/
def check_4c63a627c2ee_31 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委", "州、县（市）人民政府、大柴旦行委", "", "支持“天文科幻＋文化旅游”的新兴业态发展，打造天文科技、科普教育、科幻采风等旅游产品，运用生态场景、互动体验、现代科技等方式传播生态文明理念，推动生态旅游与天文科普、天文研学融合发展", .duty⟩
theorem rule_4c63a627c2ee_31 (e : Evidence) :
    review check_4c63a627c2ee_31 e = outcome check_4c63a627c2ee_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c63a627c2ee_31.context = .yes ∧ e.party check_4c63a627c2ee_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c63a627c2ee_31.action = .yes ∧ qualification check_4c63a627c2ee_31 e = .yes :=
  review_iff check_4c63a627c2ee_31 e
example : tests check_4c63a627c2ee_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第十五条（节选）　县（市）人民政府，大柴旦行政委员会、乡（镇）人民政府、街道办事处应当引导村（居）民委员会推广“村规民约、居民公约积分制管理”“文明积分”的奖励模式，建立健全移风易俗表彰奖励和关爱帮扶制度。
适用语境与履行义务
-/
def check_23e49bfa13ee_15 : Rule :=
  ⟨"县（市）人民政府", "大柴旦行政委员会、乡（镇）人民政府、街道办事处", "", "引导村（居）民委员会推广“村规民约、居民公约积分制管理”“文明积分”的奖励模式，建立健全移风易俗表彰奖励和关爱帮扶制度", .duty⟩
theorem rule_23e49bfa13ee_15 (e : Evidence) :
    review check_23e49bfa13ee_15 e = outcome check_23e49bfa13ee_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e49bfa13ee_15.context = .yes ∧ e.party check_23e49bfa13ee_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e49bfa13ee_15.action = .yes ∧ qualification check_23e49bfa13ee_15 e = .yes :=
  review_iff check_23e49bfa13ee_15 e
example : tests check_23e49bfa13ee_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
