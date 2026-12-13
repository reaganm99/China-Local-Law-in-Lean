import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十一条（节选）　市、区县全域公园城市建设规划由本级人民政府常务会议讨论通过后公布实施，并报本级人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_4e77e667146b_11 : Rule :=
  ⟨"市、区县全域公园城市建设规划由本级人民政府常务会议讨论通过后公布实施，并报", "本级人民代表大会常务委员会", .standing⟩
theorem rule_4e77e667146b_11 (e : Evidence) :
    review check_4e77e667146b_11 e = .matched ↔ confirmed check_4e77e667146b_11 e :=
  matched_iff check_4e77e667146b_11 e
example : tests check_4e77e667146b_11 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
