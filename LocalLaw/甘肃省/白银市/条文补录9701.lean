import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五十条（节选）　捐赠人对捐赠的黄河文化设施可以依法留名纪念。
可选事项正反记录核对
-/
def check_4f6fbe856662_50 : Rule :=
  ⟨"捐赠人对捐赠的黄河文化设施", .choice, "依法留名纪念"⟩
theorem rule_4f6fbe856662_50 (e : Evidence) :
    (review check_4f6fbe856662_50 e = present check_4f6fbe856662_50.mode ↔ eligible check_4f6fbe856662_50 e ∧
      e.confirms check_4f6fbe856662_50.conduct = .yes ∧ e.refutes check_4f6fbe856662_50.conduct = .no) ∧
    (review check_4f6fbe856662_50 e = absent check_4f6fbe856662_50.mode ↔ eligible check_4f6fbe856662_50 e ∧
      e.confirms check_4f6fbe856662_50.conduct = .no ∧ e.refutes check_4f6fbe856662_50.conduct = .yes) ∧
    (review check_4f6fbe856662_50 e = .conflict ↔ eligible check_4f6fbe856662_50 e ∧
      e.confirms check_4f6fbe856662_50.conduct = .yes ∧ e.refutes check_4f6fbe856662_50.conduct = .yes) :=
  outcomes check_4f6fbe856662_50 e
example : tests check_4f6fbe856662_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
