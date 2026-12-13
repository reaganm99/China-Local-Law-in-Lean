import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第二十四条（节选）　城市供水企业、自建设施供水单位应当按季度将计划用水单位用水数据报送供水节水行政主管部门备案。
备案报送路径与载明机关
-/
def check_517714ca337b_24 : Rule :=
  ⟨"城市供水企业、自建设施供水单位应当按季度将计划用水单位用水数据报送", "供水节水行政主管部门", .department⟩
theorem rule_517714ca337b_24 (e : Evidence) :
    review check_517714ca337b_24 e = .matched ↔ confirmed check_517714ca337b_24 e :=
  matched_iff check_517714ca337b_24 e
example : tests check_517714ca337b_24 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
