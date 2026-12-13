import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第三十八条（节选）　建筑垃圾运输车辆进入固定消纳场或者临时消纳场地，应当服从场地管理人员的指挥，按要求倾卸，不得带泥驶出。
义务和禁令分句分别核对
-/
def check_56daf865b7ca_38 : Rule :=
  ⟨⟨"建筑垃圾运输车辆进入固定消纳场或者临时消纳场地，", .duty, "服从场地管理人员的指挥，按要求倾卸"⟩, ⟨"", .ban, "带泥驶出"⟩⟩
theorem rule_56daf865b7ca_38 (a b : Evidence) :
    verified check_56daf865b7ca_38.first a (review check_56daf865b7ca_38 a b).1 ∧
    verified check_56daf865b7ca_38.second b (review check_56daf865b7ca_38 a b).2 :=
  verified_pair check_56daf865b7ca_38 a b
example : tests check_56daf865b7ca_38 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十六条（节选）　禁止假冒、伪造、租赁、买卖食用农产品质量安全认证证书或标志，禁止超范围使用认证证书或标志。
禁令和禁令分句分别核对
-/
def check_1c42001855f0_16 : Rule :=
  ⟨⟨"", .ban, "假冒、伪造、租赁、买卖食用农产品质量安全认证证书或标志"⟩, ⟨"", .ban, "超范围使用认证证书或标志"⟩⟩
theorem rule_1c42001855f0_16 (a b : Evidence) :
    verified check_1c42001855f0_16.first a (review check_1c42001855f0_16 a b).1 ∧
    verified check_1c42001855f0_16.second b (review check_1c42001855f0_16 a b).2 :=
  verified_pair check_1c42001855f0_16 a b
example : tests check_1c42001855f0_16 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
