import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第十八条（节选）　市、县（市、区）人民政府水行政主管部门对取用水总量已经达到或者超过控制指标的区域，应当暂停审批建设项目新增取水；对取用水总量接近控制指标的区域，应当限制审批建设项目新增取水。
义务和义务分句分别核对
-/
def check_df40b98d88bb_18 : Rule :=
  ⟨⟨"市、县（市、区）人民政府水行政主管部门对取用水总量已经达到或者超过控制指标的区域，", .duty, "暂停审批建设项目新增取水"⟩, ⟨"对取用水总量接近控制指标的区域，", .duty, "限制审批建设项目新增取水"⟩⟩
theorem rule_df40b98d88bb_18 (a b : Evidence) :
    verified check_df40b98d88bb_18.first a (review check_df40b98d88bb_18 a b).1 ∧
    verified check_df40b98d88bb_18.second b (review check_df40b98d88bb_18 a b).2 :=
  verified_pair check_df40b98d88bb_18 a b
example : tests check_df40b98d88bb_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
