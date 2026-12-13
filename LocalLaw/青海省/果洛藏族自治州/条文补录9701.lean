import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第五条（节选）　立法应当从本州具体情况和实际需要出发，适应本州经济社会发展和全面深化改革的要求，体现地方特点和民族特色，科学合理规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_07667c5b673a_5 : Rule :=
  ⟨"立法", .duty, "从本州具体情况和实际需要出发，适应本州经济社会发展和全面深化改革的要求，体现地方特点和民族特色，科学合理规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_07667c5b673a_5 (e : Evidence) :
    (review check_07667c5b673a_5 e = present check_07667c5b673a_5.mode ↔ eligible check_07667c5b673a_5 e ∧
      e.confirms check_07667c5b673a_5.conduct = .yes ∧ e.refutes check_07667c5b673a_5.conduct = .no) ∧
    (review check_07667c5b673a_5 e = absent check_07667c5b673a_5.mode ↔ eligible check_07667c5b673a_5 e ∧
      e.confirms check_07667c5b673a_5.conduct = .no ∧ e.refutes check_07667c5b673a_5.conduct = .yes) ∧
    (review check_07667c5b673a_5 e = .conflict ↔ eligible check_07667c5b673a_5 e ∧
      e.confirms check_07667c5b673a_5.conduct = .yes ∧ e.refutes check_07667c5b673a_5.conduct = .yes) :=
  outcomes check_07667c5b673a_5 e
example : tests check_07667c5b673a_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
