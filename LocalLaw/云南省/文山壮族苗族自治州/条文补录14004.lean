import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第二十三条（节选）　县（市）人民政府应当建立或者设立犬只收容留检场所，由综合行政执法部门负责监督管理，
明示承办与办理环节
-/
def check_448475a3e855_23 : Rule :=
  ⟨"县（市）人民政府应当建立或者设立犬只收容留检场所，", false, .department, "综合行政执法部门", .supervision, "负责监督管理"⟩
theorem rule_448475a3e855_23 (e : Evidence) :
    review check_448475a3e855_23 e = .matched ↔ confirmed check_448475a3e855_23 e :=
  matched_iff check_448475a3e855_23 e
example : tests check_448475a3e855_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
