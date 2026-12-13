import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第三条（节选）　公路的发展应遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护并重的原则。
并重原则与两端核对
-/
def check_847340ced319_3 : Rule :=
  ⟨"公路的发展应遵循", "建设改造", "养护", .equalWeight⟩
theorem rule_847340ced319_3 (e : Evidence) :
    review check_847340ced319_3 e = .matched ↔ confirmed check_847340ced319_3 e :=
  matched_iff check_847340ced319_3 e
example : tests check_847340ced319_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第五条（节选）　水利工程管理实行统一管理和分级管理相结合，
协同原则与两端核对
-/
def check_8db6c6f9919e_5 : Rule :=
  ⟨"水利工程管理实行", "统一管理", "分级管理", .combine⟩
theorem rule_8db6c6f9919e_5 (e : Evidence) :
    review check_8db6c6f9919e_5 e = .matched ↔ confirmed check_8db6c6f9919e_5 e :=
  matched_iff check_8db6c6f9919e_5 e
example : tests check_8db6c6f9919e_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第九十九条（节选）　市场监督管理、卫生健康、农业农村等部门，应当坚持服务与管理相结合，
协同原则与两端核对
-/
def check_0060519ef94d_99 : Rule :=
  ⟨"市场监督管理、卫生健康、农业农村等部门，应当坚持", "服务", "管理", .combine⟩
theorem rule_0060519ef94d_99 (e : Evidence) :
    review check_0060519ef94d_99 e = .matched ↔ confirmed check_0060519ef94d_99 e :=
  matched_iff check_0060519ef94d_99 e
example : tests check_0060519ef94d_99 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
