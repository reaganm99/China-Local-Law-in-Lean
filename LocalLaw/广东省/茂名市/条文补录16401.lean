import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第四十五条（节选）　列入常务委员会会议第二次、第三次审议的地方性法规案，由市人民代表大会法制委员会根据常务委员会组成人员、市人民代表大会有关的专门委员会的审议意见或者常务委员会有关的工作机构的初步审查意见和各方面提出的意见，对地方性法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿，对法规草案主要内容作出修改和重要的不同意见应当在修改情况报告或者审议结果报告中予以说明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ef6133525b40_45 : Rule :=
  ⟨"列入常务委员会会议第二次、第三次审议的地方性法规案，由市人民代表大会法制委员会根据常务委员会组成人员、市人民代表大会有关的专门委员会的审议意见或者常务委员会有关的工作机构的初步审查意见和各方面提出的意见，对地方性法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿", "对法规草案主要内容作出修改和重要的不同意见", "", "在修改情况报告或者审议结果报告中予以说明", .duty⟩
theorem rule_ef6133525b40_45 (e : Evidence) :
    review check_ef6133525b40_45 e = outcome check_ef6133525b40_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef6133525b40_45.context = .yes ∧ e.party check_ef6133525b40_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef6133525b40_45.action = .yes ∧ qualification check_ef6133525b40_45 e = .yes :=
  review_iff check_ef6133525b40_45 e
example : tests check_ef6133525b40_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第三十五条（节选）　人均土地少、不能保障一户拥有一处宅基地的地区，区（县级市）人民政府在充分尊重农村村民意愿的基础上，可以采取相对集中统建、多户联建等措施，推广农民公寓式住宅，保障农村村民户有所居。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_666a5303770d_35 : Rule :=
  ⟨"人均土地少、不能保障一户拥有一处宅基地的地区，区（县级市）人民政府在充分尊重农村村民意愿的基础上，", "本分句依上下文确定的适用主体", "", "采取相对集中统建、多户联建等措施，推广农民公寓式住宅，保障农村村民户有所居", .choice⟩
theorem rule_666a5303770d_35 (e : Evidence) :
    review check_666a5303770d_35 e = outcome check_666a5303770d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_666a5303770d_35.context = .yes ∧ e.party check_666a5303770d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_666a5303770d_35.action = .yes ∧ qualification check_666a5303770d_35 e = .yes :=
  review_iff check_666a5303770d_35 e
example : tests check_666a5303770d_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第三十四条（节选）　市人民政府、高州市人民政府及其有关部门可以将其行使的行政处罚权委托高州水库管理机构行使。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a7ad57ee3bcb_34 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府、高州市人民政府及其有关部门", "", "将其行使的行政处罚权委托高州水库管理机构行使", .choice⟩
theorem rule_a7ad57ee3bcb_34 (e : Evidence) :
    review check_a7ad57ee3bcb_34 e = outcome check_a7ad57ee3bcb_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7ad57ee3bcb_34.context = .yes ∧ e.party check_a7ad57ee3bcb_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7ad57ee3bcb_34.action = .yes ∧ qualification check_a7ad57ee3bcb_34 e = .yes :=
  review_iff check_a7ad57ee3bcb_34 e
example : tests check_a7ad57ee3bcb_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
