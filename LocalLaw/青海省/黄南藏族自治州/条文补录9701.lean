import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第六条（节选）　立法应当从本州具体情况和实际需要出发，适应本州经济社会发展和全面深化改革的要求，突出地方特点和民族特色，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_79f67560119f_6 : Rule :=
  ⟨"立法", .duty, "从本州具体情况和实际需要出发，适应本州经济社会发展和全面深化改革的要求，突出地方特点和民族特色，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_79f67560119f_6 (e : Evidence) :
    (review check_79f67560119f_6 e = present check_79f67560119f_6.mode ↔ eligible check_79f67560119f_6 e ∧
      e.confirms check_79f67560119f_6.conduct = .yes ∧ e.refutes check_79f67560119f_6.conduct = .no) ∧
    (review check_79f67560119f_6 e = absent check_79f67560119f_6.mode ↔ eligible check_79f67560119f_6 e ∧
      e.confirms check_79f67560119f_6.conduct = .no ∧ e.refutes check_79f67560119f_6.conduct = .yes) ∧
    (review check_79f67560119f_6 e = .conflict ↔ eligible check_79f67560119f_6 e ∧
      e.confirms check_79f67560119f_6.conduct = .yes ∧ e.refutes check_79f67560119f_6.conduct = .yes) :=
  outcomes check_79f67560119f_6 e
example : tests check_79f67560119f_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第五十三条（节选）　自治条例、单行条例依法对法律、行政法规和本省地方性法规的规定作出变通规定的，应当说明变通的依据及理由。
应为事项正反记录核对
-/
def check_79f67560119f_53 : Rule :=
  ⟨"自治条例、单行条例依法对法律、行政法规和本省地方性法规的规定作出变通规定的，", .duty, "说明变通的依据及理由"⟩
theorem rule_79f67560119f_53 (e : Evidence) :
    (review check_79f67560119f_53 e = present check_79f67560119f_53.mode ↔ eligible check_79f67560119f_53 e ∧
      e.confirms check_79f67560119f_53.conduct = .yes ∧ e.refutes check_79f67560119f_53.conduct = .no) ∧
    (review check_79f67560119f_53 e = absent check_79f67560119f_53.mode ↔ eligible check_79f67560119f_53 e ∧
      e.confirms check_79f67560119f_53.conduct = .no ∧ e.refutes check_79f67560119f_53.conduct = .yes) ∧
    (review check_79f67560119f_53 e = .conflict ↔ eligible check_79f67560119f_53 e ∧
      e.confirms check_79f67560119f_53.conduct = .yes ∧ e.refutes check_79f67560119f_53.conduct = .yes) :=
  outcomes check_79f67560119f_53 e
example : tests check_79f67560119f_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
