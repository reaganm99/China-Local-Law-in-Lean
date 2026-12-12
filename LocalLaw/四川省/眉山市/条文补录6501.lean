import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二十三条（节选）　库区范围内应当依法划定禁钓区，严格控制游泳、垂钓、野炊、露营以及其他可能污染水体的活动，具体管理办法由市人民政府制定。
明示承办与办理环节
-/
def check_004236776583_23 : Rule :=
  ⟨"库区范围内应当依法划定禁钓区，严格控制游泳、垂钓、野炊、露营以及其他可能污染水体的活动，具体管理办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_004236776583_23 (e : Evidence) :
    review check_004236776583_23 e = .matched ↔ confirmed check_004236776583_23 e :=
  matched_iff check_004236776583_23 e
example : tests check_004236776583_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
