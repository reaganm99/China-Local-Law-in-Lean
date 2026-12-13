import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十六条（节选）　由工程权属单位负责维修维护
原句承办机关与指定办理环节
-/
def check_8329ec8dcfcf_46 : Rule :=
  ⟨"", false, .unit, "工程权属单位", .operation, "负责维修维护"⟩
theorem rule_8329ec8dcfcf_46 (e : Evidence) :
    review check_8329ec8dcfcf_46 e = .matched ↔ confirmed check_8329ec8dcfcf_46 e :=
  matched_iff check_8329ec8dcfcf_46 e
example : tests check_8329ec8dcfcf_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
