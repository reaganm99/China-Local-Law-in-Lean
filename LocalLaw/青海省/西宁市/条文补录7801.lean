import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十六条（节选）　市、县（区）人民政府水行政主管部门会同同级有关部门依据上一级水中长期供求规划和本地区的实际编制中长期供水规划，经本级人民政府发展改革主管部门审查批准执行，并报上一级水行政主管部门备案。
备案报送路径与载明机关
-/
def check_87d5b40165a1_16 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门会同同级有关部门依据上一级水中长期供求规划和本地区的实际编制中长期供水规划，经本级人民政府发展改革主管部门审查批准执行，并报", "上一级水行政主管部门", .department⟩
theorem rule_87d5b40165a1_16 (e : Evidence) :
    review check_87d5b40165a1_16 e = .matched ↔ confirmed check_87d5b40165a1_16 e :=
  matched_iff check_87d5b40165a1_16 e
example : tests check_87d5b40165a1_16 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
