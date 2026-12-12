import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七十九条（节选）　业主违反本条例第五十六条、第五十七条规定，由行使监督管理权的部门责令改正，
明示承办与办理环节
-/
def check_d7f796a17a9e_79 : Rule :=
  ⟨"业主违反本条例第五十六条、第五十七条规定，", false, .department, "行使监督管理权的部门", .order, "责令改正"⟩
theorem rule_d7f796a17a9e_79 (e : Evidence) :
    review check_d7f796a17a9e_79 e = .matched ↔ confirmed check_d7f796a17a9e_79 e :=
  matched_iff check_d7f796a17a9e_79 e
example : tests check_d7f796a17a9e_79 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十六条（节选）　对单位或者个人因历史文化名城保护而受到损失的，给予公平合理补偿，具体补偿办法由市人民政府制定。
明示承办与办理环节
-/
def check_cb9e1d1b3a21_46 : Rule :=
  ⟨"对单位或者个人因历史文化名城保护而受到损失的，给予公平合理补偿，具体补偿办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_cb9e1d1b3a21_46 (e : Evidence) :
    review check_cb9e1d1b3a21_46 e = .matched ↔ confirmed check_cb9e1d1b3a21_46 e :=
  matched_iff check_cb9e1d1b3a21_46 e
example : tests check_cb9e1d1b3a21_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
