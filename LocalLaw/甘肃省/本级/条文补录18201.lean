import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第一条（节选）　为了继承和弘扬中医药，保障和促进中医药事业发展，保护公众健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_67c369af68a3_1 : Rule :=
  ⟨"为了继承和弘扬中医药，保障和促进中医药事业发展，保护公众健康，根据《中华人民共和国中医药法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_67c369af68a3_1 (e : Evidence) :
    review check_67c369af68a3_1 e = .recorded ↔ e.scope check_67c369af68a3_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_67c369af68a3_1 e = .yes ∧ e.record check_67c369af68a3_1.action = .yes ∧
      e.follows check_67c369af68a3_1.basis check_67c369af68a3_1.action = .yes :=
  recorded_iff check_67c369af68a3_1 e
example : tests check_67c369af68a3_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本省实际，制定本规则。
地方制定条款中的本地实际
-/
def check_12b985e4e692_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，", .circumstance, "结合本省实际", "制定本规则"⟩
theorem rule_12b985e4e692_1 (e : Evidence) :
    review check_12b985e4e692_1 e = .recorded ↔ e.scope check_12b985e4e692_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_12b985e4e692_1 e = .yes ∧ e.record check_12b985e4e692_1.action = .yes ∧
      e.follows check_12b985e4e692_1.basis check_12b985e4e692_1.action = .yes :=
  recorded_iff check_12b985e4e692_1 e
example : tests check_12b985e4e692_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第一条（节选）　根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_b231509666f4_1 : Rule :=
  ⟨"根据《中华人民共和国促进科技成果转化法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_b231509666f4_1 (e : Evidence) :
    review check_b231509666f4_1 e = .recorded ↔ e.scope check_b231509666f4_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b231509666f4_1 e = .yes ∧ e.record check_b231509666f4_1.action = .yes ∧
      e.follows check_b231509666f4_1.basis check_b231509666f4_1.action = .yes :=
  recorded_iff check_b231509666f4_1 e
example : tests check_b231509666f4_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第一条（节选）　根据《中华人民共和国义务教育法》的规定，结合我省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8ea3a0226edc_1 : Rule :=
  ⟨"根据《中华人民共和国义务教育法》的规定，", .circumstance, "结合我省实际", "制定本办法"⟩
theorem rule_8ea3a0226edc_1 (e : Evidence) :
    review check_8ea3a0226edc_1 e = .recorded ↔ e.scope check_8ea3a0226edc_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8ea3a0226edc_1 e = .yes ∧ e.record check_8ea3a0226edc_1.action = .yes ∧
      e.follows check_8ea3a0226edc_1.basis check_8ea3a0226edc_1.action = .yes :=
  recorded_iff check_8ea3a0226edc_1 e
example : tests check_8ea3a0226edc_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第一条（节选）　根据《中华人民共和国城市居民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_2a0cb65e55dd_1 : Rule :=
  ⟨"根据《中华人民共和国城市居民委员会组织法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_2a0cb65e55dd_1 (e : Evidence) :
    review check_2a0cb65e55dd_1 e = .recorded ↔ e.scope check_2a0cb65e55dd_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_2a0cb65e55dd_1 e = .yes ∧ e.record check_2a0cb65e55dd_1.action = .yes ∧
      e.follows check_2a0cb65e55dd_1.basis check_2a0cb65e55dd_1.action = .yes :=
  recorded_iff check_2a0cb65e55dd_1 e
example : tests check_2a0cb65e55dd_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第一条（节选）　根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》的规定，结合我省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0bada2df6129_1 : Rule :=
  ⟨"根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》的规定，", .circumstance, "结合我省实际", "制定本办法"⟩
theorem rule_0bada2df6129_1 (e : Evidence) :
    review check_0bada2df6129_1 e = .recorded ↔ e.scope check_0bada2df6129_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0bada2df6129_1 e = .yes ∧ e.record check_0bada2df6129_1.action = .yes ∧
      e.follows check_0bada2df6129_1.basis check_0bada2df6129_1.action = .yes :=
  recorded_iff check_0bada2df6129_1 e
example : tests check_0bada2df6129_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第一条（节选）　根据《中华人民共和国村民委员会组织法》等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_1363eea8ec3d_1 : Rule :=
  ⟨"根据《中华人民共和国村民委员会组织法》等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_1363eea8ec3d_1 (e : Evidence) :
    review check_1363eea8ec3d_1 e = .recorded ↔ e.scope check_1363eea8ec3d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1363eea8ec3d_1 e = .yes ∧ e.record check_1363eea8ec3d_1.action = .yes ∧
      e.follows check_1363eea8ec3d_1.basis check_1363eea8ec3d_1.action = .yes :=
  recorded_iff check_1363eea8ec3d_1 e
example : tests check_1363eea8ec3d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第一条（节选）　根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》，结合我省实际,制定本规定。
地方制定条款中的本地实际
-/
def check_7db03e26753f_1 : Rule :=
  ⟨"根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》，", .circumstance, "结合我省实际", "制定本规定"⟩
