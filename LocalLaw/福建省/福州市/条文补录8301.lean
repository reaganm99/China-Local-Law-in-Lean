import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第一条（节选）　为了履行地方人民代表大会常务委员会任免国家机关工作人员职权，规范任免国家机关工作人员工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国监察法》等有关法律的规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_06b594e3f5ab_1 : Rule :=
  ⟨"履行地方人民代表大会常务委员会任免国家机关工作人员职权，规范任免国家机关工作人员工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国各级人民代表大会常务委员会监督法", "中华人民共和国监察法"], some "等有关法律的规定", "结合本市实际情况"⟩
theorem rule_06b594e3f5ab_1 (e : Point → Fact) :
    review check_06b594e3f5ab_1 e = .consistent ↔
    e (.aim check_06b594e3f5ab_1.purpose) = .yes ∧ e (.localFacts check_06b594e3f5ab_1.locality) = .yes ∧
    (∀ s ∈ check_06b594e3f5ab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_06b594e3f5ab_1.general, e (.general s) = .yes) :=
  consistent_iff check_06b594e3f5ab_1 e
example : tests check_06b594e3f5ab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第一条（节选）　为了促进我市农业技术推广，根据《中华人民共和国农业技术推广法》，结合本市实际情况，制定本规定。
制定目的与具名依据核对
-/
def check_10ebe3a58610_1 : Rule :=
  ⟨"促进我市农业技术推广", ["中华人民共和国农业技术推广法"], none, "结合本市实际情况"⟩
theorem rule_10ebe3a58610_1 (e : Point → Fact) :
    review check_10ebe3a58610_1 e = .consistent ↔
    e (.aim check_10ebe3a58610_1.purpose) = .yes ∧ e (.localFacts check_10ebe3a58610_1.locality) = .yes ∧
    (∀ s ∈ check_10ebe3a58610_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10ebe3a58610_1.general, e (.general s) = .yes) :=
  consistent_iff check_10ebe3a58610_1 e
example : tests check_10ebe3a58610_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第一条（节选）　为了规范养犬行为和养犬管理，保障公民身体健康和人身安全，保持城市环境清洁卫生，维护社会公共秩序，促进城市文明和社会和谐，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a9d12d9a9870_1 : Rule :=
  ⟨"规范养犬行为和养犬管理，保障公民身体健康和人身安全，保持城市环境清洁卫生，维护社会公共秩序，促进城市文明和社会和谐", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a9d12d9a9870_1 (e : Point → Fact) :
    review check_a9d12d9a9870_1 e = .consistent ↔
    e (.aim check_a9d12d9a9870_1.purpose) = .yes ∧ e (.localFacts check_a9d12d9a9870_1.locality) = .yes ∧
    (∀ s ∈ check_a9d12d9a9870_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a9d12d9a9870_1.general, e (.general s) = .yes) :=
  consistent_iff check_a9d12d9a9870_1 e
example : tests check_a9d12d9a9870_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第一条（节选）　为加强城市排水设施建设与管理，保证排水设施正常运行，加速城市排水事业的发展，改善城市环境，适应社会经济发展和人民生活需要，根据有关法律、法规，结合我市实际，制定本办法。
制定目的与概括依据核对
-/
def check_148c18c0bd02_1 : Rule :=
  ⟨"加强城市排水设施建设与管理，保证排水设施正常运行，加速城市排水事业的发展，改善城市环境，适应社会经济发展和人民生活需要", [], some "有关法律、法规", "结合我市实际"⟩
theorem rule_148c18c0bd02_1 (e : Point → Fact) :
    review check_148c18c0bd02_1 e = .consistent ↔
    e (.aim check_148c18c0bd02_1.purpose) = .yes ∧ e (.localFacts check_148c18c0bd02_1.locality) = .yes ∧
    (∀ s ∈ check_148c18c0bd02_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_148c18c0bd02_1.general, e (.general s) = .yes) :=
  consistent_iff check_148c18c0bd02_1 e
