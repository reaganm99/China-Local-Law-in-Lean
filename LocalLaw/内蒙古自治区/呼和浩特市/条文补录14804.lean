import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十六条（节选）　验收结果应报所在地的房屋使用安全管理行政主管部门备案。
备案报送路径与载明机关
-/
def check_c6254c05db57_26 : Rule :=
  ⟨"验收结果应报", "所在地的房屋使用安全管理行政主管部门", .department⟩
theorem rule_c6254c05db57_26 (e : Evidence) :
    review check_c6254c05db57_26 e = .matched ↔ confirmed check_c6254c05db57_26 e :=
  matched_iff check_c6254c05db57_26 e
example : tests check_c6254c05db57_26 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
