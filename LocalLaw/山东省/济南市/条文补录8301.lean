import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第一条（节选）　为了维护残疾人的合法权益，促进残疾人事业全面发展，保障残疾人平等地充分参与社会生活，共享经济社会发展成果，根据《中华人民共和国残疾人保障法》《山东省实施〈中华人民共和国残疾人保障法〉办法》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_1f90cda263ef_1 : Rule :=
  ⟨"维护残疾人的合法权益，促进残疾人事业全面发展，保障残疾人平等地充分参与社会生活，共享经济社会发展成果", ["中华人民共和国残疾人保障法", "山东省实施〈中华人民共和国残疾人保障法〉办法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_1f90cda263ef_1 (e : Point → Fact) :
    review check_1f90cda263ef_1 e = .consistent ↔
    e (.aim check_1f90cda263ef_1.purpose) = .yes ∧ e (.localFacts check_1f90cda263ef_1.locality) = .yes ∧
    (∀ s ∈ check_1f90cda263ef_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1f90cda263ef_1.general, e (.general s) = .yes) :=
  consistent_iff check_1f90cda263ef_1 e
example : tests check_1f90cda263ef_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第一条（节选）　为了加强名泉保护，维护完整的泉水生态系统，突出泉城特色和历史文化名城风貌，促进经济社会可持续发展，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c423a8a4710f_1 : Rule :=
  ⟨"加强名泉保护，维护完整的泉水生态系统，突出泉城特色和历史文化名城风貌，促进经济社会可持续发展", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_c423a8a4710f_1 (e : Point → Fact) :
    review check_c423a8a4710f_1 e = .consistent ↔
    e (.aim check_c423a8a4710f_1.purpose) = .yes ∧ e (.localFacts check_c423a8a4710f_1.locality) = .yes ∧
    (∀ s ∈ check_c423a8a4710f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c423a8a4710f_1.general, e (.general s) = .yes) :=
  consistent_iff check_c423a8a4710f_1 e
example : tests check_c423a8a4710f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第一条（节选）　为了加强山体保护，涵养泉水生态环境，彰显泉城特色，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国土地管理法》、《中华人民共和国环境保护法》、《中华人民共和国城乡规划法》、《山东省地质环境保护条例》等法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_f1add642c296_1 : Rule :=
  ⟨"加强山体保护，涵养泉水生态环境，彰显泉城特色，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国土地管理法", "中华人民共和国环境保护法", "中华人民共和国城乡规划法", "山东省地质环境保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f1add642c296_1 (e : Point → Fact) :
    review check_f1add642c296_1 e = .consistent ↔
    e (.aim check_f1add642c296_1.purpose) = .yes ∧ e (.localFacts check_f1add642c296_1.locality) = .yes ∧
    (∀ s ∈ check_f1add642c296_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f1add642c296_1.general, e (.general s) = .yes) :=
  consistent_iff check_f1add642c296_1 e
example : tests check_f1add642c296_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第一条（节选）　为规范房屋登记行为，维护房屋交易安全，保障房屋权利人的合法权益，根据《中华人民共和国物权法》、《中华人民共和国城市房地产管理法》、《中华人民共和国担保法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_94a182d77e32_1 : Rule :=
  ⟨"规范房屋登记行为，维护房屋交易安全，保障房屋权利人的合法权益", ["中华人民共和国物权法", "中华人民共和国城市房地产管理法", "中华人民共和国担保法"], some "等法律法规", "结合本市实际"⟩
theorem rule_94a182d77e32_1 (e : Point → Fact) :
    review check_94a182d77e32_1 e = .consistent ↔
    e (.aim check_94a182d77e32_1.purpose) = .yes ∧ e (.localFacts check_94a182d77e32_1.locality) = .yes ∧
    (∀ s ∈ check_94a182d77e32_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_94a182d77e32_1.general, e (.general s) = .yes) :=
  consistent_iff check_94a182d77e32_1 e
example : tests check_94a182d77e32_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，促进文明典范城市建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d8558067ceb3_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，促进文明典范城市建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d8558067ceb3_1 (e : Point → Fact) :
    review check_d8558067ceb3_1 e = .consistent ↔
    e (.aim check_d8558067ceb3_1.purpose) = .yes ∧ e (.localFacts check_d8558067ceb3_1.locality) = .yes ∧
    (∀ s ∈ check_d8558067ceb3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d8558067ceb3_1.general, e (.general s) = .yes) :=
  consistent_iff check_d8558067ceb3_1 e
example : tests check_d8558067ceb3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，传承和弘扬中华优秀传统文化，提高公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4a785150e67e_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，传承和弘扬中华优秀传统文化，提高公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4a785150e67e_1 (e : Point → Fact) :
    review check_4a785150e67e_1 e = .consistent ↔
    e (.aim check_4a785150e67e_1.purpose) = .yes ∧ e (.localFacts check_4a785150e67e_1.locality) = .yes ∧
    (∀ s ∈ check_4a785150e67e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a785150e67e_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a785150e67e_1 e
example : tests check_4a785150e67e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第一条（节选）　为了加强文物保护，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》和其他有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_6c4074b13540_1 : Rule :=
  ⟨"加强文物保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "和其他有关法律、法规", "结合本市实际"⟩
theorem rule_6c4074b13540_1 (e : Point → Fact) :
    review check_6c4074b13540_1 e = .consistent ↔
    e (.aim check_6c4074b13540_1.purpose) = .yes ∧ e (.localFacts check_6c4074b13540_1.locality) = .yes ∧
    (∀ s ∈ check_6c4074b13540_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c4074b13540_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c4074b13540_1 e
example : tests check_6c4074b13540_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第一条（节选）　为了加强档案管理，有效地收集、保护和利用档案，为国民经济和社会发展服务，根据《中华人民共和国档案法》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_ccc88742b8a6_1 : Rule :=
  ⟨"加强档案管理，有效地收集、保护和利用档案，为国民经济和社会发展服务", ["中华人民共和国档案法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_ccc88742b8a6_1 (e : Point → Fact) :
    review check_ccc88742b8a6_1 e = .consistent ↔
    e (.aim check_ccc88742b8a6_1.purpose) = .yes ∧ e (.localFacts check_ccc88742b8a6_1.locality) = .yes ∧
    (∀ s ∈ check_ccc88742b8a6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ccc88742b8a6_1.general, e (.general s) = .yes) :=
  consistent_iff check_ccc88742b8a6_1 e
example : tests check_ccc88742b8a6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第一条（节选）　为了加速科学技术进步，发挥科学技术是第一生产力的作用，促进经济建设和社会发展，根据《中华人民共和国科学技术进步法》和《山东省科学技术进步条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a73b39daba73_1 : Rule :=
  ⟨"加速科学技术进步，发挥科学技术是第一生产力的作用，促进经济建设和社会发展", ["中华人民共和国科学技术进步法", "山东省科学技术进步条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_a73b39daba73_1 (e : Point → Fact) :
    review check_a73b39daba73_1 e = .consistent ↔
    e (.aim check_a73b39daba73_1.purpose) = .yes ∧ e (.localFacts check_a73b39daba73_1.locality) = .yes ∧
    (∀ s ∈ check_a73b39daba73_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a73b39daba73_1.general, e (.general s) = .yes) :=
  consistent_iff check_a73b39daba73_1 e
example : tests check_a73b39daba73_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第一条（节选）　为规范职业技能鉴定行为，促进劳动者职业技能水平的提高，根据《中华人民共和国劳动法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_55e8a2cee520_1 : Rule :=
  ⟨"规范职业技能鉴定行为，促进劳动者职业技能水平的提高", ["中华人民共和国劳动法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_55e8a2cee520_1 (e : Point → Fact) :
    review check_55e8a2cee520_1 e = .consistent ↔
    e (.aim check_55e8a2cee520_1.purpose) = .yes ∧ e (.localFacts check_55e8a2cee520_1.locality) = .yes ∧
    (∀ s ∈ check_55e8a2cee520_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_55e8a2cee520_1.general, e (.general s) = .yes) :=
  consistent_iff check_55e8a2cee520_1 e
example : tests check_55e8a2cee520_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第一条（节选）　为了推进节水型社会和生态文明建设，彰显泉城特色，促进经济社会可持续发展，根据《中华人民共和国水法》《山东省水资源条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_284707f7a9b2_1 : Rule :=
  ⟨"推进节水型社会和生态文明建设，彰显泉城特色，促进经济社会可持续发展", ["中华人民共和国水法", "山东省水资源条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_284707f7a9b2_1 (e : Point → Fact) :
    review check_284707f7a9b2_1 e = .consistent ↔
    e (.aim check_284707f7a9b2_1.purpose) = .yes ∧ e (.localFacts check_284707f7a9b2_1.locality) = .yes ∧
    (∀ s ∈ check_284707f7a9b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_284707f7a9b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_284707f7a9b2_1 e
example : tests check_284707f7a9b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第一条（节选）　为加强行政村档案的管理，有效地为农村社会主义物质文明和精神文明建设服务，根据《中华人民共和国档案法》和有关法律、法规的规定，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_3e43724c290b_1 : Rule :=
  ⟨"加强行政村档案的管理，有效地为农村社会主义物质文明和精神文明建设服务", ["中华人民共和国档案法"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3e43724c290b_1 (e : Point → Fact) :
    review check_3e43724c290b_1 e = .consistent ↔
    e (.aim check_3e43724c290b_1.purpose) = .yes ∧ e (.localFacts check_3e43724c290b_1.locality) = .yes ∧
    (∀ s ∈ check_3e43724c290b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3e43724c290b_1.general, e (.general s) = .yes) :=
  consistent_iff check_3e43724c290b_1 e
example : tests check_3e43724c290b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第一条（节选）　为了促进和保障济南高新技术产业开发区的可持续发展，规范高新区管理，为高新区企业创业、创新提供良好的法治环境和优质、高效的服务，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_83f3af86cb9d_1 : Rule :=
  ⟨"促进和保障济南高新技术产业开发区的可持续发展，规范高新区管理，为高新区企业创业、创新提供良好的法治环境和优质、高效的服务", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_83f3af86cb9d_1 (e : Point → Fact) :
    review check_83f3af86cb9d_1 e = .consistent ↔
    e (.aim check_83f3af86cb9d_1.purpose) = .yes ∧ e (.localFacts check_83f3af86cb9d_1.locality) = .yes ∧
    (∀ s ∈ check_83f3af86cb9d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_83f3af86cb9d_1.general, e (.general s) = .yes) :=
  consistent_iff check_83f3af86cb9d_1 e
example : tests check_83f3af86cb9d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
