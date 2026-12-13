import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第三条（节选）　道路停车泊位，是指依法在城市道路范围内统一施划、供社会公众车辆临时停放的场地，包括车行道停车位和人行道停车位。
释义及其明列示例核对
-/
def check_e272a4ac54cd_3 : Rule :=
  ⟨"道路停车泊位", "依法在城市道路范围内统一施划、供社会公众车辆临时停放", "场地", some "车行道停车位和人行道停车位"⟩
theorem rule_e272a4ac54cd_3 (e : Evidence) :
    positive (review check_e272a4ac54cd_3 e) ↔ confirmed check_e272a4ac54cd_3 e :=
  positive_iff check_e272a4ac54cd_3 e
example : tests check_e272a4ac54cd_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
