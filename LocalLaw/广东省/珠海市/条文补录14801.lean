import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第三十一条（节选）　未设立救助管理站的，受害妇女的临时救助工作由当地民政部门负责。
明示承办与办理环节
-/
def check_ccfc7a60feb6_31 : Rule :=
  ⟨"未设立救助管理站的，受害妇女的临时救助工作", false, .department, "当地民政部门", .operation, "负责"⟩
theorem rule_ccfc7a60feb6_31 (e : Evidence) :
    review check_ccfc7a60feb6_31 e = .matched ↔ confirmed check_ccfc7a60feb6_31 e :=
  matched_iff check_ccfc7a60feb6_31 e
example : tests check_ccfc7a60feb6_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
