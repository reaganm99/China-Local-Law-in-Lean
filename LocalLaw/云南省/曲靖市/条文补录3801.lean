import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时应当符合社会文明进步要求。
符合要求核对
-/
def check_d9f392250866_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时", none, .matchRule, "社会文明进步要求",
    "社会文明进步要求", [], none⟩
theorem rule_d9f392250866_6 (e : Evidence) :
    review check_d9f392250866_6 e = .unmet ↔ gap check_d9f392250866_6 e :=
  gap_iff check_d9f392250866_6 e
example : tests check_d9f392250866_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
