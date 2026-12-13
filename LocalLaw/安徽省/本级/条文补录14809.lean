import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十九条（节选）　限制车辆进入风景区，确需进入的，应当经管委会批准，按照指定的路线行驶，并在规定的地点停放。
应为事项正反记录核对
-/
def check_e398a73395eb_29 : Rule :=
  ⟨"限制车辆进入风景区，确需进入的，", .duty, "经管委会批准，按照指定的路线行驶，并在规定的地点停放"⟩
theorem rule_e398a73395eb_29 (e : Evidence) :
    (review check_e398a73395eb_29 e = present check_e398a73395eb_29.mode ↔ eligible check_e398a73395eb_29 e ∧
      e.confirms check_e398a73395eb_29.conduct = .yes ∧ e.refutes check_e398a73395eb_29.conduct = .no) ∧
    (review check_e398a73395eb_29 e = absent check_e398a73395eb_29.mode ↔ eligible check_e398a73395eb_29 e ∧
      e.confirms check_e398a73395eb_29.conduct = .no ∧ e.refutes check_e398a73395eb_29.conduct = .yes) ∧
    (review check_e398a73395eb_29 e = .conflict ↔ eligible check_e398a73395eb_29 e ∧
      e.confirms check_e398a73395eb_29.conduct = .yes ∧ e.refutes check_e398a73395eb_29.conduct = .yes) :=
  outcomes check_e398a73395eb_29 e
example : tests check_e398a73395eb_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
