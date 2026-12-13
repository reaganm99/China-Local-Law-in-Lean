import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第五十六条（节选）　自治条例、单行条例和地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_e170ceb835b4_56 : Rule :=
  ⟨"自治条例、单行条例和地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_e170ceb835b4_56 (e : Evidence) :
    (review check_e170ceb835b4_56 e = present check_e170ceb835b4_56.mode ↔ eligible check_e170ceb835b4_56 e ∧
      e.confirms check_e170ceb835b4_56.conduct = .yes ∧ e.refutes check_e170ceb835b4_56.conduct = .no) ∧
    (review check_e170ceb835b4_56 e = absent check_e170ceb835b4_56.mode ↔ eligible check_e170ceb835b4_56 e ∧
      e.confirms check_e170ceb835b4_56.conduct = .no ∧ e.refutes check_e170ceb835b4_56.conduct = .yes) ∧
    (review check_e170ceb835b4_56 e = .conflict ↔ eligible check_e170ceb835b4_56 e ∧
      e.confirms check_e170ceb835b4_56.conduct = .yes ∧ e.refutes check_e170ceb835b4_56.conduct = .yes) :=
  outcomes check_e170ceb835b4_56 e
example : tests check_e170ceb835b4_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
