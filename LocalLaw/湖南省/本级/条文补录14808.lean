import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二十条（节选）　对于旅客和货主的投诉，受理单位应当自受理之日起十个工作日内作出书面答复。
应为事项正反记录核对
-/
def check_98fe292538e0_20 : Rule :=
  ⟨"对于旅客和货主的投诉，受理单位", .duty, "自受理之日起十个工作日内作出书面答复"⟩
theorem rule_98fe292538e0_20 (e : Evidence) :
    (review check_98fe292538e0_20 e = present check_98fe292538e0_20.mode ↔ eligible check_98fe292538e0_20 e ∧
      e.confirms check_98fe292538e0_20.conduct = .yes ∧ e.refutes check_98fe292538e0_20.conduct = .no) ∧
    (review check_98fe292538e0_20 e = absent check_98fe292538e0_20.mode ↔ eligible check_98fe292538e0_20 e ∧
      e.confirms check_98fe292538e0_20.conduct = .no ∧ e.refutes check_98fe292538e0_20.conduct = .yes) ∧
    (review check_98fe292538e0_20 e = .conflict ↔ eligible check_98fe292538e0_20 e ∧
      e.confirms check_98fe292538e0_20.conduct = .yes ∧ e.refutes check_98fe292538e0_20.conduct = .yes) :=
  outcomes check_98fe292538e0_20 e
example : tests check_98fe292538e0_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
