import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七十一条（节选）　地方性法规解释草案由法制委员会统一审议，
明示承办与办理环节
-/
def check_a4c7a87c16d3_71 : Rule :=
  ⟨"地方性法规解释草案", false, .committee, "法制委员会", .approval, "统一审议"⟩
theorem rule_a4c7a87c16d3_71 (e : Evidence) :
    review check_a4c7a87c16d3_71 e = .matched ↔ confirmed check_a4c7a87c16d3_71 e :=
  matched_iff check_a4c7a87c16d3_71 e
example : tests check_a4c7a87c16d3_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第十五条（节选）　历史文化名镇、历史文化名村、传统村落、历史地段保护规划由所在地县（市）区人民政府组织编制。
明示承办与办理环节
-/
def check_5a7a2972cd09_15 : Rule :=
  ⟨"历史文化名镇、历史文化名村、传统村落、历史地段保护规划", false, .government, "所在地县（市）区人民政府", .operation, "组织编制"⟩
theorem rule_5a7a2972cd09_15 (e : Evidence) :
    review check_5a7a2972cd09_15 e = .matched ↔ confirmed check_5a7a2972cd09_15 e :=
  matched_iff check_5a7a2972cd09_15 e
example : tests check_5a7a2972cd09_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
