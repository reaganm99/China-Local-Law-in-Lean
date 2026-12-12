import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_ff11cf0aafc1_54 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_ff11cf0aafc1_54 (e : Evidence) :
    review check_ff11cf0aafc1_54 e = .matched ↔ confirmed check_ff11cf0aafc1_54 e :=
  matched_iff check_ff11cf0aafc1_54 e
example : tests check_ff11cf0aafc1_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第七条（节选）　一级、二级古树由县区古树名木保护行政主管部门组织鉴定，
明示承办与办理环节
-/
def check_218e73942c8d_7 : Rule :=
  ⟨"一级、二级古树", false, .department, "县区古树名木保护行政主管部门", .operation, "组织鉴定"⟩
theorem rule_218e73942c8d_7 (e : Evidence) :
    review check_218e73942c8d_7 e = .matched ↔ confirmed check_218e73942c8d_7 e :=
  matched_iff check_218e73942c8d_7 e
example : tests check_218e73942c8d_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
