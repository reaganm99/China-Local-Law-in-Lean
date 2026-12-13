import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第三十二条（节选）　质询案以书面方式提出，写明质询对象、质询的问题和内容。
书面质询的形式和内容
-/
-- 各项按同一质询案核实，不处理提出人数和受理程序。
def writtenInquiry_b034799a37f9_32 (written identifiesTarget specifiesQuestion setsOutContent : Bool) : Bool :=
  written && identifiesTarget && specifiesQuestion && setsOutContent
theorem rule_b034799a37f9_32 : writtenInquiry_b034799a37f9_32 true true true true = true ∧ writtenInquiry_b034799a37f9_32 false true true true = false := by decide
example : writtenInquiry_b034799a37f9_32 true true true true = true := by decide
example : writtenInquiry_b034799a37f9_32 false true true true = false := by decide
example : writtenInquiry_b034799a37f9_32 true false true true = false := by decide
example : writtenInquiry_b034799a37f9_32 true true false true = false := by decide
example : writtenInquiry_b034799a37f9_32 true true true false = false := by decide

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第五十七条（节选）　质询案以书面方式提出，写明质询的对象、质询的问题和内容。
书面质询的形式和内容
-/
-- 各项按同一质询案核实，不处理提出人数和受理程序。
def writtenInquiry_f3c0ede61e6b_57 (written identifiesTarget specifiesQuestion setsOutContent : Bool) : Bool :=
  written && identifiesTarget && specifiesQuestion && setsOutContent
theorem rule_f3c0ede61e6b_57 : writtenInquiry_f3c0ede61e6b_57 true true true true = true ∧ writtenInquiry_f3c0ede61e6b_57 false true true true = false := by decide
example : writtenInquiry_f3c0ede61e6b_57 true true true true = true := by decide
example : writtenInquiry_f3c0ede61e6b_57 false true true true = false := by decide
example : writtenInquiry_f3c0ede61e6b_57 true false true true = false := by decide
example : writtenInquiry_f3c0ede61e6b_57 true true false true = false := by decide
example : writtenInquiry_f3c0ede61e6b_57 true true true false = false := by decide

end LocalLaw.Supplement
