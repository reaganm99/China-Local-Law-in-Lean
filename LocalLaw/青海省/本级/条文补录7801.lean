import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第三十三条（节选）　事故结案后，对有关责任人员的处理决定报上一级安全生产监督管理部门备案。
备案报送路径与载明机关
-/
def check_92ee84967417_33 : Rule :=
  ⟨"事故结案后，对有关责任人员的处理决定报", "上一级安全生产监督管理部门", .department⟩
theorem rule_92ee84967417_33 (e : Evidence) :
    review check_92ee84967417_33 e = .matched ↔ confirmed check_92ee84967417_33 e :=
  matched_iff check_92ee84967417_33 e
example : tests check_92ee84967417_33 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
