import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《马鞍山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8490d15f411e
原文节选
第二十八条（节选）　对海绵城市建设、规划、设计、施工图审查、施工、监理、运行维护、第三方技术服务机构等有关单位违反本条例规定的，有关部门应当依法建立市场主体信用记录，按照国家有关规定实施信用监管，加大从业机构和执业人员诚信建设，规范市场秩序。
转引依据与办理记录
-/
def check_b3a2da714978_28 : Rule :=
  ⟨"对海绵城市建设、规划、设计、施工图审查、施工、监理、运行维护、第三方技术服务机构等有关单位违反本条例规定的，有关部门应当依法建立市场主体信用记录，", "国家有关规定", "实施信用监管，加大从业机构和执业人员诚信建设，规范市场秩序", .direct⟩
theorem rule_b3a2da714978_28 (e : Evidence) :
    documented check_b3a2da714978_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_b3a2da714978_28.matter = .yes ∧
      e.identified check_b3a2da714978_28.basis = .yes ∧ e.fits check_b3a2da714978_28.matter check_b3a2da714978_28.basis = .yes ∧
      condition check_b3a2da714978_28.mode e = true ∧ e.performed check_b3a2da714978_28.basis check_b3a2da714978_28.action = .yes :=
  documented_iff check_b3a2da714978_28 e
example : tests check_b3a2da714978_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
