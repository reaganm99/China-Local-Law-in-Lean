import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十五条（节选）　因见义勇为而牺牲或者受伤致残的人员，其抚恤金以及待遇，按照民政部门的有关规定办理。
明确转引的办理依据及事项
-/
def check_c3c0c3cf606d_15 : Rule :=
  ⟨"因见义勇为而牺牲或者受伤致残的人员，其抚恤金以及待遇，", "民政部门的有关规定", "办理", .direct⟩
theorem rule_c3c0c3cf606d_15 (e : Evidence) :
    documented check_c3c0c3cf606d_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_c3c0c3cf606d_15.matter = .yes ∧
      e.identified check_c3c0c3cf606d_15.basis = .yes ∧ e.fits check_c3c0c3cf606d_15.matter check_c3c0c3cf606d_15.basis = .yes ∧
      condition check_c3c0c3cf606d_15.mode e = true ∧ e.performed check_c3c0c3cf606d_15.basis check_c3c0c3cf606d_15.action = .yes :=
  documented_iff check_c3c0c3cf606d_15 e
example : tests check_c3c0c3cf606d_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第三十二条（节选）　跨统筹地区社会医疗保险关系转移接续人员的缴费年限计算办法，按照国家和省的有关规定执行。
明确转引的办理依据及事项
-/
def check_c44b958f285e_32 : Rule :=
  ⟨"跨统筹地区社会医疗保险关系转移接续人员的缴费年限计算办法，", "国家和省的有关规定", "执行", .direct⟩
theorem rule_c44b958f285e_32 (e : Evidence) :
    documented check_c44b958f285e_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_c44b958f285e_32.matter = .yes ∧
      e.identified check_c44b958f285e_32.basis = .yes ∧ e.fits check_c44b958f285e_32.matter check_c44b958f285e_32.basis = .yes ∧
      condition check_c44b958f285e_32.mode e = true ∧ e.performed check_c44b958f285e_32.basis check_c44b958f285e_32.action = .yes :=
  documented_iff check_c44b958f285e_32 e
example : tests check_c44b958f285e_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
