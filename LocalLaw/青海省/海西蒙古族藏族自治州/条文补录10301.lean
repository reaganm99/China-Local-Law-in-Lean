import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十三条（节选）　兴建大、中型蓄水工程，应当经州人民政府水行政主管部门审核，报国务院或者省人民政府水行政主管部门批准；兴建小型取水、蓄水工程，应当经州人民政府水行政主管部门审核批准。
义务和义务分句分别核对
-/
def check_0c97cf09bbbb_13 : Rule :=
  ⟨⟨"兴建大、中型蓄水工程，", .duty, "经州人民政府水行政主管部门审核，报国务院或者省人民政府水行政主管部门批准"⟩, ⟨"兴建小型取水、蓄水工程，", .duty, "经州人民政府水行政主管部门审核批准"⟩⟩
theorem rule_0c97cf09bbbb_13 (a b : Evidence) :
    verified check_0c97cf09bbbb_13.first a (review check_0c97cf09bbbb_13 a b).1 ∧
    verified check_0c97cf09bbbb_13.second b (review check_0c97cf09bbbb_13 a b).2 :=
  verified_pair check_0c97cf09bbbb_13 a b
example : tests check_0c97cf09bbbb_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
