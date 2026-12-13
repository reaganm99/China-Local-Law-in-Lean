import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十条（节选）　经人民代表大会常务委员会决定接受辞职后，报本级人民代表大会备案。
备案报送路径与载明机关
-/
def check_a81b6e60a31f_10 : Rule :=
  ⟨"经人民代表大会常务委员会决定接受辞职后，报", "本级人民代表大会", .assembly⟩
theorem rule_a81b6e60a31f_10 (e : Evidence) :
    review check_a81b6e60a31f_10 e = .matched ↔ confirmed check_a81b6e60a31f_10 e :=
  matched_iff check_a81b6e60a31f_10 e
example : tests check_a81b6e60a31f_10 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十三条（节选）　乡镇人民政府制定的规范性文件，应当报上一级人民政府备案。
备案报送路径与载明机关
-/
def check_42a641fe546f_23 : Rule :=
  ⟨"乡镇人民政府制定的规范性文件，应当报", "上一级人民政府", .government⟩
theorem rule_42a641fe546f_23 (e : Evidence) :
    review check_42a641fe546f_23 e = .matched ↔ confirmed check_42a641fe546f_23 e :=
  matched_iff check_42a641fe546f_23 e
example : tests check_42a641fe546f_23 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
