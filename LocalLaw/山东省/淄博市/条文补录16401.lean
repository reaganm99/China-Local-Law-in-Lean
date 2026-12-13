import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十六条（节选）　医疗废物、废弃电器电子产品、动物尸体等，按照国家有关规定进行处理，严禁混入生活垃圾和进入生活垃圾处理场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a8d377d02356_26 : Rule :=
  ⟨"医疗废物、废弃电器电子产品、动物尸体等，按照国家有关规定进行处理，", "本分句依上下文确定的适用主体", "", "混入生活垃圾和进入生活垃圾处理场所", .ban⟩
theorem rule_a8d377d02356_26 (e : Evidence) :
    review check_a8d377d02356_26 e = outcome check_a8d377d02356_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8d377d02356_26.context = .yes ∧ e.party check_a8d377d02356_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8d377d02356_26.action = .yes ∧ qualification check_a8d377d02356_26 e = .yes :=
  review_iff check_a8d377d02356_26 e
example : tests check_a8d377d02356_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三十九条（节选）　属于备案类的项目，招标人可以自行决定不再招标。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c4f65ec0abb4_39 : Rule :=
  ⟨"属于备案类的项目，招标人", "本分句依上下文确定的适用主体", "", "自行决定不再招标", .choice⟩
theorem rule_c4f65ec0abb4_39 (e : Evidence) :
    review check_c4f65ec0abb4_39 e = outcome check_c4f65ec0abb4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4f65ec0abb4_39.context = .yes ∧ e.party check_c4f65ec0abb4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4f65ec0abb4_39.action = .yes ∧ qualification check_c4f65ec0abb4_39 e = .yes :=
  review_iff check_c4f65ec0abb4_39 e
example : tests check_c4f65ec0abb4_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十五条（节选）　在本辖区内发生火灾时，应当保护火灾现场，协助调查火灾原因。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7e20130375a1_15 : Rule :=
  ⟨"在本辖区内发生火灾时，", "本分句依上下文确定的适用主体", "", "保护火灾现场，协助调查火灾原因", .duty⟩
theorem rule_7e20130375a1_15 (e : Evidence) :
    review check_7e20130375a1_15 e = outcome check_7e20130375a1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e20130375a1_15.context = .yes ∧ e.party check_7e20130375a1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e20130375a1_15.action = .yes ∧ qualification check_7e20130375a1_15 e = .yes :=
  review_iff check_7e20130375a1_15 e
example : tests check_7e20130375a1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第五条（节选）　重大节日、重污染天气应急响应期间应当加大宣传力度。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61b347cb2aa0_5 : Rule :=
  ⟨"重大节日、重污染天气应急响应期间", "本分句依上下文确定的适用主体", "", "加大宣传力度", .duty⟩
theorem rule_61b347cb2aa0_5 (e : Evidence) :
    review check_61b347cb2aa0_5 e = outcome check_61b347cb2aa0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_61b347cb2aa0_5.context = .yes ∧ e.party check_61b347cb2aa0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61b347cb2aa0_5.action = .yes ∧ qualification check_61b347cb2aa0_5 e = .yes :=
  review_iff check_61b347cb2aa0_5 e
example : tests check_61b347cb2aa0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
