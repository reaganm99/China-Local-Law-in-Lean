import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《上海市推进国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
原文节选
第十六条（节选）　经市司法行政部门登记并报国务院司法行政部门备案，
备案报送路径与载明机关
-/
def check_901fbde0c448_16 : Rule :=
  ⟨"经市司法行政部门登记并报", "国务院司法行政部门", .department⟩
theorem rule_901fbde0c448_16 (e : Evidence) :
    review check_901fbde0c448_16 e = .matched ↔ confirmed check_901fbde0c448_16 e :=
  matched_iff check_901fbde0c448_16 e
example : tests check_901fbde0c448_16 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
