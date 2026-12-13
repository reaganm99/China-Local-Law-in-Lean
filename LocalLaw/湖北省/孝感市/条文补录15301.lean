import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十八条（节选）　新建、改建、扩建交通客运换乘场站、中小学校、医院以及其他客流集中的公共场所，应当在项目用地范围内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eda5b6702c72_18 : Rule :=
  ⟨"新建、改建、扩建交通客运换乘场站、中小学校、医院以及其他客流集中的公共场所，", "本分句依上下文确定的适用主体", "", "在项目用地范围内设置落客区，用于机动车临时停靠上下乘客，并与主体工程同步交付使用", .duty⟩
theorem rule_eda5b6702c72_18 (e : Evidence) :
    review check_eda5b6702c72_18 e = outcome check_eda5b6702c72_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_eda5b6702c72_18.context = .yes ∧ e.party check_eda5b6702c72_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eda5b6702c72_18.action = .yes ∧ qualification check_eda5b6702c72_18 e = .yes :=
  review_iff check_eda5b6702c72_18 e
example : tests check_eda5b6702c72_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第三十七条（节选）　本市所辖县（市）人民政府所在地规划区内停车场的建设和管理，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eda5b6702c72_37 : Rule :=
  ⟨"本市所辖县（市）人民政府所在地规划区内停车场的建设和管理，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_eda5b6702c72_37 (e : Evidence) :
    review check_eda5b6702c72_37 e = outcome check_eda5b6702c72_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_eda5b6702c72_37.context = .yes ∧ e.party check_eda5b6702c72_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eda5b6702c72_37.action = .yes ∧ qualification check_eda5b6702c72_37 e = .yes :=
  review_iff check_eda5b6702c72_37 e
example : tests check_eda5b6702c72_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十九条（节选）　县（市、区）交通运输部门应当建立健全农村公路养护管理制度，加强检查监督，提高养护工作质效，保障农村公路完好、安全和畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_755d4a1cd18f_19 : Rule :=
  ⟨"县（市、区）交通运输部门", "县（市、区）交通运输部门", "", "建立健全农村公路养护管理制度，加强检查监督，提高养护工作质效，保障农村公路完好、安全和畅通", .duty⟩
theorem rule_755d4a1cd18f_19 (e : Evidence) :
    review check_755d4a1cd18f_19 e = outcome check_755d4a1cd18f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_755d4a1cd18f_19.context = .yes ∧ e.party check_755d4a1cd18f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_755d4a1cd18f_19.action = .yes ∧ qualification check_755d4a1cd18f_19 e = .yes :=
  review_iff check_755d4a1cd18f_19 e
example : tests check_755d4a1cd18f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第五十五条（节选）　公安机关可以向城市管理主管部门派驻执勤力量，协助做好城市管理综合执法工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43dd72750018_55 : Rule :=
  ⟨"公安机关", "公安机关", "", "向城市管理主管部门派驻执勤力量，协助做好城市管理综合执法工作", .choice⟩
theorem rule_43dd72750018_55 (e : Evidence) :
    review check_43dd72750018_55 e = outcome check_43dd72750018_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_43dd72750018_55.context = .yes ∧ e.party check_43dd72750018_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43dd72750018_55.action = .yes ∧ qualification check_43dd72750018_55 e = .yes :=
  review_iff check_43dd72750018_55 e
example : tests check_43dd72750018_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
