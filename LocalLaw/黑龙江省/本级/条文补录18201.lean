import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业高质量发展，保护人民健康，根据《中华人民共和国中医药法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ff926fcc50f5_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业高质量发展，保护人民健康，根据《中华人民共和国中医药法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_ff926fcc50f5_1 (e : Evidence) :
    review check_ff926fcc50f5_1 e = .recorded ↔ e.scope check_ff926fcc50f5_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ff926fcc50f5_1 e = .yes ∧ e.record check_ff926fcc50f5_1.action = .yes ∧
      e.follows check_ff926fcc50f5_1.basis check_ff926fcc50f5_1.action = .yes :=
  recorded_iff check_ff926fcc50f5_1 e
example : tests check_ff926fcc50f5_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第一条（节选）　为规范公共安全技术防范管理，维护公共安全，保护公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_4291c2ce2b84_1 : Rule :=
  ⟨"为规范公共安全技术防范管理，维护公共安全，保护公民、法人和其他组织的合法权益，根据有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_4291c2ce2b84_1 (e : Evidence) :
    review check_4291c2ce2b84_1 e = .recorded ↔ e.scope check_4291c2ce2b84_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4291c2ce2b84_1 e = .yes ∧ e.record check_4291c2ce2b84_1.action = .yes ∧
      e.follows check_4291c2ce2b84_1.basis check_4291c2ce2b84_1.action = .yes :=
  recorded_iff check_4291c2ce2b84_1 e
example : tests check_4291c2ce2b84_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第一条（节选）　根据《中华人民共和国义务教育法》规定，结合我省具体情况，制定本条例。
地方制定条款中的本地实际
-/
def check_32b7abce4e02_1 : Rule :=
  ⟨"根据《中华人民共和国义务教育法》规定，", .circumstance, "结合我省具体情况", "制定本条例"⟩
theorem rule_32b7abce4e02_1 (e : Evidence) :
    review check_32b7abce4e02_1 e = .recorded ↔ e.scope check_32b7abce4e02_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_32b7abce4e02_1 e = .yes ∧ e.record check_32b7abce4e02_1.action = .yes ∧
      e.follows check_32b7abce4e02_1.basis check_32b7abce4e02_1.action = .yes :=
  recorded_iff check_32b7abce4e02_1 e
example : tests check_32b7abce4e02_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》第二十二条规定，结合我省实际情况，制定本办法。
地方制定条款中的本地实际
-/
def check_caba268d0afc_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》第二十二条规定，", .circumstance, "结合我省实际情况", "制定本办法"⟩
theorem rule_caba268d0afc_1 (e : Evidence) :
    review check_caba268d0afc_1 e = .recorded ↔ e.scope check_caba268d0afc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_caba268d0afc_1 e = .yes ∧ e.record check_caba268d0afc_1.action = .yes ∧
      e.follows check_caba268d0afc_1.basis check_caba268d0afc_1.action = .yes :=
  recorded_iff check_caba268d0afc_1 e
example : tests check_caba268d0afc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第一条（节选）　根据《中华人民共和国妇女权益保障法》和有关法律、法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2e9ac0e0265f_1 : Rule :=
  ⟨"根据《中华人民共和国妇女权益保障法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_2e9ac0e0265f_1 (e : Evidence) :
    review check_2e9ac0e0265f_1 e = .recorded ↔ e.scope check_2e9ac0e0265f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2e9ac0e0265f_1 e = .yes ∧ e.record check_2e9ac0e0265f_1.action = .yes ∧
      e.follows check_2e9ac0e0265f_1.basis check_2e9ac0e0265f_1.action = .yes :=
  recorded_iff check_2e9ac0e0265f_1 e
example : tests check_2e9ac0e0265f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第一条（节选）　为规范遗体和眼角膜捐献工作，发展医学事业，提高人体健康水平，维护公民合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_2890d68474e8_1 : Rule :=
  ⟨"为规范遗体和眼角膜捐献工作，发展医学事业，提高人体健康水平，维护公民合法权益，根据有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_2890d68474e8_1 (e : Evidence) :
    review check_2890d68474e8_1 e = .recorded ↔ e.scope check_2890d68474e8_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2890d68474e8_1 e = .yes ∧ e.record check_2890d68474e8_1.action = .yes ∧
      e.follows check_2890d68474e8_1.basis check_2890d68474e8_1.action = .yes :=
  recorded_iff check_2890d68474e8_1 e
example : tests check_2890d68474e8_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第一条（节选）　为了保护、合理利用野生药材资源，改善区域生态环境，发展中医药事业，保障人体健康，根据《中华人民共和国药品管理法》等有关法律、行政法规规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_37a3203e9b91_1 : Rule :=
  ⟨"为了保护、合理利用野生药材资源，改善区域生态环境，发展中医药事业，保障人体健康，根据《中华人民共和国药品管理法》等有关法律、行政法规规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_37a3203e9b91_1 (e : Evidence) :
    review check_37a3203e9b91_1 e = .recorded ↔ e.scope check_37a3203e9b91_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_37a3203e9b91_1 e = .yes ∧ e.record check_37a3203e9b91_1.action = .yes ∧
      e.follows check_37a3203e9b91_1.basis check_37a3203e9b91_1.action = .yes :=
  recorded_iff check_37a3203e9b91_1 e
example : tests check_37a3203e9b91_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，保障经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_8120980145dc_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，保障经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规的规定，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_8120980145dc_1 (e : Evidence) :
    review check_8120980145dc_1 e = .recorded ↔ e.scope check_8120980145dc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8120980145dc_1 e = .yes ∧ e.record check_8120980145dc_1.action = .yes ∧
      e.follows check_8120980145dc_1.basis check_8120980145dc_1.action = .yes :=
  recorded_iff check_8120980145dc_1 e
example : tests check_8120980145dc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
