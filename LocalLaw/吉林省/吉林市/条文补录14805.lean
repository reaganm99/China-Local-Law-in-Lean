import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十三条（节选）　防汛抢险物资的使用须经本级防汛指挥机构批准，报上一级防汛指挥机构备案，
备案报送路径与载明机关
-/
def check_79a6d7b4b86b_13 : Rule :=
  ⟨"防汛抢险物资的使用须经本级防汛指挥机构批准，报", "上一级防汛指挥机构", .agency⟩
theorem rule_79a6d7b4b86b_13 (e : Evidence) :
    review check_79a6d7b4b86b_13 e = .matched ↔ confirmed check_79a6d7b4b86b_13 e :=
  matched_iff check_79a6d7b4b86b_13 e
example : tests check_79a6d7b4b86b_13 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
