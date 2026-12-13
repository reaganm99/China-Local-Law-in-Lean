import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第三条（节选）　城市市容和环境卫生工作实行统一领导、分级负责、各司其职、专业队伍管理与社会参与相结合、义务劳动与有偿服务相结合的原则。
协同原则与两端核对
-/
def check_210b5451dcb0_3 : Rule :=
  ⟨"城市市容和环境卫生工作实行", "义务劳动", "有偿服务", .combine⟩
theorem rule_210b5451dcb0_3 (e : Evidence) :
    review check_210b5451dcb0_3 e = .matched ↔ confirmed check_210b5451dcb0_3 e :=
  matched_iff check_210b5451dcb0_3 e
example : tests check_210b5451dcb0_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
