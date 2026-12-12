import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十九条（节选）　立法计划需要调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
明示承办与办理环节
-/
def check_689b32c685c6_19 : Rule :=
  ⟨"立法计划需要调整的，", false, .agency, "市人民代表大会常务委员会法制工作机构", .drafting, "提出调整意见"⟩
theorem rule_689b32c685c6_19 (e : Evidence) :
    review check_689b32c685c6_19 e = .matched ↔ confirmed check_689b32c685c6_19 e :=
  matched_iff check_689b32c685c6_19 e
example : tests check_689b32c685c6_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
明示承办与办理环节
-/
def check_689b32c685c6_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_689b32c685c6_48 (e : Evidence) :
    review check_689b32c685c6_48 e = .matched ↔ confirmed check_689b32c685c6_48 e :=
  matched_iff check_689b32c685c6_48 e
example : tests check_689b32c685c6_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第三十六条（节选）　具体范围由市人民政府划定并向社会公布。
明示承办与办理环节
-/
def check_6e496d53be81_36 : Rule :=
  ⟨"具体范围", false, .government, "市人民政府", .decision, "划定并向社会公布"⟩
theorem rule_6e496d53be81_36 (e : Evidence) :
    review check_6e496d53be81_36 e = .matched ↔ confirmed check_6e496d53be81_36 e :=
  matched_iff check_6e496d53be81_36 e
example : tests check_6e496d53be81_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第四十二条（节选）　房屋权属人违反本条例第十七条的规定，擅自增加被跨越房屋高度危及电力设施安全的，由当地人民政府依法责令限期拆除。
明示承办与办理环节
-/
def check_0a0db946e73b_42 : Rule :=
  ⟨"房屋权属人违反本条例第十七条的规定，擅自增加被跨越房屋高度危及电力设施安全的，", false, .government, "当地人民政府", .order, "依法责令限期拆除"⟩
theorem rule_0a0db946e73b_42 (e : Evidence) :
    review check_0a0db946e73b_42 e = .matched ↔ confirmed check_0a0db946e73b_42 e :=
  matched_iff check_0a0db946e73b_42 e
example : tests check_0a0db946e73b_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
