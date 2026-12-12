import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第四十一条（节选）　负有养犬管理职责的行政机关及其工作人员违反本条例规定，不履行或者不正确履行职责，由有权机关责令改正，
明示承办与办理环节
-/
def check_f16a70cecd1a_41 : Rule :=
  ⟨"负有养犬管理职责的行政机关及其工作人员违反本条例规定，不履行或者不正确履行职责，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_f16a70cecd1a_41 (e : Evidence) :
    review check_f16a70cecd1a_41 e = .matched ↔ confirmed check_f16a70cecd1a_41 e :=
  matched_iff check_f16a70cecd1a_41 e
example : tests check_f16a70cecd1a_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第四十四条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_b44bda08991f_44 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_b44bda08991f_44 (e : Evidence) :
    review check_b44bda08991f_44 e = .matched ↔ confirmed check_b44bda08991f_44 e :=
  matched_iff check_b44bda08991f_44 e
example : tests check_b44bda08991f_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
