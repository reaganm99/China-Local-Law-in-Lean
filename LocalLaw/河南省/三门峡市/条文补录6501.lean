import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第三条（节选）　本条例所称山体，是指本市行政区域内的自然山体，具体范围由市人民政府确定。
明示承办与办理环节
-/
def check_1f33dbecf7bf_3 : Rule :=
  ⟨"本条例所称山体，是指本市行政区域内的自然山体，具体范围", false, .government, "市人民政府", .decision, "确定"⟩
theorem rule_1f33dbecf7bf_3 (e : Evidence) :
    review check_1f33dbecf7bf_3 e = .matched ↔ confirmed check_1f33dbecf7bf_3 e :=
  matched_iff check_1f33dbecf7bf_3 e
example : tests check_1f33dbecf7bf_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
