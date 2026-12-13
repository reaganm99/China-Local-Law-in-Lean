import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十条（节选）　常务委员会决定接受辞职后，报市人民代表大会备案。
备案报送路径与载明机关
-/
def check_62d3c5eccecc_50 : Rule :=
  ⟨"常务委员会决定接受辞职后，报", "市人民代表大会", .assembly⟩
theorem rule_62d3c5eccecc_50 (e : Evidence) :
    review check_62d3c5eccecc_50 e = .matched ↔ confirmed check_62d3c5eccecc_50 e :=
  matched_iff check_62d3c5eccecc_50 e
example : tests check_62d3c5eccecc_50 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
