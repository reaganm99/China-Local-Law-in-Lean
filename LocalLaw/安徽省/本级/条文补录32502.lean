import Std

/- 对地方宣誓条款按标点切分，核对各段及次序。只处理档案条文中列出的誓词，仪式、时间及人员另核。
   公民教育中有序对依次表示权利和义务，两者可以同时存在。方式结合须同时核实两种方式及二者结合的事实；一般方针各要素分别检验。
   分类只核对条文列出的教育类别。具体教学内容、义务承担及实际效果不在本分支。 -/
namespace LocalLaw.Supplement

/- 《安徽省全民国防教育条例（试行）》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d012870fde
原文节选
第六条（节选）　国防教育分为重点教育和普及教育
教育类别的明示区分
-/
def educationKind_d6a58bc94946_6 (category : String) : Bool := decide (category ∈ ["普及教育", "重点教育"])
theorem rule_d6a58bc94946_6 (s : String) :
    educationKind_d6a58bc94946_6 s = true ↔ s = "普及教育" ∨ s = "重点教育" := by simp [educationKind_d6a58bc94946_6]
example : educationKind_d6a58bc94946_6 "重点教育" = true := by decide
example : educationKind_d6a58bc94946_6 "教学地点" = false := by decide

end LocalLaw.Supplement
