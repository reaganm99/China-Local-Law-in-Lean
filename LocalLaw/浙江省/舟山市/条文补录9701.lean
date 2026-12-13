import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第四十七条（节选）　政府设立的统一政务咨询投诉举报平台负责受理有关居家养老服务的咨询和投诉举报,有关部门应当按照职责及时处理。
应为事项正反记录核对
-/
def check_85b183fcd6e9_47 : Rule :=
  ⟨"政府设立的统一政务咨询投诉举报平台负责受理有关居家养老服务的咨询和投诉举报,有关部门", .duty, "按照职责及时处理"⟩
theorem rule_85b183fcd6e9_47 (e : Evidence) :
    (review check_85b183fcd6e9_47 e = present check_85b183fcd6e9_47.mode ↔ eligible check_85b183fcd6e9_47 e ∧
      e.confirms check_85b183fcd6e9_47.conduct = .yes ∧ e.refutes check_85b183fcd6e9_47.conduct = .no) ∧
    (review check_85b183fcd6e9_47 e = absent check_85b183fcd6e9_47.mode ↔ eligible check_85b183fcd6e9_47 e ∧
      e.confirms check_85b183fcd6e9_47.conduct = .no ∧ e.refutes check_85b183fcd6e9_47.conduct = .yes) ∧
    (review check_85b183fcd6e9_47 e = .conflict ↔ eligible check_85b183fcd6e9_47 e ∧
      e.confirms check_85b183fcd6e9_47.conduct = .yes ∧ e.refutes check_85b183fcd6e9_47.conduct = .yes) :=
  outcomes check_85b183fcd6e9_47 e
example : tests check_85b183fcd6e9_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
