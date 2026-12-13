import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第二十五条（节选）　市、县级市、区人民政府批准的地名报送上一级人民政府备案，
备案报送路径与载明机关
-/
def check_38bfce2b8504_25 : Rule :=
  ⟨"市、县级市、区人民政府批准的地名报送", "上一级人民政府", .government⟩
theorem rule_38bfce2b8504_25 (e : Evidence) :
    review check_38bfce2b8504_25 e = .matched ↔ confirmed check_38bfce2b8504_25 e :=
  matched_iff check_38bfce2b8504_25 e
example : tests check_38bfce2b8504_25 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
