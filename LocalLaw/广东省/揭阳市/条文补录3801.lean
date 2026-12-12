import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第二十一条（节选）　业主委员会委员应当符合《物业管理条例》等法律、法规规定的任职条件。
符合要求核对
-/
def check_a0526a89e243_21 : Rule := ⟨"业主委员会委员", none, .matchRule, "《物业管理条例》等法律、法规规定的任职条件",
    "《物业管理条例》等法律、法规规定的任职条件", [], none⟩
theorem rule_a0526a89e243_21 (e : Evidence) :
    review check_a0526a89e243_21 e = .unmet ↔ gap check_a0526a89e243_21 e :=
  gap_iff check_a0526a89e243_21 e
example : tests check_a0526a89e243_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
