import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第二十三条（节选）　因工程建设等原因确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当征得相关主管部门、所有权人、使用人和运行维护责任人同意，依法办理相关手续，按照不低于原标准进行恢复或者建设，承担相关费用，并纳入主体工程一并验收。
转引依据与办理记录
-/
def check_bc812ecb41d5_23 : Rule :=
  ⟨"因工程建设等原因确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当征得相关主管部门、所有权人、使用人和运行维护责任人同意，依法办理相关手续，", "不低于原标准", "进行恢复或者建设，承担相关费用，并纳入主体工程一并验收", .direct⟩
theorem rule_bc812ecb41d5_23 (e : Evidence) :
    documented check_bc812ecb41d5_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc812ecb41d5_23.matter = .yes ∧
      e.identified check_bc812ecb41d5_23.basis = .yes ∧ e.fits check_bc812ecb41d5_23.matter check_bc812ecb41d5_23.basis = .yes ∧
      condition check_bc812ecb41d5_23.mode e = true ∧ e.performed check_bc812ecb41d5_23.basis check_bc812ecb41d5_23.action = .yes :=
  documented_iff check_bc812ecb41d5_23 e
example : tests check_bc812ecb41d5_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