example : tests check_148c18c0bd02_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第一条（节选）　为了加强户外广告管理，规范户外广告设置行为，维护市容环境和公共安全，根据《中华人民共和国广告法》《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_b3f0046e0a4e_1 : Rule :=
  ⟨"加强户外广告管理，规范户外广告设置行为，维护市容环境和公共安全", ["中华人民共和国广告法", "中华人民共和国城乡规划法", "城市市容和环境卫生管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_b3f0046e0a4e_1 (e : Point → Fact) :
    review check_b3f0046e0a4e_1 e = .consistent ↔
    e (.aim check_b3f0046e0a4e_1.purpose) = .yes ∧ e (.localFacts check_b3f0046e0a4e_1.locality) = .yes ∧
    (∀ s ∈ check_b3f0046e0a4e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b3f0046e0a4e_1.general, e (.general s) = .yes) :=
  consistent_iff check_b3f0046e0a4e_1 e
example : tests check_b3f0046e0a4e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第一条（节选）　为了引导和规范文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度，促进全社会向上向善，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f90cb62a7e56_1 : Rule :=
  ⟨"引导和规范文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度，促进全社会向上向善", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f90cb62a7e56_1 (e : Point → Fact) :
    review check_f90cb62a7e56_1 e = .consistent ↔
    e (.aim check_f90cb62a7e56_1.purpose) = .yes ∧ e (.localFacts check_f90cb62a7e56_1.locality) = .yes ∧
    (∀ s ∈ check_f90cb62a7e56_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f90cb62a7e56_1.general, e (.general s) = .yes) :=
  consistent_iff check_f90cb62a7e56_1 e
example : tests check_f90cb62a7e56_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第一条（节选）　为加强燃气管理，安全、合理地利用燃气，维护用户和经营者的合法权益，促进燃气事业健康发展，根据国家有关法律、法规，结合本市实际情况，制定本办法。
制定目的与概括依据核对
-/
def check_101afdfa5aa6_1 : Rule :=
  ⟨"加强燃气管理，安全、合理地利用燃气，维护用户和经营者的合法权益，促进燃气事业健康发展", [], some "国家有关法律、法规", "结合本市实际情况"⟩
theorem rule_101afdfa5aa6_1 (e : Point → Fact) :
    review check_101afdfa5aa6_1 e = .consistent ↔
    e (.aim check_101afdfa5aa6_1.purpose) = .yes ∧ e (.localFacts check_101afdfa5aa6_1.locality) = .yes ∧
    (∀ s ∈ check_101afdfa5aa6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_101afdfa5aa6_1.general, e (.general s) = .yes) :=
  consistent_iff check_101afdfa5aa6_1 e
example : tests check_101afdfa5aa6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第一条（节选）　为了改善城市生态环境，美化城市景观，提高城市防灾抗灾能力，根据《中华人民共和国森林法》等有关法律、法规，结合本市的实际情况，制定本规定。
制定目的与混合依据核对
-/
def check_f7de1b83eb1d_1 : Rule :=
  ⟨"改善城市生态环境，美化城市景观，提高城市防灾抗灾能力", ["中华人民共和国森林法"], some "等有关法律、法规", "结合本市的实际情况"⟩
theorem rule_f7de1b83eb1d_1 (e : Point → Fact) :
    review check_f7de1b83eb1d_1 e = .consistent ↔
    e (.aim check_f7de1b83eb1d_1.purpose) = .yes ∧ e (.localFacts check_f7de1b83eb1d_1.locality) = .yes ∧
    (∀ s ∈ check_f7de1b83eb1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f7de1b83eb1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_f7de1b83eb1d_1 e
example : tests check_f7de1b83eb1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第一条（节选）　为了加强蔬菜基地的建设、保护和管理，稳定蔬菜生产和市场供应，根据《中华人民共和国土地管理法》、《中华人民共和国城市规划法》和《福建省基本农田保护条例》等法律、法规，结合本市的实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_32a5609c54be_1 : Rule :=
  ⟨"加强蔬菜基地的建设、保护和管理，稳定蔬菜生产和市场供应", ["中华人民共和国土地管理法", "中华人民共和国城市规划法", "福建省基本农田保护条例"], some "等法律、法规", "结合本市的实际情况"⟩
theorem rule_32a5609c54be_1 (e : Point → Fact) :
    review check_32a5609c54be_1 e = .consistent ↔
    e (.aim check_32a5609c54be_1.purpose) = .yes ∧ e (.localFacts check_32a5609c54be_1.locality) = .yes ∧
    (∀ s ∈ check_32a5609c54be_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32a5609c54be_1.general, e (.general s) = .yes) :=
  consistent_iff check_32a5609c54be_1 e
example : tests check_32a5609c54be_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第一条（节选）　为了预防和查处窃电行为，维护供用电秩序，保护电网安全运行，保障供电企业和用户的合法权益，根据《中华人民共和国电力法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3bb53ac0bd19_1 : Rule :=
  ⟨"预防和查处窃电行为，维护供用电秩序，保护电网安全运行，保障供电企业和用户的合法权益", ["中华人民共和国电力法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_3bb53ac0bd19_1 (e : Point → Fact) :
    review check_3bb53ac0bd19_1 e = .consistent ↔
    e (.aim check_3bb53ac0bd19_1.purpose) = .yes ∧ e (.localFacts check_3bb53ac0bd19_1.locality) = .yes ∧
    (∀ s ∈ check_3bb53ac0bd19_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3bb53ac0bd19_1.general, e (.general s) = .yes) :=
  consistent_iff check_3bb53ac0bd19_1 e
example : tests check_3bb53ac0bd19_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
