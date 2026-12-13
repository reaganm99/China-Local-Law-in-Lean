import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十五条（节选）　罢免全国人民代表大会代表，须报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_d63fdf5fb53d_55 : Rule :=
  ⟨"罢免全国人民代表大会代表，须报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_d63fdf5fb53d_55 (e : Evidence) :
    review check_d63fdf5fb53d_55 e = .matched ↔ confirmed check_d63fdf5fb53d_55 e :=
  matched_iff check_d63fdf5fb53d_55 e
example : tests check_d63fdf5fb53d_55 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
