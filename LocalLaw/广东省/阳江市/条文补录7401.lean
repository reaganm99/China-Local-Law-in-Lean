import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第七条（节选）　新建、改建、扩建水产养殖场应当根据《建设项目环境影响评价分类管理名录》和有关规定依法进行环境影响评价。
明列依据与办理记录核对
-/
def check_9c88f3b46281_7 : Rule :=
  ⟨"新建、改建、扩建水产养殖场", .duty, .rule, "根据《建设项目环境影响评价分类管理名录》和有关规定", "依法进行环境影响评价"⟩
theorem rule_9c88f3b46281_7 (e : Evidence) :
    review check_9c88f3b46281_7 e = .matched ↔ confirmed check_9c88f3b46281_7 e :=
  matched_iff check_9c88f3b46281_7 e
example : tests check_9c88f3b46281_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第九条（节选）　新建、改建、扩建畜禽养殖场所应当根据《建设项目环境影响评价分类管理名录》和有关规定依法进行环境影响评价。
明列依据与办理记录核对
-/
def check_7819ce498627_9 : Rule :=
  ⟨"新建、改建、扩建畜禽养殖场所", .duty, .rule, "根据《建设项目环境影响评价分类管理名录》和有关规定", "依法进行环境影响评价"⟩
theorem rule_7819ce498627_9 (e : Evidence) :
    review check_7819ce498627_9 e = .matched ↔ confirmed check_7819ce498627_9 e :=
  matched_iff check_7819ce498627_9 e
example : tests check_7819ce498627_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
