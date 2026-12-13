import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十条（节选）　学校应当严格执行学籍管理制度，给予学生留校察看及以上处分的，报县级以上人民政府教育行政部门备案。
备案报送路径与载明机关
-/
def check_b0c8c12349de_20 : Rule :=
  ⟨"学校应当严格执行学籍管理制度，给予学生留校察看及以上处分的，报", "县级以上人民政府教育行政部门", .department⟩
theorem rule_b0c8c12349de_20 (e : Evidence) :
    review check_b0c8c12349de_20 e = .matched ↔ confirmed check_b0c8c12349de_20 e :=
  matched_iff check_b0c8c12349de_20 e
example : tests check_b0c8c12349de_20 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
