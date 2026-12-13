import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第四条（节选）　中国共产党在农村牧区的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持嘎查村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_701d4899eb57_4 : Rule :=
  ⟨"中国共产党在农村牧区的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持嘎查村民委员会行使职权", .direct⟩
theorem rule_701d4899eb57_4 (e : Evidence) :
    documented check_701d4899eb57_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_701d4899eb57_4.matter = .yes ∧
      e.identified check_701d4899eb57_4.basis = .yes ∧ e.fits check_701d4899eb57_4.matter check_701d4899eb57_4.basis = .yes ∧
      condition check_701d4899eb57_4.mode e = true ∧ e.performed check_701d4899eb57_4.basis check_701d4899eb57_4.action = .yes :=
  documented_iff check_701d4899eb57_4 e
example : tests check_701d4899eb57_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十条（节选）　婚前医学检查项目按国务院卫生健康主管部门的规定执行。
明确转引的办理依据及事项
-/
def check_1465f11e94df_10 : Rule :=
  ⟨"婚前医学检查项目", "国务院卫生健康主管部门的规定", "执行", .direct⟩
theorem rule_1465f11e94df_10 (e : Evidence) :
    documented check_1465f11e94df_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_1465f11e94df_10.matter = .yes ∧
      e.identified check_1465f11e94df_10.basis = .yes ∧ e.fits check_1465f11e94df_10.matter check_1465f11e94df_10.basis = .yes ∧
      condition check_1465f11e94df_10.mode e = true ∧ e.performed check_1465f11e94df_10.basis check_1465f11e94df_10.action = .yes :=
  documented_iff check_1465f11e94df_10 e
example : tests check_1465f11e94df_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十一条（节选）　实行规范性文件备案审查制度和重大行政处罚备案制度，具体办法按照自治区人民政府有关规定执行。
明确转引的办理依据及事项
-/
def check_b978bc9677f3_11 : Rule :=
  ⟨"实行规范性文件备案审查制度和重大行政处罚备案制度，具体办法", "自治区人民政府有关规定", "执行", .direct⟩
theorem rule_b978bc9677f3_11 (e : Evidence) :
    documented check_b978bc9677f3_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_b978bc9677f3_11.matter = .yes ∧
      e.identified check_b978bc9677f3_11.basis = .yes ∧ e.fits check_b978bc9677f3_11.matter check_b978bc9677f3_11.basis = .yes ∧
      condition check_b978bc9677f3_11.mode e = true ∧ e.performed check_b978bc9677f3_11.basis check_b978bc9677f3_11.action = .yes :=
  documented_iff check_b978bc9677f3_11 e
example : tests check_b978bc9677f3_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十五条（节选）　实行行政处罚裁量权基准制度和行政执法公示、执法全过程记录、重大执法决定法制审核制度，具体办法按照自治区人民政府有关规定执行。
明确转引的办理依据及事项
-/
def check_b978bc9677f3_15 : Rule :=
  ⟨"实行行政处罚裁量权基准制度和行政执法公示、执法全过程记录、重大执法决定法制审核制度，具体办法", "自治区人民政府有关规定", "执行", .direct⟩
theorem rule_b978bc9677f3_15 (e : Evidence) :
    documented check_b978bc9677f3_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_b978bc9677f3_15.matter = .yes ∧
      e.identified check_b978bc9677f3_15.basis = .yes ∧ e.fits check_b978bc9677f3_15.matter check_b978bc9677f3_15.basis = .yes ∧
      condition check_b978bc9677f3_15.mode e = true ∧ e.performed check_b978bc9677f3_15.basis check_b978bc9677f3_15.action = .yes :=
  documented_iff check_b978bc9677f3_15 e
example : tests check_b978bc9677f3_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
