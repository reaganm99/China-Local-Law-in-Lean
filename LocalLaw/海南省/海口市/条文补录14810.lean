import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第十一条（节选）　城市新区建设、旧区改造以及新建、改建、扩建工程的排水设施，应当按照雨水、污水分流排放的要求建设。
转引依据与办理记录
-/
def check_e7d249ff2f7c_11 : Rule :=
  ⟨"城市新区建设、旧区改造以及新建、改建、扩建工程的排水设施，应当", "雨水、污水分流排放的要求", "建设", .direct⟩
theorem rule_e7d249ff2f7c_11 (e : Evidence) :
    documented check_e7d249ff2f7c_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_e7d249ff2f7c_11.matter = .yes ∧
      e.identified check_e7d249ff2f7c_11.basis = .yes ∧ e.fits check_e7d249ff2f7c_11.matter check_e7d249ff2f7c_11.basis = .yes ∧
      condition check_e7d249ff2f7c_11.mode e = true ∧ e.performed check_e7d249ff2f7c_11.basis check_e7d249ff2f7c_11.action = .yes :=
  documented_iff check_e7d249ff2f7c_11 e
example : tests check_e7d249ff2f7c_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
