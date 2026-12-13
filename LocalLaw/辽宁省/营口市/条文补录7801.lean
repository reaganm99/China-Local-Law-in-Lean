import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第二十三条（节选）　市人民政府依法划定并公布高污染燃料禁燃区，报省生态环境主管部门备案。
备案报送路径与载明机关
-/
def check_326ad5b7b7fa_23 : Rule :=
  ⟨"市人民政府依法划定并公布高污染燃料禁燃区，报", "省生态环境主管部门", .department⟩
theorem rule_326ad5b7b7fa_23 (e : Evidence) :
    review check_326ad5b7b7fa_23 e = .matched ↔ confirmed check_326ad5b7b7fa_23 e :=
  matched_iff check_326ad5b7b7fa_23 e
example : tests check_326ad5b7b7fa_23 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
