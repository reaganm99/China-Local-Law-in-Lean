import Std

/- 对地方宣誓条款按标点切分，核对各段及次序。只处理档案条文中列出的誓词，仪式、时间及人员另核。
   公民教育中有序对依次表示权利和义务，两者可以同时存在。方式结合须同时核实两种方式及二者结合的事实；一般方针各要素分别检验。
   分类只核对条文列出的教育类别。具体教学内容、义务承担及实际效果不在本分支。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41
原文节选
第二条（节选）　国防教育分为普及教育和重点教育
教育类别的明示区分
-/
def educationKind_f9f04e62cf01_2 (category : String) : Bool := decide (category ∈ ["普及教育", "重点教育"])
theorem rule_f9f04e62cf01_2 (s : String) :
    educationKind_f9f04e62cf01_2 s = true ↔ s = "普及教育" ∨ s = "重点教育" := by simp [educationKind_f9f04e62cf01_2]
example : educationKind_f9f04e62cf01_2 "重点教育" = true := by decide
example : educationKind_f9f04e62cf01_2 "教学地点" = false := by decide

end LocalLaw.Supplement
