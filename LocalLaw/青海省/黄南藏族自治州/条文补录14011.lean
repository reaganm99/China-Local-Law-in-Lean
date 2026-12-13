import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十条（节选）　水资源保护规划应当与国土空间规划、生态环境保护规划、农牧业及其他产业发展规划相协调，明确规划水域水量、水质和水生态保护目标，制定污染物限制排放总量控制方案，提出水量保障、水质保护和水生态保护与修复措施等。
应为事项正反记录核对
-/
def check_77c69c4c8cf1_10 : Rule :=
  ⟨"水资源保护规划", .duty, "与国土空间规划、生态环境保护规划、农牧业及其他产业发展规划相协调，明确规划水域水量、水质和水生态保护目标，制定污染物限制排放总量控制方案，提出水量保障、水质保护和水生态保护与修复措施等"⟩
theorem rule_77c69c4c8cf1_10 (e : Evidence) :
    (review check_77c69c4c8cf1_10 e = present check_77c69c4c8cf1_10.mode ↔ eligible check_77c69c4c8cf1_10 e ∧
      e.confirms check_77c69c4c8cf1_10.conduct = .yes ∧ e.refutes check_77c69c4c8cf1_10.conduct = .no) ∧
    (review check_77c69c4c8cf1_10 e = absent check_77c69c4c8cf1_10.mode ↔ eligible check_77c69c4c8cf1_10 e ∧
      e.confirms check_77c69c4c8cf1_10.conduct = .no ∧ e.refutes check_77c69c4c8cf1_10.conduct = .yes) ∧
    (review check_77c69c4c8cf1_10 e = .conflict ↔ eligible check_77c69c4c8cf1_10 e ∧
      e.confirms check_77c69c4c8cf1_10.conduct = .yes ∧ e.refutes check_77c69c4c8cf1_10.conduct = .yes) :=
  outcomes check_77c69c4c8cf1_10 e
example : tests check_77c69c4c8cf1_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
