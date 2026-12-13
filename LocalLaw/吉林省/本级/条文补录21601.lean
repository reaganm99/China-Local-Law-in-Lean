import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第五条（节选）　中国共产党在农村的基层组织，按照中国共产党章程进行工作，发挥领导核心作用，领导和支持村民委员会行使职权；
明确转引的办理依据及事项
-/
def check_0b03233960e6_5 : Rule :=
  ⟨"中国共产党在农村的基层组织，", "中国共产党章程", "进行工作，发挥领导核心作用，领导和支持村民委员会行使职权", .direct⟩
theorem rule_0b03233960e6_5 (e : Evidence) :
    documented check_0b03233960e6_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b03233960e6_5.matter = .yes ∧
      e.identified check_0b03233960e6_5.basis = .yes ∧ e.fits check_0b03233960e6_5.matter check_0b03233960e6_5.basis = .yes ∧
      condition check_0b03233960e6_5.mode e = true ∧ e.performed check_0b03233960e6_5.basis check_0b03233960e6_5.action = .yes :=
  documented_iff check_0b03233960e6_5 e
example : tests check_0b03233960e6_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第四条（节选）　县（含县级）以上人民政府的价格、财政、审计部门按规定的权限，负责监督检查本条例的执行。
明确转引的办理依据及事项
-/
def check_bc76a49b776c_4 : Rule :=
  ⟨"县（含县级）以上人民政府的价格、财政、审计部门", "规定的权限", "负责监督检查本条例的执行", .direct⟩
theorem rule_bc76a49b776c_4 (e : Evidence) :
    documented check_bc76a49b776c_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc76a49b776c_4.matter = .yes ∧
      e.identified check_bc76a49b776c_4.basis = .yes ∧ e.fits check_bc76a49b776c_4.matter check_bc76a49b776c_4.basis = .yes ∧
      condition check_bc76a49b776c_4.mode e = true ∧ e.performed check_bc76a49b776c_4.basis check_bc76a49b776c_4.action = .yes :=
  documented_iff check_bc76a49b776c_4 e
example : tests check_bc76a49b776c_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十六条（节选）　机场控制区人员、车辆的通行证件，按照国家有关规定核发。
明确转引的办理依据及事项
-/
def check_91b31d7a41ce_16 : Rule :=
  ⟨"机场控制区人员、车辆的通行证件，", "国家有关规定", "核发", .direct⟩
theorem rule_91b31d7a41ce_16 (e : Evidence) :
    documented check_91b31d7a41ce_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_91b31d7a41ce_16.matter = .yes ∧
      e.identified check_91b31d7a41ce_16.basis = .yes ∧ e.fits check_91b31d7a41ce_16.matter check_91b31d7a41ce_16.basis = .yes ∧
      condition check_91b31d7a41ce_16.mode e = true ∧ e.performed check_91b31d7a41ce_16.basis check_91b31d7a41ce_16.action = .yes :=
  documented_iff check_91b31d7a41ce_16 e
example : tests check_91b31d7a41ce_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十一条（节选）　国家级自然保护区的设立、撤销和调整等，按国家有关规定执行。
明确转引的办理依据及事项
-/
def check_28637dc7c46c_11 : Rule :=
  ⟨"国家级自然保护区的设立、撤销和调整等，", "国家有关规定", "执行", .direct⟩
theorem rule_28637dc7c46c_11 (e : Evidence) :
    documented check_28637dc7c46c_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_28637dc7c46c_11.matter = .yes ∧
      e.identified check_28637dc7c46c_11.basis = .yes ∧ e.fits check_28637dc7c46c_11.matter check_28637dc7c46c_11.basis = .yes ∧
      condition check_28637dc7c46c_11.mode e = true ∧ e.performed check_28637dc7c46c_11.basis check_28637dc7c46c_11.action = .yes :=
  documented_iff check_28637dc7c46c_11 e
example : tests check_28637dc7c46c_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
