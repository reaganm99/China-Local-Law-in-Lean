import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第四十二条（节选）　本条例第二条第一款规定之外，镇（乡）规划区以及经县级以上人民政府确定实施城市化管理的区域，其绿化的规划、建设、保护和管理，参照本条例执行。
参照依据与可比性记录
-/
def check_76c62f684cd1_42 : Rule :=
  ⟨"本条例第二条第一款规定之外，镇（乡）规划区以及经县级以上人民政府确定实施城市化管理的区域，其绿化的规划、建设、保护和管理，", "本条例", "执行", .reference⟩
theorem rule_76c62f684cd1_42 (e : Evidence) :
    documented check_76c62f684cd1_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_76c62f684cd1_42.matter = .yes ∧
      e.identified check_76c62f684cd1_42.basis = .yes ∧ e.fits check_76c62f684cd1_42.matter check_76c62f684cd1_42.basis = .yes ∧
      condition check_76c62f684cd1_42.mode e = true ∧ e.performed check_76c62f684cd1_42.basis check_76c62f684cd1_42.action = .yes :=
  documented_iff check_76c62f684cd1_42 e
example : tests check_76c62f684cd1_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
