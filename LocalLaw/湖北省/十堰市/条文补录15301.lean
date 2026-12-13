import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十条（节选）　农业农村主管部门应当按照农业农村部公布的禁限用农药名录，规范农药行业管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2fa121d39c19_10 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "", "按照农业农村部公布的禁限用农药名录，规范农药行业管理", .duty⟩
theorem rule_2fa121d39c19_10 (e : Evidence) :
    review check_2fa121d39c19_10 e = outcome check_2fa121d39c19_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fa121d39c19_10.context = .yes ∧ e.party check_2fa121d39c19_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fa121d39c19_10.action = .yes ∧ qualification check_2fa121d39c19_10 e = .yes :=
  review_iff check_2fa121d39c19_10 e
example : tests check_2fa121d39c19_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十三条（节选）　就医者应当文明就医，尊重医学规律，配合开展诊疗活动，依法解决医疗纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a029a726531_13 : Rule :=
  ⟨"就医者", "本分句依上下文确定的适用主体", "", "文明就医，尊重医学规律，配合开展诊疗活动，依法解决医疗纠纷", .duty⟩
theorem rule_5a029a726531_13 (e : Evidence) :
    review check_5a029a726531_13 e = outcome check_5a029a726531_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a029a726531_13.context = .yes ∧ e.party check_5a029a726531_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a029a726531_13.action = .yes ∧ qualification check_5a029a726531_13 e = .yes :=
  review_iff check_5a029a726531_13 e
example : tests check_5a029a726531_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十四条（节选）　加强突发公共卫生事件期间文明行为的规范和引导，单位、个人应当严格执行有关法律法规规定，服从本地区突发公共卫生事件应急指挥机构的统一指挥和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a029a726531_14 : Rule :=
  ⟨"加强突发公共卫生事件期间文明行为的规范和引导", "单位、个人", "", "严格执行有关法律法规规定，服从本地区突发公共卫生事件应急指挥机构的统一指挥和管理", .duty⟩
theorem rule_5a029a726531_14 (e : Evidence) :
    review check_5a029a726531_14 e = outcome check_5a029a726531_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a029a726531_14.context = .yes ∧ e.party check_5a029a726531_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a029a726531_14.action = .yes ∧ qualification check_5a029a726531_14 e = .yes :=
  review_iff check_5a029a726531_14 e
example : tests check_5a029a726531_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
