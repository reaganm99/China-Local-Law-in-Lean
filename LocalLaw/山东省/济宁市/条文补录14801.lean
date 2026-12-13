import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第二十条（节选）　城市建成区内由城市管理部门负责监管，
明示承办与办理环节
-/
def check_66b0fbec1776_20 : Rule :=
  ⟨"城市建成区内", false, .department, "城市管理部门", .operation, "负责监管"⟩
theorem rule_66b0fbec1776_20 (e : Evidence) :
    review check_66b0fbec1776_20 e = .matched ↔ confirmed check_66b0fbec1776_20 e :=
  matched_iff check_66b0fbec1776_20 e
example : tests check_66b0fbec1776_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
