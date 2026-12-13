import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十六条（节选）　区的人民代表大会代表的具体名额，由市人民代表大会常务委员会依照选举法的规定确定，报全国人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_6c08b68ed8d9_16 : Rule :=
  ⟨"区的人民代表大会代表的具体名额，由市人民代表大会常务委员会依照选举法的规定确定，报", "全国人民代表大会常务委员会", .standing⟩
theorem rule_6c08b68ed8d9_16 (e : Evidence) :
    review check_6c08b68ed8d9_16 e = .matched ↔ confirmed check_6c08b68ed8d9_16 e :=
  matched_iff check_6c08b68ed8d9_16 e
example : tests check_6c08b68ed8d9_16 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
