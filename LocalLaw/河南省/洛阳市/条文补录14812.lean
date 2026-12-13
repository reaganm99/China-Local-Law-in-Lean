import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第十五条（节选）　其他矿山企业报市地质矿产行政主管部门备案。
备案报送路径与载明机关
-/
def check_5a6081d19124_15 : Rule :=
  ⟨"其他矿山企业报", "市地质矿产行政主管部门", .department⟩
theorem rule_5a6081d19124_15 (e : Evidence) :
    review check_5a6081d19124_15 e = .matched ↔ confirmed check_5a6081d19124_15 e :=
  matched_iff check_5a6081d19124_15 e
example : tests check_5a6081d19124_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
