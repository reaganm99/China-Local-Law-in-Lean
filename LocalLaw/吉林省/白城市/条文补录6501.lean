import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十八条（节选）　未造成严重后果的，由市人民政府文物主管部门责令改正。
明示承办与办理环节
-/
def check_ad708deb756c_28 : Rule :=
  ⟨"未造成严重后果的，", false, .department, "市人民政府文物主管部门", .order, "责令改正"⟩
theorem rule_ad708deb756c_28 (e : Evidence) :
    review check_ad708deb756c_28 e = .matched ↔ confirmed check_ad708deb756c_28 e :=
  matched_iff check_ad708deb756c_28 e
example : tests check_ad708deb756c_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第四条（节选）　文明行为促进工作应当构建由政府组织实施、各方分工负责、全社会共同参与的工作机制，
明示承办与办理环节
-/
def check_54c40e0d3ebe_4 : Rule :=
  ⟨"文明行为促进工作应当构建", false, .government, "政府", .operation, "组织实施、各方分工负责、全社会共同参与的工作机制"⟩
theorem rule_54c40e0d3ebe_4 (e : Evidence) :
    review check_54c40e0d3ebe_4 e = .matched ↔ confirmed check_54c40e0d3ebe_4 e :=
  matched_iff check_54c40e0d3ebe_4 e
example : tests check_54c40e0d3ebe_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
