import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十二条（节选）　有关部门应当按照职责分工，配合做好人工影响天气的有关工作。
应为事项正反记录核对
-/
def check_5f91d40d7d95_12 : Rule :=
  ⟨"有关部门", .duty, "按照职责分工，配合做好人工影响天气的有关工作"⟩
theorem rule_5f91d40d7d95_12 (e : Evidence) :
    (review check_5f91d40d7d95_12 e = present check_5f91d40d7d95_12.mode ↔ eligible check_5f91d40d7d95_12 e ∧
      e.confirms check_5f91d40d7d95_12.conduct = .yes ∧ e.refutes check_5f91d40d7d95_12.conduct = .no) ∧
    (review check_5f91d40d7d95_12 e = absent check_5f91d40d7d95_12.mode ↔ eligible check_5f91d40d7d95_12 e ∧
      e.confirms check_5f91d40d7d95_12.conduct = .no ∧ e.refutes check_5f91d40d7d95_12.conduct = .yes) ∧
    (review check_5f91d40d7d95_12 e = .conflict ↔ eligible check_5f91d40d7d95_12 e ∧
      e.confirms check_5f91d40d7d95_12.conduct = .yes ∧ e.refutes check_5f91d40d7d95_12.conduct = .yes) :=
  outcomes check_5f91d40d7d95_12 e
example : tests check_5f91d40d7d95_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第七条（节选）　首次业主大会会议应当成立筹备组。
应为事项正反记录核对
-/
def check_7ec2117abf3f_7 : Rule :=
  ⟨"首次业主大会会议", .duty, "成立筹备组"⟩
theorem rule_7ec2117abf3f_7 (e : Evidence) :
    (review check_7ec2117abf3f_7 e = present check_7ec2117abf3f_7.mode ↔ eligible check_7ec2117abf3f_7 e ∧
      e.confirms check_7ec2117abf3f_7.conduct = .yes ∧ e.refutes check_7ec2117abf3f_7.conduct = .no) ∧
    (review check_7ec2117abf3f_7 e = absent check_7ec2117abf3f_7.mode ↔ eligible check_7ec2117abf3f_7 e ∧
      e.confirms check_7ec2117abf3f_7.conduct = .no ∧ e.refutes check_7ec2117abf3f_7.conduct = .yes) ∧
    (review check_7ec2117abf3f_7 e = .conflict ↔ eligible check_7ec2117abf3f_7 e ∧
      e.confirms check_7ec2117abf3f_7.conduct = .yes ∧ e.refutes check_7ec2117abf3f_7.conduct = .yes) :=
  outcomes check_7ec2117abf3f_7 e
example : tests check_7ec2117abf3f_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
