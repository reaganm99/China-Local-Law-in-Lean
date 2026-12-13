import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十八条（节选）　市、区县人民政府应当制定优惠政策，鼓励社会资金采用多种模式投资既有民用建筑的节能改造，提供建筑节能服务。
同一义务下的连续要求记录
-/
def check_9dc7230bb69a_28 : Rule :=
  ⟨"市、区县人民政府", ["制定优惠政策", "鼓励社会资金采用多种模式投资既有民用建筑的节能改造", "提供建筑节能服务"]⟩
theorem rule_9dc7230bb69a_28 (e : Evidence) :
    complete check_9dc7230bb69a_28 e = true ↔ e.sameCase = true ∧ e.context check_9dc7230bb69a_28.subject = .yes ∧
      (∃ a ∈ check_9dc7230bb69a_28.actions, documented check_9dc7230bb69a_28 e a = true) ∧
      ∀ a ∈ check_9dc7230bb69a_28.actions, e.applicable a = .no ∨ documented check_9dc7230bb69a_28 e a = true :=
  complete_iff check_9dc7230bb69a_28 e
set_option maxRecDepth 4096 in
example : tests check_9dc7230bb69a_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第四条（节选）　节能工作应当实施节约与开发并举、把节约放在首位的能源发展战略，坚持统筹规划、政府引导、市场调节、技术推进、社会参与、依法管理的原则。
同一义务下的连续要求记录
-/
def check_95c5e029e881_4 : Rule :=
  ⟨"节能工作", ["实施节约与开发并举、把节约放在首位的能源发展战略", "坚持统筹规划、政府引导、市场调节、技术推进、社会参与、依法管理的原则"]⟩
theorem rule_95c5e029e881_4 (e : Evidence) :
    complete check_95c5e029e881_4 e = true ↔ e.sameCase = true ∧ e.context check_95c5e029e881_4.subject = .yes ∧
      (∃ a ∈ check_95c5e029e881_4.actions, documented check_95c5e029e881_4 e a = true) ∧
      ∀ a ∈ check_95c5e029e881_4.actions, e.applicable a = .no ∨ documented check_95c5e029e881_4 e a = true :=
  complete_iff check_95c5e029e881_4 e
set_option maxRecDepth 4096 in
example : tests check_95c5e029e881_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
