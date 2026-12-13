import Std

/- 对地方宣誓条款按标点切分，核对各段及次序。只处理档案条文中列出的誓词，仪式、时间及人员另核。
   公民教育中有序对依次表示权利和义务，两者可以同时存在。方式结合须同时核实两种方式及二者结合的事实；一般方针各要素分别检验。
   分类只核对条文列出的教育类别。具体教学内容、义务承担及实际效果不在本分支。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第四条（节选）　经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与行为教育相结合
教育方式结合与方针要素
-/
def combinedStudy_1c798feebd99_4 (has : String → Option Bool) : Bool := decide (has "经常教育" = some true ∧ has "集中教育" = some true ∧ has "经常教育与集中教育相结合" = some true ∧ has "普及教育" = some true ∧ has "重点教育" = some true ∧ has "普及教育与重点教育相结合" = some true ∧ has "理论教育" = some true ∧ has "行为教育" = some true ∧ has "理论教育与行为教育相结合" = some true)
theorem rule_1c798feebd99_4 (has : String → Option Bool) :
    combinedStudy_1c798feebd99_4 has = true ↔ has "经常教育" = some true ∧ has "集中教育" = some true ∧ has "经常教育与集中教育相结合" = some true ∧ has "普及教育" = some true ∧ has "重点教育" = some true ∧ has "普及教育与重点教育相结合" = some true ∧ has "理论教育" = some true ∧ has "行为教育" = some true ∧ has "理论教育与行为教育相结合" = some true := by simp [combinedStudy_1c798feebd99_4]
example : combinedStudy_1c798feebd99_4 (fun _ => some true) = true := by decide
example : combinedStudy_1c798feebd99_4 (fun n => some (n != "理论教育与行为教育相结合")) = false := by decide
example : combinedStudy_1c798feebd99_4 (fun _ => none) = false := by decide

end LocalLaw.Supplement
