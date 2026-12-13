import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三十九条（节选）　在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，应当遵守文物保护、非物质文化遗产保护有关法律法规的规定。
应为事项正反记录核对
-/
def check_7e4f1afb9755_39 : Rule :=
  ⟨"在传统村落保护范围内涉及文物保护、非物质文化遗产保护的，", .duty, "遵守文物保护、非物质文化遗产保护有关法律法规的规定"⟩
theorem rule_7e4f1afb9755_39 (e : Evidence) :
    (review check_7e4f1afb9755_39 e = present check_7e4f1afb9755_39.mode ↔ eligible check_7e4f1afb9755_39 e ∧
      e.confirms check_7e4f1afb9755_39.conduct = .yes ∧ e.refutes check_7e4f1afb9755_39.conduct = .no) ∧
    (review check_7e4f1afb9755_39 e = absent check_7e4f1afb9755_39.mode ↔ eligible check_7e4f1afb9755_39 e ∧
      e.confirms check_7e4f1afb9755_39.conduct = .no ∧ e.refutes check_7e4f1afb9755_39.conduct = .yes) ∧
    (review check_7e4f1afb9755_39 e = .conflict ↔ eligible check_7e4f1afb9755_39 e ∧
      e.confirms check_7e4f1afb9755_39.conduct = .yes ∧ e.refutes check_7e4f1afb9755_39.conduct = .yes) :=
  outcomes check_7e4f1afb9755_39 e
example : tests check_7e4f1afb9755_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
