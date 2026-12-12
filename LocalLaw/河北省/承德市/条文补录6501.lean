import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十五条（节选）　对外临时停车及收费，由业主委员会决定，
明示承办与办理环节
-/
def check_cde8c0d8a177_35 : Rule :=
  ⟨"对外临时停车及收费，", false, .committee, "业主委员会", .decision, "决定"⟩
theorem rule_cde8c0d8a177_35 (e : Evidence) :
    review check_cde8c0d8a177_35 e = .matched ↔ confirmed check_cde8c0d8a177_35 e :=
  matched_iff check_cde8c0d8a177_35 e
example : tests check_cde8c0d8a177_35 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十四条（节选）　在二十五度以下坡耕地种植农作物的，由乡（镇）人民政府组织群众，
明示承办与办理环节
-/
def check_29d50d881d55_14 : Rule :=
  ⟨"在二十五度以下坡耕地种植农作物的，", false, .government, "乡（镇）人民政府", .operation, "组织群众"⟩
theorem rule_29d50d881d55_14 (e : Evidence) :
    review check_29d50d881d55_14 e = .matched ↔ confirmed check_29d50d881d55_14 e :=
  matched_iff check_29d50d881d55_14 e
example : tests check_29d50d881d55_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
