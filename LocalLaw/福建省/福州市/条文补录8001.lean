import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第十四条（节选）　除国家另有规定外，凡涉及进出口许可证管理的货物，从境外运入保税区或从保税区运往境外时，免领许可证；
另有规定例外核对
-/
def check_de36b2fe3259_14 : Rule :=
  ⟨"除", "国家另有规定", "外，凡涉及进出口许可证管理的货物，从境外运入保税区或从保税区运往境外时，免领许可证", .state, [], false⟩
theorem rule_de36b2fe3259_14 (e : Evidence) :
    review check_de36b2fe3259_14 e = branch check_de36b2fe3259_14 ↔ matched check_de36b2fe3259_14 e :=
  branch_iff check_de36b2fe3259_14 e
example : tests check_de36b2fe3259_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第二十四条（节选）　除国家另有规定外，企业生产的产品运往境外时，免征关税和生产环节的增值税、消费税或退还已征的增值税、消费税；
另有规定例外核对
-/
def check_de36b2fe3259_24 : Rule :=
  ⟨"除", "国家另有规定", "外，企业生产的产品运往境外时，免征关税和生产环节的增值税、消费税或退还已征的增值税、消费税", .state, [], false⟩
theorem rule_de36b2fe3259_24 (e : Evidence) :
    review check_de36b2fe3259_24 e = branch check_de36b2fe3259_24 ↔ matched check_de36b2fe3259_24 e :=
  branch_iff check_de36b2fe3259_24 e
example : tests check_de36b2fe3259_24 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
