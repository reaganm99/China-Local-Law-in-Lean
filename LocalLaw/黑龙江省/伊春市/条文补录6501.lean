import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第十六条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_b49fe23c210b_16 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_b49fe23c210b_16 (e : Evidence) :
    review check_b49fe23c210b_16 e = .matched ↔ confirmed check_b49fe23c210b_16 e :=
  matched_iff check_b49fe23c210b_16 e
example : tests check_b49fe23c210b_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第三十二条（节选）　违反本条例第十二条规定，逾期未完成建设项目附属绿化工程建设的，由城市绿化行政主管部门责令限期完成，
明示承办与办理环节
-/
def check_e84057daca7b_32 : Rule :=
  ⟨"违反本条例第十二条规定，逾期未完成建设项目附属绿化工程建设的，", false, .department, "城市绿化行政主管部门", .order, "责令限期完成"⟩
theorem rule_e84057daca7b_32 (e : Evidence) :
    review check_e84057daca7b_32 e = .matched ↔ confirmed check_e84057daca7b_32 e :=
  matched_iff check_e84057daca7b_32 e
example : tests check_e84057daca7b_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第七条（节选）　餐厨废弃物经营性收运、处置应当由具备相应资质条件的单位承担。
明示承办与办理环节
-/
def check_7e07b7ef9d38_7 : Rule :=
  ⟨"餐厨废弃物经营性收运、处置应当", false, .unit, "具备相应资质条件的单位", .operation, "承担"⟩
theorem rule_7e07b7ef9d38_7 (e : Evidence) :
    review check_7e07b7ef9d38_7 e = .matched ↔ confirmed check_7e07b7ef9d38_7 e :=
  matched_iff check_7e07b7ef9d38_7 e
example : tests check_7e07b7ef9d38_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
