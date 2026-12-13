import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第十三条（节选）　市、县（市、区）水行政主管部门对地下水取用水总量接近控制指标的区域，应当限制审批建设项目新增取用地下水；对地下水取用水总量达到或者超过控制指标的区域，应当暂停审批建设项目新增取用地下水。
义务和义务分句分别核对
-/
def check_399ec06182be_13 : Rule :=
  ⟨⟨"市、县（市、区）水行政主管部门对地下水取用水总量接近控制指标的区域，", .duty, "限制审批建设项目新增取用地下水"⟩, ⟨"对地下水取用水总量达到或者超过控制指标的区域，", .duty, "暂停审批建设项目新增取用地下水"⟩⟩
theorem rule_399ec06182be_13 (a b : Evidence) :
    verified check_399ec06182be_13.first a (review check_399ec06182be_13 a b).1 ∧
    verified check_399ec06182be_13.second b (review check_399ec06182be_13 a b).2 :=
  verified_pair check_399ec06182be_13 a b
example : tests check_399ec06182be_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第十五条（节选）　夫妻应当互相忠实，互相尊重，互相关爱；家庭成员应当敬老爱幼，互相帮助，维护平等、和睦、文明的婚姻家庭关系。
义务和义务分句分别核对
-/
def check_a05c95beddff_15 : Rule :=
  ⟨⟨"夫妻", .duty, "互相忠实，互相尊重，互相关爱"⟩, ⟨"家庭成员", .duty, "敬老爱幼，互相帮助，维护平等、和睦、文明的婚姻家庭关系"⟩⟩
theorem rule_a05c95beddff_15 (a b : Evidence) :
    verified check_a05c95beddff_15.first a (review check_a05c95beddff_15 a b).1 ∧
    verified check_a05c95beddff_15.second b (review check_a05c95beddff_15 a b).2 :=
  verified_pair check_a05c95beddff_15 a b
example : tests check_a05c95beddff_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
