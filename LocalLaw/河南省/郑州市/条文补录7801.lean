import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十三条（节选）　县（市）、上街区人民政府组织城市更新主管部门等编制本辖区的城市更新年度计划，向社会公布，并报市城市更新主管部门备案。
备案报送路径与载明机关
-/
def check_acfc08276f16_13 : Rule :=
  ⟨"县（市）、上街区人民政府组织城市更新主管部门等编制本辖区的城市更新年度计划，向社会公布，并报", "市城市更新主管部门", .department⟩
theorem rule_acfc08276f16_13 (e : Evidence) :
    review check_acfc08276f16_13 e = .matched ↔ confirmed check_acfc08276f16_13 e :=
  matched_iff check_acfc08276f16_13 e
example : tests check_acfc08276f16_13 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十一条（节选）　计划用水单位应根据年度用水指标按月、按用水性质分解计划用水量，报节约用水管理机构备案。
备案报送路径与载明机关
-/
def check_93431f97273a_11 : Rule :=
  ⟨"计划用水单位应根据年度用水指标按月、按用水性质分解计划用水量，报", "节约用水管理机构", .agency⟩
theorem rule_93431f97273a_11 (e : Evidence) :
    review check_93431f97273a_11 e = .matched ↔ confirmed check_93431f97273a_11 e :=
  matched_iff check_93431f97273a_11 e
example : tests check_93431f97273a_11 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
