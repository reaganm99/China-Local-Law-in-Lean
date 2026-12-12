import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第九条（节选）　古城保护对象主要包括：（一）古城历史风貌和传统格局；（二）古城墙、开元观、玄妙观、太晖观以及其他各级文物保护单位，不可移动文物；
列举前两项归类核对
-/
def check_be6abbd573cf_9 : Rule :=
  ⟨"古城保护对象主要包括", .member, "古城历史风貌和传统格局", "古城墙、开元观、玄妙观、太晖观以及其他各级文物保护单位，不可移动文物"⟩
theorem rule_be6abbd573cf_9 (e : Evidence) (i : Position) :
    review check_be6abbd573cf_9 e i = .listed ↔
    e.applies check_be6abbd573cf_9 i (words check_be6abbd573cf_9 i) = .yes ∧
    e.fact check_be6abbd573cf_9 i (words check_be6abbd573cf_9 i) = .yes :=
  positive_iff check_be6abbd573cf_9 e i
example : tests check_be6abbd573cf_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第六条（节选）　公民应当遵守公共场所秩序：（一）不粗言秽语、不争吵斗殴、不袒露身体；（二）不在公共场所大声喧哗，不大声接打电话；
列举前两项分别核对
-/
def check_de46115e1705_6 : Rule :=
  ⟨"公民应当遵守公共场所秩序", .must, "不粗言秽语、不争吵斗殴、不袒露身体", "不在公共场所大声喧哗，不大声接打电话"⟩
theorem rule_de46115e1705_6 (e : Evidence) (i : Position) :
    review check_de46115e1705_6 e i = .fulfilled ↔
    e.applies check_de46115e1705_6 i (words check_de46115e1705_6 i) = .yes ∧
    e.fact check_de46115e1705_6 i (words check_de46115e1705_6 i) = .yes :=
  positive_iff check_de46115e1705_6 e i
example : tests check_de46115e1705_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《荆州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
原文节选
第七条（节选）　公民应当遵守公共交通秩序：（一）驾驶机动车不使用手持电话，不违反规定使用远光灯、鸣笛；（二）机动车不乱停乱靠，遇前方车辆停车等候或者缓慢行驶时，不借道超车或者占用对面车道，不穿插等候的车辆；
列举前两项分别核对
-/
def check_de46115e1705_7 : Rule :=
  ⟨"公民应当遵守公共交通秩序", .must, "驾驶机动车不使用手持电话，不违反规定使用远光灯、鸣笛", "机动车不乱停乱靠，遇前方车辆停车等候或者缓慢行驶时，不借道超车或者占用对面车道，不穿插等候的车辆"⟩
theorem rule_de46115e1705_7 (e : Evidence) (i : Position) :
    review check_de46115e1705_7 e i = .fulfilled ↔
    e.applies check_de46115e1705_7 i (words check_de46115e1705_7 i) = .yes ∧
    e.fact check_de46115e1705_7 i (words check_de46115e1705_7 i) = .yes :=
  positive_iff check_de46115e1705_7 e i
example : tests check_de46115e1705_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
