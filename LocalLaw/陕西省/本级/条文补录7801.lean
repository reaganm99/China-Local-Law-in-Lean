import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第十五条（节选）　县级以上人民政府发展改革部门会同本级测绘地理信息主管部门，根据本行政区域的基础测绘规划编制本行政区域的基础测绘年度计划，并分别报上一级部门备案。
备案报送路径与载明机关
-/
def check_e5abfe534a05_15 : Rule :=
  ⟨"县级以上人民政府发展改革部门会同本级测绘地理信息主管部门，根据本行政区域的基础测绘规划编制本行政区域的基础测绘年度计划，并分别报", "上一级部门", .department⟩
theorem rule_e5abfe534a05_15 (e : Evidence) :
    review check_e5abfe534a05_15 e = .matched ↔ confirmed check_e5abfe534a05_15 e :=
  matched_iff check_e5abfe534a05_15 e
example : tests check_e5abfe534a05_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
