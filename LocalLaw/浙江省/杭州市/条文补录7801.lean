import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第十四条（节选）　选举结果由居民选举委员会当场公布，并报当地人民政府的派出机关备案。
备案报送路径与载明机关
-/
def check_ce621314ae84_14 : Rule :=
  ⟨"选举结果由居民选举委员会当场公布，并报", "当地人民政府的派出机关", .organ⟩
theorem rule_ce621314ae84_14 (e : Evidence) :
    review check_ce621314ae84_14 e = .matched ↔ confirmed check_ce621314ae84_14 e :=
  matched_iff check_ce621314ae84_14 e
example : tests check_ce621314ae84_14 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
