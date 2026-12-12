import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十二条（节选）　市人民代表大会常务委员会收到提请审议的地方性法规案后，有关的专门委员会提出审议意见或者由常务委员会法制工作机构提出初步审查意见，
明示承办与办理环节
-/
def check_a8ca1805338b_32 : Rule :=
  ⟨"市人民代表大会常务委员会收到提请审议的地方性法规案后，有关的专门委员会提出审议意见或者", false, .agency, "常务委员会法制工作机构", .drafting, "提出初步审查意见"⟩
theorem rule_a8ca1805338b_32 (e : Evidence) :
    review check_a8ca1805338b_32 e = .matched ↔ confirmed check_a8ca1805338b_32 e :=
  matched_iff check_a8ca1805338b_32 e
example : tests check_a8ca1805338b_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_a8ca1805338b_60 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_a8ca1805338b_60 (e : Evidence) :
    review check_a8ca1805338b_60 e = .matched ↔ confirmed check_a8ca1805338b_60 e :=
  matched_iff check_a8ca1805338b_60 e
example : tests check_a8ca1805338b_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第三十二条（节选）　违反本条例第十一条第一款、第二款的规定，由环境卫生行政主管部门责令改正，
明示承办与办理环节
-/
def check_48c968b262ab_32 : Rule :=
  ⟨"违反本条例第十一条第一款、第二款的规定，", false, .department, "环境卫生行政主管部门", .order, "责令改正"⟩
theorem rule_48c968b262ab_32 (e : Evidence) :
    review check_48c968b262ab_32 e = .matched ↔ confirmed check_48c968b262ab_32 e :=
  matched_iff check_48c968b262ab_32 e
example : tests check_48c968b262ab_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
