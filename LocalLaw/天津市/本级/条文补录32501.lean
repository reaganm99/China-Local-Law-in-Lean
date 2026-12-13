import Std

/- 对地方宣誓条款按标点切分，核对各段及次序。只处理档案条文中列出的誓词，仪式、时间及人员另核。
   公民教育中有序对依次表示权利和义务，两者可以同时存在。方式结合须同时核实两种方式及二者结合的事实；一般方针各要素分别检验。
   分类只核对条文列出的教育类别。具体教学内容、义务承担及实际效果不在本分支。 -/
namespace LocalLaw.Supplement

/- 《天津市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc9d5f0cef
原文节选
第四条（节选）　接受国防教育是公民依法享有的权利和应尽的义务
公民教育的权利及义务并存
-/
def dualStatus_a3fc973fb8b5_4 (citizen : Bool) : Option (Bool × Bool) :=
  if citizen then some (true, true) else none
theorem rule_a3fc973fb8b5_4 (c right duty : Bool) :
    dualStatus_a3fc973fb8b5_4 c = some (right, duty) ↔ c = true ∧ right = true ∧ duty = true := by
  cases c <;> cases right <;> cases duty <;> decide
example : dualStatus_a3fc973fb8b5_4 true = some (true, true) := by decide
example : dualStatus_a3fc973fb8b5_4 true ≠ some (true, false) := by decide
example : dualStatus_a3fc973fb8b5_4 false = none := by decide

end LocalLaw.Supplement
