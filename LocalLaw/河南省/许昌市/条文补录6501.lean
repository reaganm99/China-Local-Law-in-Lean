import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第四十一条（节选）　供水、排水、供电、供气、供热、网络通信等公用企业事业单位及其工作人员违反本条例规定，未履行相关职责的，由有权机关责令改正，
明示承办与办理环节
-/
def check_c8ebe208d210_41 : Rule :=
  ⟨"供水、排水、供电、供气、供热、网络通信等公用企业事业单位及其工作人员违反本条例规定，未履行相关职责的，", false, .body, "有权机关", .order, "责令改正"⟩
theorem rule_c8ebe208d210_41 (e : Evidence) :
    review check_c8ebe208d210_41 e = .matched ↔ confirmed check_c8ebe208d210_41 e :=
  matched_iff check_c8ebe208d210_41 e
example : tests check_c8ebe208d210_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十四条（节选）　违反本条例第十五条第一款规定，使用排放不合格的非道路移动机械，由生态环境主管部门责令改正，
明示承办与办理环节
-/
def check_52e7d72d2274_24 : Rule :=
  ⟨"违反本条例第十五条第一款规定，使用排放不合格的非道路移动机械，", false, .department, "生态环境主管部门", .order, "责令改正"⟩
theorem rule_52e7d72d2274_24 (e : Evidence) :
    review check_52e7d72d2274_24 e = .matched ↔ confirmed check_52e7d72d2274_24 e :=
  matched_iff check_52e7d72d2274_24 e
example : tests check_52e7d72d2274_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
