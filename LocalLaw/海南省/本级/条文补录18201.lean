import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》（以下简称《村民委员会组织法》）和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c0a2890281fb_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》（以下简称《村民委员会组织法》）和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_c0a2890281fb_1 (e : Evidence) :
    review check_c0a2890281fb_1 e = .recorded ↔ e.scope check_c0a2890281fb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c0a2890281fb_1 e = .yes ∧ e.record check_c0a2890281fb_1.action = .yes ∧
      e.follows check_c0a2890281fb_1.basis check_c0a2890281fb_1.action = .yes :=
  recorded_iff check_c0a2890281fb_1 e
example : tests check_c0a2890281fb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第一条（节选）　根据《中华人民共和国残疾人保障法》等法律和行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_557cbf929148_1 : Rule :=
  ⟨"根据《中华人民共和国残疾人保障法》等法律和行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_557cbf929148_1 (e : Evidence) :
    review check_557cbf929148_1 e = .recorded ↔ e.scope check_557cbf929148_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_557cbf929148_1 e = .yes ∧ e.record check_557cbf929148_1.action = .yes ∧
      e.follows check_557cbf929148_1.basis check_557cbf929148_1.action = .yes :=
  recorded_iff check_557cbf929148_1 e
example : tests check_557cbf929148_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第一条（节选）　根据《中华人民共和国母婴保健法》《中华人民共和国母婴保健法实施办法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_f3c812443516_1 : Rule :=
  ⟨"根据《中华人民共和国母婴保健法》《中华人民共和国母婴保健法实施办法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_f3c812443516_1 (e : Evidence) :
    review check_f3c812443516_1 e = .recorded ↔ e.scope check_f3c812443516_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_f3c812443516_1 e = .yes ∧ e.record check_f3c812443516_1.action = .yes ∧
      e.follows check_f3c812443516_1.basis check_f3c812443516_1.action = .yes :=
  recorded_iff check_f3c812443516_1 e
example : tests check_f3c812443516_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e83476478a4d_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》等法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_e83476478a4d_1 (e : Evidence) :
    review check_e83476478a4d_1 e = .recorded ↔ e.scope check_e83476478a4d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e83476478a4d_1 e = .yes ∧ e.record check_e83476478a4d_1.action = .yes ∧
      e.follows check_e83476478a4d_1.basis check_e83476478a4d_1.action = .yes :=
  recorded_iff check_e83476478a4d_1 e
example : tests check_e83476478a4d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第一条（节选）　为了加强湿地保护，维护和增强湿地生态、碳汇功能及生物多样性，保障生态安全，促进国家生态文明试验区建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_5ff4e28f3b90_1 : Rule :=
  ⟨"为了加强湿地保护，维护和增强湿地生态、碳汇功能及生物多样性，保障生态安全，促进国家生态文明试验区建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_5ff4e28f3b90_1 (e : Evidence) :
    review check_5ff4e28f3b90_1 e = .recorded ↔ e.scope check_5ff4e28f3b90_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5ff4e28f3b90_1 e = .yes ∧ e.record check_5ff4e28f3b90_1.action = .yes ∧
      e.follows check_5ff4e28f3b90_1.basis check_5ff4e28f3b90_1.action = .yes :=
  recorded_iff check_5ff4e28f3b90_1 e
example : tests check_5ff4e28f3b90_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018272b156915c6d
原文节选
第一条（节选）　根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_22b3a6690805_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》《中华人民共和国行政处罚法》的有关规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_22b3a6690805_1 (e : Evidence) :
    review check_22b3a6690805_1 e = .recorded ↔ e.scope check_22b3a6690805_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_22b3a6690805_1 e = .yes ∧ e.record check_22b3a6690805_1.action = .yes ∧
      e.follows check_22b3a6690805_1.basis check_22b3a6690805_1.action = .yes :=
  recorded_iff check_22b3a6690805_1 e
example : tests check_22b3a6690805_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第一条（节选）　为了防御和减轻地震、火山灾害，保护人民生命和财产安全，促进经济建设和社会发展，根据《中华人民共和国防震减灾法》等有关法律、法规的规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_eb04e487786f_1 : Rule :=
  ⟨"为了防御和减轻地震、火山灾害，保护人民生命和财产安全，促进经济建设和社会发展，根据《中华人民共和国防震减灾法》等有关法律、法规的规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_eb04e487786f_1 (e : Evidence) :
    review check_eb04e487786f_1 e = .recorded ↔ e.scope check_eb04e487786f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb04e487786f_1 e = .yes ∧ e.record check_eb04e487786f_1.action = .yes ∧
      e.follows check_eb04e487786f_1.basis check_eb04e487786f_1.action = .yes :=
  recorded_iff check_eb04e487786f_1 e
example : tests check_eb04e487786f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
