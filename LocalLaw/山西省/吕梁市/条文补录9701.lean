import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第十七条（节选）　监护人应当依法履行对被监护人安全、文明使用电梯的监护义务。
应为事项正反记录核对
-/
def check_b33ce7ed29b7_17 : Rule :=
  ⟨"监护人", .duty, "依法履行对被监护人安全、文明使用电梯的监护义务"⟩
theorem rule_b33ce7ed29b7_17 (e : Evidence) :
    (review check_b33ce7ed29b7_17 e = present check_b33ce7ed29b7_17.mode ↔ eligible check_b33ce7ed29b7_17 e ∧
      e.confirms check_b33ce7ed29b7_17.conduct = .yes ∧ e.refutes check_b33ce7ed29b7_17.conduct = .no) ∧
    (review check_b33ce7ed29b7_17 e = absent check_b33ce7ed29b7_17.mode ↔ eligible check_b33ce7ed29b7_17 e ∧
      e.confirms check_b33ce7ed29b7_17.conduct = .no ∧ e.refutes check_b33ce7ed29b7_17.conduct = .yes) ∧
    (review check_b33ce7ed29b7_17 e = .conflict ↔ eligible check_b33ce7ed29b7_17 e ∧
      e.confirms check_b33ce7ed29b7_17.conduct = .yes ∧ e.refutes check_b33ce7ed29b7_17.conduct = .yes) :=
  outcomes check_b33ce7ed29b7_17 e
example : tests check_b33ce7ed29b7_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十二条（节选）　禁牧休牧工作应当实行市、县、乡、村四级林长责任制度。
应为事项正反记录核对
-/
def check_8d38ffc76a67_12 : Rule :=
  ⟨"禁牧休牧工作", .duty, "实行市、县、乡、村四级林长责任制度"⟩
theorem rule_8d38ffc76a67_12 (e : Evidence) :
    (review check_8d38ffc76a67_12 e = present check_8d38ffc76a67_12.mode ↔ eligible check_8d38ffc76a67_12 e ∧
      e.confirms check_8d38ffc76a67_12.conduct = .yes ∧ e.refutes check_8d38ffc76a67_12.conduct = .no) ∧
    (review check_8d38ffc76a67_12 e = absent check_8d38ffc76a67_12.mode ↔ eligible check_8d38ffc76a67_12 e ∧
      e.confirms check_8d38ffc76a67_12.conduct = .no ∧ e.refutes check_8d38ffc76a67_12.conduct = .yes) ∧
    (review check_8d38ffc76a67_12 e = .conflict ↔ eligible check_8d38ffc76a67_12 e ∧
      e.confirms check_8d38ffc76a67_12.conduct = .yes ∧ e.refutes check_8d38ffc76a67_12.conduct = .yes) :=
  outcomes check_8d38ffc76a67_12 e
example : tests check_8d38ffc76a67_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
