import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第三十六条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_89df44f09412_36 : Rule :=
  ⟨"常务委员会会议审议法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_89df44f09412_36 (e : Evidence) :
    (review check_89df44f09412_36 e = present check_89df44f09412_36.mode ↔ eligible check_89df44f09412_36 e ∧
      e.confirms check_89df44f09412_36.conduct = .yes ∧ e.refutes check_89df44f09412_36.conduct = .no) ∧
    (review check_89df44f09412_36 e = absent check_89df44f09412_36.mode ↔ eligible check_89df44f09412_36 e ∧
      e.confirms check_89df44f09412_36.conduct = .no ∧ e.refutes check_89df44f09412_36.conduct = .yes) ∧
    (review check_89df44f09412_36 e = .conflict ↔ eligible check_89df44f09412_36 e ∧
      e.confirms check_89df44f09412_36.conduct = .yes ∧ e.refutes check_89df44f09412_36.conduct = .yes) :=
  outcomes check_89df44f09412_36 e
example : tests check_89df44f09412_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
