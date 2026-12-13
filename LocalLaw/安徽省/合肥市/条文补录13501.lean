import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十一条（节选）　对其他建筑物、构筑物进行外部修缮装饰、添加设施，所有权人应当按照保护规划的要求实施。
转引依据与办理记录
-/
def check_bc246a44de47_11 : Rule :=
  ⟨"对其他建筑物、构筑物进行外部修缮装饰、添加设施，所有权人应当", "保护规划的要求", "实施", .direct⟩
theorem rule_bc246a44de47_11 (e : Evidence) :
    documented check_bc246a44de47_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc246a44de47_11.matter = .yes ∧
      e.identified check_bc246a44de47_11.basis = .yes ∧ e.fits check_bc246a44de47_11.matter check_bc246a44de47_11.basis = .yes ∧
      condition check_bc246a44de47_11.mode e = true ∧ e.performed check_bc246a44de47_11.basis check_bc246a44de47_11.action = .yes :=
  documented_iff check_bc246a44de47_11 e
example : tests check_bc246a44de47_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第四条（节选）　各级人民政府对控制学生非正常辍学工作负总责，并依据本规定制定具体实施方案。
转引依据与办理记录
-/
def check_0ae5cfdd4786_4 : Rule :=
  ⟨"各级人民政府对控制学生非正常辍学工作负总责，并", "本规定", "制定具体实施方案", .direct⟩
theorem rule_0ae5cfdd4786_4 (e : Evidence) :
    documented check_0ae5cfdd4786_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_0ae5cfdd4786_4.matter = .yes ∧
      e.identified check_0ae5cfdd4786_4.basis = .yes ∧ e.fits check_0ae5cfdd4786_4.matter check_0ae5cfdd4786_4.basis = .yes ∧
      condition check_0ae5cfdd4786_4.mode e = true ∧ e.performed check_0ae5cfdd4786_4.basis check_0ae5cfdd4786_4.action = .yes :=
  documented_iff check_0ae5cfdd4786_4 e
example : tests check_0ae5cfdd4786_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
