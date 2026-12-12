import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第二十一条（节选）　城市道路绿化应当符合行车视线、行车净空和行人通行的要求。
符合要求核对
-/
def check_5ac078019551_21 : Rule := ⟨"城市道路绿化", none, .matchRule, "行车视线、行车净空和行人通行的要求",
    "行车视线、行车净空和行人通行的要求", [], none⟩
theorem rule_5ac078019551_21 (e : Evidence) :
    review check_5ac078019551_21 e = .unmet ↔ gap check_5ac078019551_21 e :=
  gap_iff check_5ac078019551_21 e
example : tests check_5ac078019551_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
