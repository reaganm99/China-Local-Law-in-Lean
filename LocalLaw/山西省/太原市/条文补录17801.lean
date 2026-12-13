import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十四条（节选）　省内其他地、市、县的公民来省城举行集会、游行、示威活动，须经山西省公安厅批准，并应当到太原市公安局办理登记手续。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_833d1365f39a_24 : Rule :=
  ⟨"省内其他地、市、县的公民来省城举行集会、游行、示威活动，须经山西省公安厅批准，并", "本分句依上下文确定的适用主体", "", "到太原市公安局办理登记手续", .duty⟩
theorem rule_833d1365f39a_24 (e : Evidence) :
    review check_833d1365f39a_24 e = outcome check_833d1365f39a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_833d1365f39a_24.context = .yes ∧ e.party check_833d1365f39a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_833d1365f39a_24.action = .yes ∧ qualification check_833d1365f39a_24 e = .yes :=
  review_iff check_833d1365f39a_24 e
example : tests check_833d1365f39a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十九条（节选）　供用热双方发生供热争议的，可以按照供热合同协商解决，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d7fe684ef23_39 : Rule :=
  ⟨"供用热双方发生供热争议的，", "本分句依上下文确定的适用主体", "", "按照供热合同协商解决", .choice⟩
theorem rule_0d7fe684ef23_39 (e : Evidence) :
    review check_0d7fe684ef23_39 e = outcome check_0d7fe684ef23_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d7fe684ef23_39.context = .yes ∧ e.party check_0d7fe684ef23_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d7fe684ef23_39.action = .yes ∧ qualification check_0d7fe684ef23_39 e = .yes :=
  review_iff check_0d7fe684ef23_39 e
example : tests check_0d7fe684ef23_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十条（节选）　城市规划区内的农村建设项目应当按照批准的建设规划实施，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_177735afc76c_40 : Rule :=
  ⟨"本条适用范围与共同条件", "城市规划区内的农村建设项目", "", "按照批准的建设规划实施", .duty⟩
theorem rule_177735afc76c_40 (e : Evidence) :
    review check_177735afc76c_40 e = outcome check_177735afc76c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_177735afc76c_40.context = .yes ∧ e.party check_177735afc76c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_177735afc76c_40.action = .yes ∧ qualification check_177735afc76c_40 e = .yes :=
  review_iff check_177735afc76c_40 e
example : tests check_177735afc76c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十一条（节选）　老年人依法享有的医疗待遇应当得到保障，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8a3ff8ccc4bd_21 : Rule :=
  ⟨"老年人依法享有的医疗待遇", "本分句依上下文确定的适用主体", "", "得到保障", .duty⟩
theorem rule_8a3ff8ccc4bd_21 (e : Evidence) :
    review check_8a3ff8ccc4bd_21 e = outcome check_8a3ff8ccc4bd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a3ff8ccc4bd_21.context = .yes ∧ e.party check_8a3ff8ccc4bd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a3ff8ccc4bd_21.action = .yes ∧ qualification check_8a3ff8ccc4bd_21 e = .yes :=
  review_iff check_8a3ff8ccc4bd_21 e
example : tests check_8a3ff8ccc4bd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
