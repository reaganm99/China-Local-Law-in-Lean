import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二十条（节选）　立法规划和年度立法计划由常务委员会主任会议讨论通过，
明示承办与办理环节
-/
def check_7ec78885903d_20 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "常务委员会主任会议", .approval, "讨论通过"⟩
theorem rule_7ec78885903d_20 (e : Evidence) :
    review check_7ec78885903d_20 e = .matched ↔ confirmed check_7ec78885903d_20 e :=
  matched_iff check_7ec78885903d_20 e
example : tests check_7ec78885903d_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定、修改和废止的地方性法规，由常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_7ec78885903d_58 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定、修改和废止的地方性法规，", false, .standing, "常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_7ec78885903d_58 (e : Evidence) :
    review check_7ec78885903d_58 e = .matched ↔ confirmed check_7ec78885903d_58 e :=
  matched_iff check_7ec78885903d_58 e
example : tests check_7ec78885903d_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
