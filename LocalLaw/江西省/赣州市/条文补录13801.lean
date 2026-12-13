import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十七条（节选）　在尚未开工建设的土地或者其他空地上，不得有擅自倾倒、堆放建筑垃圾（含余土）等行为。
适用语境与禁止行为
-/
def check_cbe634df6daf_17 : Rule :=
  ⟨"在尚未开工建设的土地或者其他空地上", "在尚未开工建设的土地或者其他空地上", "", "有擅自倾倒、堆放建筑垃圾（含余土）等行为", .ban⟩
theorem rule_cbe634df6daf_17 (e : Evidence) :
    review check_cbe634df6daf_17 e = outcome check_cbe634df6daf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbe634df6daf_17.context = .yes ∧ e.party check_cbe634df6daf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbe634df6daf_17.action = .yes ∧ qualification check_cbe634df6daf_17 e = .yes :=
  review_iff check_cbe634df6daf_17 e
example : tests check_cbe634df6daf_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立扬尘污染防治工作举报、投诉制度，向社会公布统一的举报和投诉电话、信箱、邮箱。
适用语境与履行义务
-/
def check_7c48223a669e_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立扬尘污染防治工作举报、投诉制度，向社会公布统一的举报和投诉电话、信箱、邮箱", .duty⟩
theorem rule_7c48223a669e_9 (e : Evidence) :
    review check_7c48223a669e_9 e = outcome check_7c48223a669e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c48223a669e_9.context = .yes ∧ e.party check_7c48223a669e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c48223a669e_9.action = .yes ∧ qualification check_7c48223a669e_9 e = .yes :=
  review_iff check_7c48223a669e_9 e
example : tests check_7c48223a669e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十七条（节选）　在本市献血的高等学校学生自献血之日起一年内，可以凭学生证和献血证免费游览本市各级人民政府投资主办的公园、风景名胜区。
适用语境与选择办理
-/
def check_393ad164f86e_17 : Rule :=
  ⟨"在本市献血的高等学校学生自献血之日起一年内", "在本市献血的高等学校学生自献血之日起一年内", "", "凭学生证和献血证免费游览本市各级人民政府投资主办的公园、风景名胜区", .choice⟩
theorem rule_393ad164f86e_17 (e : Evidence) :
    review check_393ad164f86e_17 e = outcome check_393ad164f86e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_393ad164f86e_17.context = .yes ∧ e.party check_393ad164f86e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_393ad164f86e_17.action = .yes ∧ qualification check_393ad164f86e_17 e = .yes :=
  review_iff check_393ad164f86e_17 e
example : tests check_393ad164f86e_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十条（节选）　各地可以根据实际需要通过设置公益性岗位、购买服务等方式增强网格力量。
适用语境与选择办理
-/
def check_12aaa2da370d_20 : Rule :=
  ⟨"各地", "各地", "", "根据实际需要通过设置公益性岗位、购买服务等方式增强网格力量", .choice⟩
theorem rule_12aaa2da370d_20 (e : Evidence) :
    review check_12aaa2da370d_20 e = outcome check_12aaa2da370d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_12aaa2da370d_20.context = .yes ∧ e.party check_12aaa2da370d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12aaa2da370d_20.action = .yes ∧ qualification check_12aaa2da370d_20 e = .yes :=
  review_iff check_12aaa2da370d_20 e
example : tests check_12aaa2da370d_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
