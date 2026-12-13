import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c
原文节选
第十三条（节选）　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，有关专门委员会应当进行审议，向主席团提出审议意见，并印发会议。
应为事项正反记录核对
-/
def check_0e5a96aecc88_13 : Rule :=
  ⟨"列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，有关专门委员会", .duty, "进行审议，向主席团提出审议意见，并印发会议"⟩
theorem rule_0e5a96aecc88_13 (e : Evidence) :
    (review check_0e5a96aecc88_13 e = present check_0e5a96aecc88_13.mode ↔ eligible check_0e5a96aecc88_13 e ∧
      e.confirms check_0e5a96aecc88_13.conduct = .yes ∧ e.refutes check_0e5a96aecc88_13.conduct = .no) ∧
    (review check_0e5a96aecc88_13 e = absent check_0e5a96aecc88_13.mode ↔ eligible check_0e5a96aecc88_13 e ∧
      e.confirms check_0e5a96aecc88_13.conduct = .no ∧ e.refutes check_0e5a96aecc88_13.conduct = .yes) ∧
    (review check_0e5a96aecc88_13 e = .conflict ↔ eligible check_0e5a96aecc88_13 e ∧
      e.confirms check_0e5a96aecc88_13.conduct = .yes ∧ e.refutes check_0e5a96aecc88_13.conduct = .yes) :=
  outcomes check_0e5a96aecc88_13 e
example : tests check_0e5a96aecc88_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
