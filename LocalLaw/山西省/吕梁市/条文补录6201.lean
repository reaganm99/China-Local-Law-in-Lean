import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第七条（节选）　市、县（市、区）人民政府应当优先发展公共交通，
履行方式限定核对
-/
def check_c0ab153d938a_7 : Rule :=
  ⟨"市、县（市、区）人民政府应当", "发展公共交通", .priority, none⟩
theorem rule_c0ab153d938a_7 (e : Evidence) :
    review check_c0ab153d938a_7 e = .met ↔ fulfilled check_c0ab153d938a_7 e :=
  met_iff check_c0ab153d938a_7 e
example : tests check_c0ab153d938a_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文节选
第七条（节选）　申请人应当书面承诺该经营场所合法、质量安全符合有关规定，
履行方式限定核对
-/
def check_5dbc1ac5490f_7 : Rule :=
  ⟨"申请人应当", "承诺该经营场所合法、质量安全符合有关规定", .written, none⟩
theorem rule_5dbc1ac5490f_7 (e : Evidence) :
    review check_5dbc1ac5490f_7 e = .met ↔ fulfilled check_5dbc1ac5490f_7 e :=
  met_iff check_5dbc1ac5490f_7 e
example : tests check_5dbc1ac5490f_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
