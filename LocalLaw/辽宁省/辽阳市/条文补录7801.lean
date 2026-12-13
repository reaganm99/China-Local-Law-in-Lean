import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十条（节选）　同时报上级文物行政主管部门备案。
备案报送路径与载明机关
-/
def check_43395950b01d_20 : Rule :=
  ⟨"同时报", "上级文物行政主管部门", .department⟩
theorem rule_43395950b01d_20 (e : Evidence) :
    review check_43395950b01d_20 e = .matched ↔ confirmed check_43395950b01d_20 e :=
  matched_iff check_43395950b01d_20 e
example : tests check_43395950b01d_20 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
