import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第十八条（节选）　收集、贮存、运输、利用、处置垃圾的单位和个人，应当采取防扬散、流失、渗漏措施，防止造成二次污染。
应为事项正反记录核对
-/
def check_aa0fa60bb8b3_18 : Rule :=
  ⟨"收集、贮存、运输、利用、处置垃圾的单位和个人，", .duty, "采取防扬散、流失、渗漏措施，防止造成二次污染"⟩
theorem rule_aa0fa60bb8b3_18 (e : Evidence) :
    (review check_aa0fa60bb8b3_18 e = present check_aa0fa60bb8b3_18.mode ↔ eligible check_aa0fa60bb8b3_18 e ∧
      e.confirms check_aa0fa60bb8b3_18.conduct = .yes ∧ e.refutes check_aa0fa60bb8b3_18.conduct = .no) ∧
    (review check_aa0fa60bb8b3_18 e = absent check_aa0fa60bb8b3_18.mode ↔ eligible check_aa0fa60bb8b3_18 e ∧
      e.confirms check_aa0fa60bb8b3_18.conduct = .no ∧ e.refutes check_aa0fa60bb8b3_18.conduct = .yes) ∧
    (review check_aa0fa60bb8b3_18 e = .conflict ↔ eligible check_aa0fa60bb8b3_18 e ∧
      e.confirms check_aa0fa60bb8b3_18.conduct = .yes ∧ e.refutes check_aa0fa60bb8b3_18.conduct = .yes) :=
  outcomes check_aa0fa60bb8b3_18 e
example : tests check_aa0fa60bb8b3_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
