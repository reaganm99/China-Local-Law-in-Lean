import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十条（节选）　撤销后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_8e9e37f1adf5_30 : Rule :=
  ⟨"撤销后，报", "省人民代表大会", .assembly⟩
theorem rule_8e9e37f1adf5_30 (e : Evidence) :
    review check_8e9e37f1adf5_30 e = .matched ↔ confirmed check_8e9e37f1adf5_30 e :=
  matched_iff check_8e9e37f1adf5_30 e
example : tests check_8e9e37f1adf5_30 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十一条（节选）　撤销后，报省人民代表大会备案。
备案报送路径与载明机关
-/
def check_8e9e37f1adf5_31 : Rule :=
  ⟨"撤销后，报", "省人民代表大会", .assembly⟩
theorem rule_8e9e37f1adf5_31 (e : Evidence) :
    review check_8e9e37f1adf5_31 e = .matched ↔ confirmed check_8e9e37f1adf5_31 e :=
  matched_iff check_8e9e37f1adf5_31 e
example : tests check_8e9e37f1adf5_31 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
