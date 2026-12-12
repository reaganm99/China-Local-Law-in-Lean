import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第十五条（节选）　环境保护行政主管部门以及其他具有水环境监督管理职责的行政主管部门有权依法对管辖范围内的排污单位和其他生产经营者进行现场检查，被检查单位应当如实反映情况，
履行方式限定核对
-/
def check_91529792f64c_15 : Rule :=
  ⟨"环境保护行政主管部门以及其他具有水环境监督管理职责的行政主管部门有权依法对管辖范围内的排污单位和其他生产经营者进行现场检查，被检查单位应当", "反映情况", .truthful, none⟩
theorem rule_91529792f64c_15 (e : Evidence) :
    review check_91529792f64c_15 e = .met ↔ fulfilled check_91529792f64c_15 e :=
  met_iff check_91529792f64c_15 e
example : tests check_91529792f64c_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
