import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第二十一条（节选）　服务内容包括：（一）助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务；（二）健康管理、家庭护理等健康服务；
列举前两项归类核对
-/
def check_fa42ff21b7f9_21 : Rule :=
  ⟨"服务内容包括", .member, "助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务", "健康管理、家庭护理等健康服务"⟩
theorem rule_fa42ff21b7f9_21 (e : Evidence) (i : Position) :
    review check_fa42ff21b7f9_21 e i = .listed ↔
    e.applies check_fa42ff21b7f9_21 i (words check_fa42ff21b7f9_21 i) = .yes ∧
    e.fact check_fa42ff21b7f9_21 i (words check_fa42ff21b7f9_21 i) = .yes :=
  positive_iff check_fa42ff21b7f9_21 e i
example : tests check_fa42ff21b7f9_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第三条（节选）　具体包括：（一）将军崖岩画、孔望山摩崖造像、郁林观石刻群、东连岛东海琅琊郡界域刻石等全国重点文物保护单位；（二）花果山前顶石刻群、白虎山摩崖题刻等省级文物保护单位；
列举前两项归类核对
-/
def check_8d82ef973d90_3 : Rule :=
  ⟨"具体包括", .member, "将军崖岩画、孔望山摩崖造像、郁林观石刻群、东连岛东海琅琊郡界域刻石等全国重点文物保护单位", "花果山前顶石刻群、白虎山摩崖题刻等省级文物保护单位"⟩
theorem rule_8d82ef973d90_3 (e : Evidence) (i : Position) :
    review check_8d82ef973d90_3 e i = .listed ↔
    e.applies check_8d82ef973d90_3 i (words check_8d82ef973d90_3 i) = .yes ∧
    e.fact check_8d82ef973d90_3 i (words check_8d82ef973d90_3 i) = .yes :=
  positive_iff check_8d82ef973d90_3 e i
example : tests check_8d82ef973d90_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
