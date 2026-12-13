import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十一条（节选）　罢免本市人民代表大会选出的省人民代表大会代表，须报省人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_f5f90def05f0_41 : Rule :=
  ⟨"罢免本市人民代表大会选出的省人民代表大会代表，须报", "省人民代表大会常务委员会", .standing⟩
theorem rule_f5f90def05f0_41 (e : Evidence) :
    review check_f5f90def05f0_41 e = .matched ↔ confirmed check_f5f90def05f0_41 e :=
  matched_iff check_f5f90def05f0_41 e
example : tests check_f5f90def05f0_41 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
