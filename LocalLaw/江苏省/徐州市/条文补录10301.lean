import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第十七条（节选）　河长制湖长制办事机构应当拓宽公众参与渠道，可以组织招募护河护湖监督员和志愿者等参与河湖的保护和宣传。
义务和选项分句分别核对
-/
def check_1e49854159e3_17 : Rule :=
  ⟨⟨"河长制湖长制办事机构", .duty, "拓宽公众参与渠道"⟩, ⟨"", .option, "组织招募护河护湖监督员和志愿者等参与河湖的保护和宣传"⟩⟩
theorem rule_1e49854159e3_17 (a b : Evidence) :
    verified check_1e49854159e3_17.first a (review check_1e49854159e3_17 a b).1 ∧
    verified check_1e49854159e3_17.second b (review check_1e49854159e3_17 a b).2 :=
  verified_pair check_1e49854159e3_17 a b
example : tests check_1e49854159e3_17 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十四条（节选）　水行政主管部门应当培育河湖保洁养护市场，可以通过政府购买服务的方式，逐步实行河湖保洁养护市场化，提高河湖管护效能。
义务和选项分句分别核对
-/
def check_1e49854159e3_24 : Rule :=
  ⟨⟨"水行政主管部门", .duty, "培育河湖保洁养护市场"⟩, ⟨"", .option, "通过政府购买服务的方式，逐步实行河湖保洁养护市场化，提高河湖管护效能"⟩⟩
theorem rule_1e49854159e3_24 (a b : Evidence) :
    verified check_1e49854159e3_24.first a (review check_1e49854159e3_24 a b).1 ∧
    verified check_1e49854159e3_24.second b (review check_1e49854159e3_24 a b).2 :=
  verified_pair check_1e49854159e3_24 a b
example : tests check_1e49854159e3_24 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第四十五条（节选）　建设项目占用水域的，应当根据被占用水域的面积、容积和功能，采取功能补救措施或者建设等效替代水域工程，水行政主管部门应当对其水域占补平衡方案进行论证审查。
义务和义务分句分别核对
-/
def check_1e49854159e3_45 : Rule :=
  ⟨⟨"建设项目占用水域的，", .duty, "根据被占用水域的面积、容积和功能，采取功能补救措施或者建设等效替代水域工程"⟩, ⟨"水行政主管部门", .duty, "对其水域占补平衡方案进行论证审查"⟩⟩
theorem rule_1e49854159e3_45 (a b : Evidence) :
    verified check_1e49854159e3_45.first a (review check_1e49854159e3_45 a b).1 ∧
    verified check_1e49854159e3_45.second b (review check_1e49854159e3_45 a b).2 :=
  verified_pair check_1e49854159e3_45 a b
example : tests check_1e49854159e3_45 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
