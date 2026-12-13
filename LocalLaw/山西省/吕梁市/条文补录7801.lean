import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二十六条（节选）　开山采石须取得国土资源行政主管部门采矿许可证，并报同级水行政主管部门备案。
备案报送路径与载明机关
-/
def check_df5ebb7a5476_26 : Rule :=
  ⟨"开山采石须取得国土资源行政主管部门采矿许可证，并报", "同级水行政主管部门", .department⟩
theorem rule_df5ebb7a5476_26 (e : Evidence) :
    review check_df5ebb7a5476_26 e = .matched ↔ confirmed check_df5ebb7a5476_26 e :=
  matched_iff check_df5ebb7a5476_26 e
example : tests check_df5ebb7a5476_26 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
