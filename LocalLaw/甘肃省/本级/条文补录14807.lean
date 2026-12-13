import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十二条（节选）　在有关证据可能灭失或者以后难以取得的情况下，可依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁。
禁止事项正反记录核对
-/
def check_1773282985a8_32 : Rule :=
  ⟨"在有关证据可能灭失或者以后难以取得的情况下，可依法先行登记保存，当事人或者有关人员", .ban, "转移、隐匿或者销毁"⟩
theorem rule_1773282985a8_32 (e : Evidence) :
    (review check_1773282985a8_32 e = present check_1773282985a8_32.mode ↔ eligible check_1773282985a8_32 e ∧
      e.confirms check_1773282985a8_32.conduct = .yes ∧ e.refutes check_1773282985a8_32.conduct = .no) ∧
    (review check_1773282985a8_32 e = absent check_1773282985a8_32.mode ↔ eligible check_1773282985a8_32 e ∧
      e.confirms check_1773282985a8_32.conduct = .no ∧ e.refutes check_1773282985a8_32.conduct = .yes) ∧
    (review check_1773282985a8_32 e = .conflict ↔ eligible check_1773282985a8_32 e ∧
      e.confirms check_1773282985a8_32.conduct = .yes ∧ e.refutes check_1773282985a8_32.conduct = .yes) :=
  outcomes check_1773282985a8_32 e
example : tests check_1773282985a8_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
