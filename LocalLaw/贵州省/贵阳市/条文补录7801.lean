import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第四十六条（节选）　县级以上人民政府根据本条例的规定，制定相应的配套实施办法，并且报同级人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_9eca3a134421_46 : Rule :=
  ⟨"县级以上人民政府根据本条例的规定，制定相应的配套实施办法，并且报", "同级人民代表大会常务委员会", .standing⟩
theorem rule_9eca3a134421_46 (e : Evidence) :
    review check_9eca3a134421_46 e = .matched ↔ confirmed check_9eca3a134421_46 e :=
  matched_iff check_9eca3a134421_46 e
example : tests check_9eca3a134421_46 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
