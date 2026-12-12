import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第三十四条（节选）　违反本条例第十七条第五项规定，在历史建筑物、历史构筑物上刻划、涂污的，由古镇管理机构责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_ce885d2d1320_34 : Rule :=
  ⟨"违反本条例第十七条第五项规定，在历史建筑物、历史构筑物上刻划、涂污的，", false, .agency, "古镇管理机构", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_ce885d2d1320_34 (e : Evidence) :
    review check_ce885d2d1320_34 e = .matched ↔ confirmed check_ce885d2d1320_34 e :=
  matched_iff check_ce885d2d1320_34 e
example : tests check_ce885d2d1320_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
