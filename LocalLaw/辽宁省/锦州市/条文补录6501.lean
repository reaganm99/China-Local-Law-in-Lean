import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第六十二条（节选）　地方性法规解释经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
明示承办与办理环节
-/
def check_66e50e816a9c_62 : Rule :=
  ⟨"地方性法规解释经省人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_66e50e816a9c_62 (e : Evidence) :
    review check_66e50e816a9c_62 e = .matched ↔ confirmed check_66e50e816a9c_62 e :=
  matched_iff check_66e50e816a9c_62 e
example : tests check_66e50e816a9c_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《锦州市锦凌水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e
原文节选
第十八条（节选）　违反本条例规定，造成水源污染事故的，由生态环境主管部门责令限期治理，
明示承办与办理环节
-/
def check_393c663015b8_18 : Rule :=
  ⟨"违反本条例规定，造成水源污染事故的，", false, .department, "生态环境主管部门", .order, "责令限期治理"⟩
theorem rule_393c663015b8_18 (e : Evidence) :
    review check_393c663015b8_18 e = .matched ↔ confirmed check_393c663015b8_18 e :=
  matched_iff check_393c663015b8_18 e
example : tests check_393c663015b8_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
