import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十八条（节选）　历史建筑应当根据历史、科学、艺术、社会价值及完好程度，实行分类保护。
办理依据核对
-/
def check_691de0cbc7a1_18 : Rule := ⟨"历史建筑", none, .basedOn, "历史、科学、艺术、社会价值及完好程度",
    "历史、科学、艺术、社会价值及完好程度", [], some "实行分类保护"⟩
theorem rule_691de0cbc7a1_18 (e : Evidence) :
    review check_691de0cbc7a1_18 e = .unmet ↔ gap check_691de0cbc7a1_18 e :=
  gap_iff check_691de0cbc7a1_18 e
example : tests check_691de0cbc7a1_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