theorem rule_7db03e26753f_1 (e : Evidence) :
    review check_7db03e26753f_1 e = .recorded ↔ e.scope check_7db03e26753f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7db03e26753f_1 e = .yes ∧ e.record check_7db03e26753f_1.action = .yes ∧
      e.follows check_7db03e26753f_1.basis check_7db03e26753f_1.action = .yes :=
  recorded_iff check_7db03e26753f_1 e
example : tests check_7db03e26753f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第一条（节选）　根据《中华人民共和国水法》及有关法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0c3c655e3f95_1 : Rule :=
  ⟨"根据《中华人民共和国水法》及有关法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_0c3c655e3f95_1 (e : Evidence) :
    review check_0c3c655e3f95_1 e = .recorded ↔ e.scope check_0c3c655e3f95_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c3c655e3f95_1 e = .yes ∧ e.record check_0c3c655e3f95_1.action = .yes ∧
      e.follows check_0c3c655e3f95_1.basis check_0c3c655e3f95_1.action = .yes :=
  recorded_iff check_0c3c655e3f95_1 e
example : tests check_0c3c655e3f95_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第一条（节选）　为了实施《中华人民共和国野生动物保护法》，保护野生动物，维护生物多样性和生态平衡，促进人与自然和谐共生，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_32cd9c7b7453_1 : Rule :=
  ⟨"为了实施《中华人民共和国野生动物保护法》，保护野生动物，维护生物多样性和生态平衡，促进人与自然和谐共生，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_32cd9c7b7453_1 (e : Evidence) :
    review check_32cd9c7b7453_1 e = .recorded ↔ e.scope check_32cd9c7b7453_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_32cd9c7b7453_1 e = .yes ∧ e.record check_32cd9c7b7453_1.action = .yes ∧
      e.follows check_32cd9c7b7453_1.basis check_32cd9c7b7453_1.action = .yes :=
  recorded_iff check_32cd9c7b7453_1 e
example : tests check_32cd9c7b7453_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第一条（节选）　根据《中华人民共和国烟草专卖法》《中华人民共和国烟草专卖法实施条例》等法律、行政法规，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_a0dd52356138_1 : Rule :=
  ⟨"根据《中华人民共和国烟草专卖法》《中华人民共和国烟草专卖法实施条例》等法律、行政法规，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_a0dd52356138_1 (e : Evidence) :
    review check_a0dd52356138_1 e = .recorded ↔ e.scope check_a0dd52356138_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a0dd52356138_1 e = .yes ∧ e.record check_a0dd52356138_1.action = .yes ∧
      e.follows check_a0dd52356138_1.basis check_a0dd52356138_1.action = .yes :=
  recorded_iff check_a0dd52356138_1 e
example : tests check_a0dd52356138_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第一条（节选）　根据《中华人民共和国精神卫生法》和有关法律法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_306315bf40c7_1 : Rule :=
  ⟨"根据《中华人民共和国精神卫生法》和有关法律法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_306315bf40c7_1 (e : Evidence) :
    review check_306315bf40c7_1 e = .recorded ↔ e.scope check_306315bf40c7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_306315bf40c7_1 e = .yes ∧ e.record check_306315bf40c7_1.action = .yes ∧
      e.follows check_306315bf40c7_1.basis check_306315bf40c7_1.action = .yes :=
  recorded_iff check_306315bf40c7_1 e
example : tests check_306315bf40c7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163052aaefd3d39
原文节选
第一条（节选）　根据《中华人民共和国立法法》《中华人民共和国行政处罚法》规定，结合本省实际，制定本规定。
地方制定条款中的本地实际
-/
def check_c8978a3b73ff_1 : Rule :=
  ⟨"根据《中华人民共和国立法法》《中华人民共和国行政处罚法》规定，", .circumstance, "结合本省实际", "制定本规定"⟩
theorem rule_c8978a3b73ff_1 (e : Evidence) :
    review check_c8978a3b73ff_1 e = .recorded ↔ e.scope check_c8978a3b73ff_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c8978a3b73ff_1 e = .yes ∧ e.record check_c8978a3b73ff_1.action = .yes ∧
      e.follows check_c8978a3b73ff_1.basis check_c8978a3b73ff_1.action = .yes :=
  recorded_iff check_c8978a3b73ff_1 e
example : tests check_c8978a3b73ff_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_6f8d478bc6cb_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会的可持续发展，根据《中华人民共和国防震减灾法》等有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_6f8d478bc6cb_1 (e : Evidence) :
    review check_6f8d478bc6cb_1 e = .recorded ↔ e.scope check_6f8d478bc6cb_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6f8d478bc6cb_1 e = .yes ∧ e.record check_6f8d478bc6cb_1.action = .yes ∧
      e.follows check_6f8d478bc6cb_1.basis check_6f8d478bc6cb_1.action = .yes :=
  recorded_iff check_6f8d478bc6cb_1 e
example : tests check_6f8d478bc6cb_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
