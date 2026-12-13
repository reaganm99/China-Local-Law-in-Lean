import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十三条（节选）　业主共有的电梯，未委托他人管理的，共有人应当协商确定管理责任人；协商不成的，电梯所在地的乡（镇）人民政府、街道办事处、开发区（集聚区、园区）管理机构应当会同县级特种设备安全监督管理部门指导、协调业主确定管理责任人。
义务和义务分句分别核对
-/
def check_8fe19cdc3d45_13 : Rule :=
  ⟨⟨"业主共有的电梯，未委托他人管理的，共有人", .duty, "协商确定管理责任人"⟩, ⟨"协商不成的，电梯所在地的乡（镇）人民政府、街道办事处、开发区（集聚区、园区）管理机构", .duty, "会同县级特种设备安全监督管理部门指导、协调业主确定管理责任人"⟩⟩
theorem rule_8fe19cdc3d45_13 (a b : Evidence) :
    verified check_8fe19cdc3d45_13.first a (review check_8fe19cdc3d45_13 a b).1 ∧
    verified check_8fe19cdc3d45_13.second b (review check_8fe19cdc3d45_13 a b).2 :=
  verified_pair check_8fe19cdc3d45_13 a b
example : tests check_8fe19cdc3d45_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
