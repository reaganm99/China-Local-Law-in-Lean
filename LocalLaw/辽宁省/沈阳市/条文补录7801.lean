import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十二条（节选）　在计划执行中，因国家、省的计划变动引起本行政区的计划变更，市人民政府应对本行政区的国民经济和社会发展计划作相应的调整，并报市人民代表大会常务委员会备案。
备案报送路径与载明机关
-/
def check_aec289d514b4_12 : Rule :=
  ⟨"在计划执行中，因国家、省的计划变动引起本行政区的计划变更，市人民政府应对本行政区的国民经济和社会发展计划作相应的调整，并报", "市人民代表大会常务委员会", .standing⟩
theorem rule_aec289d514b4_12 (e : Evidence) :
    review check_aec289d514b4_12 e = .matched ↔ confirmed check_aec289d514b4_12 e :=
  matched_iff check_aec289d514b4_12 e
example : tests check_aec289d514b4_12 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
