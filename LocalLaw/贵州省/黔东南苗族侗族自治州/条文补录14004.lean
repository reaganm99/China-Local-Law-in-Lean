import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十八条（节选）　逾期不清除的，由县级以上人民政府组织强行清除，
明示承办与办理环节
-/
def check_5a1b3fc336a1_28 : Rule :=
  ⟨"逾期不清除的，", false, .government, "县级以上人民政府", .operation, "组织强行清除"⟩
theorem rule_5a1b3fc336a1_28 (e : Evidence) :
    review check_5a1b3fc336a1_28 e = .matched ↔ confirmed check_5a1b3fc336a1_28 e :=
  matched_iff check_5a1b3fc336a1_28 e
example : tests check_5a1b3fc336a1_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十五条（节选）　隆里古城保护范围内的公共建筑由隆里古城保护管理机构负责维护和修缮，
明示承办与办理环节
-/
def check_7f70057ee054_15 : Rule :=
  ⟨"隆里古城保护范围内的公共建筑", false, .agency, "隆里古城保护管理机构", .operation, "负责维护和修缮"⟩
theorem rule_7f70057ee054_15 (e : Evidence) :
    review check_7f70057ee054_15 e = .matched ↔ confirmed check_7f70057ee054_15 e :=
  matched_iff check_7f70057ee054_15 e
example : tests check_7f70057ee054_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
