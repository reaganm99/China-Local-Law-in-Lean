import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十七条（节选）　由市（地）人民政府负责管理地震工作的机构提出
原句承办机关与指定办理环节
-/
def check_c8a4fd7ea7a5_37 : Rule :=
  ⟨"", false, .government, "市（地）人民政府", .operation, "负责管理地震工作的机构提出"⟩
theorem rule_c8a4fd7ea7a5_37 (e : Evidence) :
    review check_c8a4fd7ea7a5_37 e = .matched ↔ confirmed check_c8a4fd7ea7a5_37 e :=
  matched_iff check_c8a4fd7ea7a5_37 e
example : tests check_c8a4fd7ea7a5_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
