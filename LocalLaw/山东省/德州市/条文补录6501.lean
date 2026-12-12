import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十三条（节选）　市人民代表大会及其常务委员会通过的地方性法规，由市人民代表大会常务委员会报请省人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_36473c9b213a_63 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请省人民代表大会常务委员会批准"⟩
theorem rule_36473c9b213a_63 (e : Evidence) :
    review check_36473c9b213a_63 e = .matched ↔ confirmed check_36473c9b213a_63 e :=
  matched_iff check_36473c9b213a_63 e
example : tests check_36473c9b213a_63 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第四十二条（节选）　本条例规定的行政处罚，按照有关规定属于综合行政执法范围的，由综合行政执法部门实施。
明示承办与办理环节
-/
def check_85f4f6db0340_42 : Rule :=
  ⟨"本条例规定的行政处罚，按照有关规定属于综合行政执法范围的，", false, .department, "综合行政执法部门", .operation, "实施"⟩
theorem rule_85f4f6db0340_42 (e : Evidence) :
    review check_85f4f6db0340_42 e = .matched ↔ confirmed check_85f4f6db0340_42 e :=
  matched_iff check_85f4f6db0340_42 e
example : tests check_85f4f6db0340_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
