import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业发展，建设中医药强省，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_a5727a6fbf98_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业发展，建设中医药强省，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_a5727a6fbf98_1 (e : Evidence) :
    review check_a5727a6fbf98_1 e = .recorded ↔ e.scope check_a5727a6fbf98_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a5727a6fbf98_1 e = .yes ∧ e.record check_a5727a6fbf98_1.action = .yes ∧
      e.follows check_a5727a6fbf98_1.basis check_a5727a6fbf98_1.action = .yes :=
  recorded_iff check_a5727a6fbf98_1 e
example : tests check_a5727a6fbf98_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第一条（节选）　根据《中华人民共和国反不正当竞争法》（以下简称《反不正当竞争法》），结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_1cd413525f61_1 : Rule :=
  ⟨"根据《中华人民共和国反不正当竞争法》（以下简称《反不正当竞争法》），", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_1cd413525f61_1 (e : Evidence) :
    review check_1cd413525f61_1 e = .recorded ↔ e.scope check_1cd413525f61_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1cd413525f61_1 e = .yes ∧ e.record check_1cd413525f61_1.action = .yes ∧
      e.follows check_1cd413525f61_1.basis check_1cd413525f61_1.action = .yes :=
  recorded_iff check_1cd413525f61_1 e
example : tests check_1cd413525f61_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第一条（节选）　根据《中华人民共和国测绘法》和有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_ba3a17fc959b_1 : Rule :=
  ⟨"根据《中华人民共和国测绘法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_ba3a17fc959b_1 (e : Evidence) :
    review check_ba3a17fc959b_1 e = .recorded ↔ e.scope check_ba3a17fc959b_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ba3a17fc959b_1 e = .yes ∧ e.record check_ba3a17fc959b_1.action = .yes ∧
      e.follows check_ba3a17fc959b_1.basis check_ba3a17fc959b_1.action = .yes :=
  recorded_iff check_ba3a17fc959b_1 e
example : tests check_ba3a17fc959b_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第一条（节选）　为了更好满足人民群众对美好生活的需要，促进城乡环境卫生和生态环境持续改善，预防控制疾病，提高人民群众健康水平和生活品质，推进健康广东建设，根据宪法和有关法律法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_27e71cb82a11_1 : Rule :=
  ⟨"为了更好满足人民群众对美好生活的需要，促进城乡环境卫生和生态环境持续改善，预防控制疾病，提高人民群众健康水平和生活品质，推进健康广东建设，根据宪法和有关法律法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_27e71cb82a11_1 (e : Evidence) :
    review check_27e71cb82a11_1 e = .recorded ↔ e.scope check_27e71cb82a11_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_27e71cb82a11_1 e = .yes ∧ e.record check_27e71cb82a11_1.action = .yes ∧
      e.follows check_27e71cb82a11_1.basis check_27e71cb82a11_1.action = .yes :=
  recorded_iff check_27e71cb82a11_1 e
example : tests check_27e71cb82a11_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第一条（节选）　根据国务院《突发公共卫生事件应急条例》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_e2a7e3873933_1 : Rule :=
  ⟨"根据国务院《突发公共卫生事件应急条例》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_e2a7e3873933_1 (e : Evidence) :
    review check_e2a7e3873933_1 e = .recorded ↔ e.scope check_e2a7e3873933_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e2a7e3873933_1 e = .yes ∧ e.record check_e2a7e3873933_1.action = .yes ∧
      e.follows check_e2a7e3873933_1.basis check_e2a7e3873933_1.action = .yes :=
  recorded_iff check_e2a7e3873933_1 e
example : tests check_e2a7e3873933_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第一条（节选）　根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_9798e26ad56c_1 : Rule :=
  ⟨"根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_9798e26ad56c_1 (e : Evidence) :
    review check_9798e26ad56c_1 e = .recorded ↔ e.scope check_9798e26ad56c_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9798e26ad56c_1 e = .yes ∧ e.record check_9798e26ad56c_1.action = .yes ∧
      e.follows check_9798e26ad56c_1.basis check_9798e26ad56c_1.action = .yes :=
  recorded_iff check_9798e26ad56c_1 e
example : tests check_9798e26ad56c_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第一条（节选）　为了防御和减轻洪涝、干旱、台风灾害，保护人民生命财产安全，保障经济社会可持续发展，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》《中华人民共和国防汛条例》《中华人民共和国抗旱条例》《气象灾害防御条例》等有关法律法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_86217c80e785_1 : Rule :=
  ⟨"为了防御和减轻洪涝、干旱、台风灾害，保护人民生命财产安全，保障经济社会可持续发展，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》《中华人民共和国防汛条例》《中华人民共和国抗旱条例》《气象灾害防御条例》等有关法律法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_86217c80e785_1 (e : Evidence) :
    review check_86217c80e785_1 e = .recorded ↔ e.scope check_86217c80e785_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_86217c80e785_1 e = .yes ∧ e.record check_86217c80e785_1.action = .yes ∧
      e.follows check_86217c80e785_1.basis check_86217c80e785_1.action = .yes :=
  recorded_iff check_86217c80e785_1 e
example : tests check_86217c80e785_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_eb38f7e91d65_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》和有关法律、法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_eb38f7e91d65_1 (e : Evidence) :
    review check_eb38f7e91d65_1 e = .recorded ↔ e.scope check_eb38f7e91d65_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_eb38f7e91d65_1 e = .yes ∧ e.record check_eb38f7e91d65_1.action = .yes ∧
      e.follows check_eb38f7e91d65_1.basis check_eb38f7e91d65_1.action = .yes :=
  recorded_iff check_eb38f7e91d65_1 e
example : tests check_eb38f7e91d65_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第一条（节选）　根据中华人民共和国有关法律和法规，制定本条例。
地方制定条款所引依据
-/
def check_9c7d64412b9d_1 : Rule :=
  ⟨"本法规的制定背景与适用版本", .standard, "根据中华人民共和国有关法律和法规", "制定本条例"⟩
theorem rule_9c7d64412b9d_1 (e : Evidence) :
    review check_9c7d64412b9d_1 e = .recorded ↔ e.scope check_9c7d64412b9d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9c7d64412b9d_1 e = .yes ∧ e.record check_9c7d64412b9d_1.action = .yes ∧
      e.follows check_9c7d64412b9d_1.basis check_9c7d64412b9d_1.action = .yes :=
  recorded_iff check_9c7d64412b9d_1 e
example : tests check_9c7d64412b9d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
