import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十五条（节选）　生态环境主管部门所属的机动车排气污染防治管理机构依照相关规定，承担机动车、非道路移动机械排放污染防治监督管理的具体工作。
转引依据与办理记录
-/
def check_01c5111672d9_35 : Rule :=
  ⟨"生态环境主管部门所属的机动车排气污染防治管理机构", "相关规定", "承担机动车、非道路移动机械排放污染防治监督管理的具体工作", .direct⟩
theorem rule_01c5111672d9_35 (e : Evidence) :
    documented check_01c5111672d9_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_01c5111672d9_35.matter = .yes ∧
      e.identified check_01c5111672d9_35.basis = .yes ∧ e.fits check_01c5111672d9_35.matter check_01c5111672d9_35.basis = .yes ∧
      condition check_01c5111672d9_35.mode e = true ∧ e.performed check_01c5111672d9_35.basis check_01c5111672d9_35.action = .yes :=
  documented_iff check_01c5111672d9_35 e
example : tests check_01c5111672d9_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十四条（节选）　临时占用城市道路设施应当缴纳城市道路占用费，挖掘城市道路设施应当缴纳挖掘修复费，费用的收取按照价格行政主管部门的有关规定执行，上缴财政，专款专用。
转引依据与办理记录
-/
def check_c13323a40263_24 : Rule :=
  ⟨"临时占用城市道路设施应当缴纳城市道路占用费，挖掘城市道路设施应当缴纳挖掘修复费，费用的收取", "价格行政主管部门的有关规定", "执行，上缴财政，专款专用", .direct⟩
theorem rule_c13323a40263_24 (e : Evidence) :
    documented check_c13323a40263_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_c13323a40263_24.matter = .yes ∧
      e.identified check_c13323a40263_24.basis = .yes ∧ e.fits check_c13323a40263_24.matter check_c13323a40263_24.basis = .yes ∧
      condition check_c13323a40263_24.mode e = true ∧ e.performed check_c13323a40263_24.basis check_c13323a40263_24.action = .yes :=
  documented_iff check_c13323a40263_24 e
example : tests check_c13323a40263_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第十五条（节选）　因见义勇为符合烈士评定条件的，按照《烈士褒扬条例》有关规定办理。
转引依据与办理记录
-/
def check_96d0ed89e8f3_15 : Rule :=
  ⟨"因见义勇为符合烈士评定条件的，", "《烈士褒扬条例》有关规定", "办理", .direct⟩
theorem rule_96d0ed89e8f3_15 (e : Evidence) :
    documented check_96d0ed89e8f3_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_96d0ed89e8f3_15.matter = .yes ∧
      e.identified check_96d0ed89e8f3_15.basis = .yes ∧ e.fits check_96d0ed89e8f3_15.matter check_96d0ed89e8f3_15.basis = .yes ∧
      condition check_96d0ed89e8f3_15.mode e = true ∧ e.performed check_96d0ed89e8f3_15.basis check_96d0ed89e8f3_15.action = .yes :=
  documented_iff check_96d0ed89e8f3_15 e
example : tests check_96d0ed89e8f3_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
