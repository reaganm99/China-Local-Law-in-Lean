import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第三十三条（节选）　市、县（区、市）人民政府文化和旅游主管部门应当会同公安、市场监督管理、交通运输、城市管理等有关部门，建立健全文化旅游综合协调、执法信息共享、投诉快速反应等监管机制，依法对文化旅游市场规范管理和服务质量开展监督检查，查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e7beb315855_33 : Rule :=
  ⟨"市、县（区、市）人民政府文化和旅游主管部门", "市、县（区、市）人民政府文化和旅游主管部门", "", "会同公安、市场监督管理、交通运输、城市管理等有关部门，建立健全文化旅游综合协调、执法信息共享、投诉快速反应等监管机制，依法对文化旅游市场规范管理和服务质量开展监督检查，查处违法行为", .duty⟩
theorem rule_1e7beb315855_33 (e : Evidence) :
    review check_1e7beb315855_33 e = outcome check_1e7beb315855_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e7beb315855_33.context = .yes ∧ e.party check_1e7beb315855_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e7beb315855_33.action = .yes ∧ qualification check_1e7beb315855_33 e = .yes :=
  review_iff check_1e7beb315855_33 e
example : tests check_1e7beb315855_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十六条（节选）　常务委员会工作机构应当根据法律、行政法规及自治区地方性法规的制定、修改和废止情况，以及本市地方性法规执法检查、立法后评估的情况等，对已经施行的地方性法规进行研究，及时提出修改、废止有关的地方性法规的建议；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9885e79679d_66 : Rule :=
  ⟨"常务委员会工作机构", "常务委员会工作机构", "", "根据法律、行政法规及自治区地方性法规的制定、修改和废止情况，以及本市地方性法规执法检查、立法后评估的情况等，对已经施行的地方性法规进行研究，及时提出修改、废止有关的地方性法规的建议", .duty⟩
theorem rule_c9885e79679d_66 (e : Evidence) :
    review check_c9885e79679d_66 e = outcome check_c9885e79679d_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9885e79679d_66.context = .yes ∧ e.party check_c9885e79679d_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9885e79679d_66.action = .yes ∧ qualification check_c9885e79679d_66 e = .yes :=
  review_iff check_c9885e79679d_66 e
example : tests check_c9885e79679d_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十九条（节选）　上位法已经废止的法规，不得再提请列入立法项目。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9885e79679d_69 : Rule :=
  ⟨"上位法已经废止的法规，", "本分句依上下文确定的适用主体", "", "再提请列入立法项目", .ban⟩
theorem rule_c9885e79679d_69 (e : Evidence) :
    review check_c9885e79679d_69 e = outcome check_c9885e79679d_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9885e79679d_69.context = .yes ∧ e.party check_c9885e79679d_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9885e79679d_69.action = .yes ∧ qualification check_c9885e79679d_69 e = .yes :=
  review_iff check_c9885e79679d_69 e
example : tests check_c9885e79679d_69 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
