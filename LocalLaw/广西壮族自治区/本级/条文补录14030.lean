import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第九条（节选）　自治区人民政府应当根据形势发展需要和本自治区的实际情况，制定扶持高新区建设和发展的各种优惠政策；
办理依据核对
-/
def check_11b5f0992d8d_9 : Rule := ⟨"自治区人民政府", none, .basedOn, "形势发展需要和本自治区的实际情况",
    "形势发展需要和本自治区的实际情况", [], some "制定扶持高新区建设和发展的各种优惠政策"⟩
theorem rule_11b5f0992d8d_9 (e : Evidence) :
    review check_11b5f0992d8d_9 e = .unmet ↔ gap check_11b5f0992d8d_9 e :=
  gap_iff check_11b5f0992d8d_9 e
example : tests check_11b5f0992d8d_9 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
