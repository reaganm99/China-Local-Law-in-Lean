import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第十七条（节选）　智能网联汽车所有人、管理人应当对自动驾驶系统和其他涉及智能网联汽车安全的设施设备进行定期维护。
应为事项正反记录核对
-/
def check_682d85304e29_17 : Rule :=
  ⟨"智能网联汽车所有人、管理人", .duty, "对自动驾驶系统和其他涉及智能网联汽车安全的设施设备进行定期维护"⟩
theorem rule_682d85304e29_17 (e : Evidence) :
    (review check_682d85304e29_17 e = present check_682d85304e29_17.mode ↔ eligible check_682d85304e29_17 e ∧
      e.confirms check_682d85304e29_17.conduct = .yes ∧ e.refutes check_682d85304e29_17.conduct = .no) ∧
    (review check_682d85304e29_17 e = absent check_682d85304e29_17.mode ↔ eligible check_682d85304e29_17 e ∧
      e.confirms check_682d85304e29_17.conduct = .no ∧ e.refutes check_682d85304e29_17.conduct = .yes) ∧
    (review check_682d85304e29_17 e = .conflict ↔ eligible check_682d85304e29_17 e ∧
      e.confirms check_682d85304e29_17.conduct = .yes ∧ e.refutes check_682d85304e29_17.conduct = .yes) :=
  outcomes check_682d85304e29_17 e
example : tests check_682d85304e29_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
