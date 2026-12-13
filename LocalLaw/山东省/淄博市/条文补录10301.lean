import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十九条（节选）　非农业建设临时使用基本农田的，应当按照该土地前三年平均年产值确定和支付临时使用土地补偿费，并应当在临时用地期满后三个月内恢复原种植条件。
义务和义务分句分别核对
-/
def check_ec16154cc421_19 : Rule :=
  ⟨⟨"非农业建设临时使用基本农田的，", .duty, "按照该土地前三年平均年产值确定和支付临时使用土地补偿费"⟩, ⟨"并", .duty, "在临时用地期满后三个月内恢复原种植条件"⟩⟩
theorem rule_ec16154cc421_19 (a b : Evidence) :
    verified check_ec16154cc421_19.first a (review check_ec16154cc421_19 a b).1 ∧
    verified check_ec16154cc421_19.second b (review check_ec16154cc421_19 a b).2 :=
  verified_pair check_ec16154cc421_19 a b
example : tests check_ec16154cc421_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十一条（节选）　因城市规划、建设、管理等公共利益需要拆除户外广告设施的，区县城市管理主管部门应当书面通知设置人限期拆除,并撤回大型户外广告设置许可；给设置人造成的经济损失，应当依法给予补偿。
义务和义务分句分别核对
-/
def check_1c37f3c31ecf_21 : Rule :=
  ⟨⟨"因城市规划、建设、管理等公共利益需要拆除户外广告设施的，区县城市管理主管部门", .duty, "书面通知设置人限期拆除,并撤回大型户外广告设置许可"⟩, ⟨"给设置人造成的经济损失，", .duty, "依法给予补偿"⟩⟩
theorem rule_1c37f3c31ecf_21 (a b : Evidence) :
    verified check_1c37f3c31ecf_21.first a (review check_1c37f3c31ecf_21 a b).1 ∧
    verified check_1c37f3c31ecf_21.second b (review check_1c37f3c31ecf_21 a b).2 :=
  verified_pair check_1c37f3c31ecf_21 a b
example : tests check_1c37f3c31ecf_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
