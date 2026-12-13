import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第一条（节选）　为了科学规划和保护中小学校用地，促进教育事业优先发展，根据《中华人民共和国教育法》《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_88fd3e1c00e3_1 : Rule :=
  ⟨"科学规划和保护中小学校用地，促进教育事业优先发展", ["中华人民共和国教育法", "中华人民共和国土地管理法", "中华人民共和国城乡规划法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_88fd3e1c00e3_1 (e : Point → Fact) :
    review check_88fd3e1c00e3_1 e = .consistent ↔
    e (.aim check_88fd3e1c00e3_1.purpose) = .yes ∧ e (.localFacts check_88fd3e1c00e3_1.locality) = .yes ∧
    (∀ s ∈ check_88fd3e1c00e3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88fd3e1c00e3_1.general, e (.general s) = .yes) :=
  consistent_iff check_88fd3e1c00e3_1 e
example : tests check_88fd3e1c00e3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第一条（节选）　为加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护市容环境和社会公共秩序，建设文明和谐城市，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fe3a14d16910_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护市容环境和社会公共秩序，建设文明和谐城市", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_fe3a14d16910_1 (e : Point → Fact) :
    review check_fe3a14d16910_1 e = .consistent ↔
    e (.aim check_fe3a14d16910_1.purpose) = .yes ∧ e (.localFacts check_fe3a14d16910_1.locality) = .yes ∧
    (∀ s ∈ check_fe3a14d16910_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe3a14d16910_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe3a14d16910_1 e
example : tests check_fe3a14d16910_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第一条（节选）　为了加强历史文化名城保护，保持和延续城市传统格局和历史风貌，弘扬优秀历史文化，根据《中华人民共和国城乡规划法》和《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_826390397154_1 : Rule :=
  ⟨"加强历史文化名城保护，保持和延续城市传统格局和历史风貌，弘扬优秀历史文化", ["中华人民共和国城乡规划法", "中华人民共和国文物保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_826390397154_1 (e : Point → Fact) :
    review check_826390397154_1 e = .consistent ↔
    e (.aim check_826390397154_1.purpose) = .yes ∧ e (.localFacts check_826390397154_1.locality) = .yes ∧
    (∀ s ∈ check_826390397154_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_826390397154_1.general, e (.general s) = .yes) :=
  consistent_iff check_826390397154_1 e
example : tests check_826390397154_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第一条（节选）　为了促进城乡容貌和环境卫生事业建设和发展，创建和维护整洁、优美、文明的城乡环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3dc8d3147aba_1 : Rule :=
  ⟨"促进城乡容貌和环境卫生事业建设和发展，创建和维护整洁、优美、文明的城乡环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3dc8d3147aba_1 (e : Point → Fact) :
    review check_3dc8d3147aba_1 e = .consistent ↔
    e (.aim check_3dc8d3147aba_1.purpose) = .yes ∧ e (.localFacts check_3dc8d3147aba_1.locality) = .yes ∧
    (∀ s ∈ check_3dc8d3147aba_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3dc8d3147aba_1.general, e (.general s) = .yes) :=
  consistent_iff check_3dc8d3147aba_1 e
example : tests check_3dc8d3147aba_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第一条（节选）　为了加强城市环卫作业人员安全保障，根据《中华人民共和国劳动法》、《中华人民共和国道路交通安全法》、《中华人民共和国安全生产法》等法律，结合我市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9f4c47e96ee3_1 : Rule :=
  ⟨"加强城市环卫作业人员安全保障", ["中华人民共和国劳动法", "中华人民共和国道路交通安全法", "中华人民共和国安全生产法"], some "等法律", "结合我市实际"⟩
theorem rule_9f4c47e96ee3_1 (e : Point → Fact) :
    review check_9f4c47e96ee3_1 e = .consistent ↔
    e (.aim check_9f4c47e96ee3_1.purpose) = .yes ∧ e (.localFacts check_9f4c47e96ee3_1.locality) = .yes ∧
    (∀ s ∈ check_9f4c47e96ee3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9f4c47e96ee3_1.general, e (.general s) = .yes) :=
  consistent_iff check_9f4c47e96ee3_1 e
example : tests check_9f4c47e96ee3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，创建生态园林城市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_89070957948b_1 : Rule :=
  ⟨"促进城市绿化事业的发展，保护和改善城市生态环境，创建生态园林城市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_89070957948b_1 (e : Point → Fact) :
    review check_89070957948b_1 e = .consistent ↔
    e (.aim check_89070957948b_1.purpose) = .yes ∧ e (.localFacts check_89070957948b_1.locality) = .yes ∧
    (∀ s ∈ check_89070957948b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_89070957948b_1.general, e (.general s) = .yes) :=
  consistent_iff check_89070957948b_1 e
example : tests check_89070957948b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第一条（节选）　为了促进学生增强体质、健全人格、锤炼意志、涵养品德，保障学生健康成长，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国教育法》、《学校体育工作条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a8eb9c3d8121_1 : Rule :=
  ⟨"促进学生增强体质、健全人格、锤炼意志、涵养品德，保障学生健康成长，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国教育法", "学校体育工作条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_a8eb9c3d8121_1 (e : Point → Fact) :
    review check_a8eb9c3d8121_1 e = .consistent ↔
    e (.aim check_a8eb9c3d8121_1.purpose) = .yes ∧ e (.localFacts check_a8eb9c3d8121_1.locality) = .yes ∧
    (∀ s ∈ check_a8eb9c3d8121_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a8eb9c3d8121_1.general, e (.general s) = .yes) :=
  consistent_iff check_a8eb9c3d8121_1 e
example : tests check_a8eb9c3d8121_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第一条（节选）　为推进居家养老服务设施建设，打造居家养老服务平台，提高居家养老服务工作水平，根据《中华人民共和国老年人权益保障法》等相关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4e8c88a4fc02_1 : Rule :=
  ⟨"推进居家养老服务设施建设，打造居家养老服务平台，提高居家养老服务工作水平", ["中华人民共和国老年人权益保障法"], some "等相关法律法规", "结合本市实际"⟩
theorem rule_4e8c88a4fc02_1 (e : Point → Fact) :
    review check_4e8c88a4fc02_1 e = .consistent ↔
    e (.aim check_4e8c88a4fc02_1.purpose) = .yes ∧ e (.localFacts check_4e8c88a4fc02_1.locality) = .yes ∧
    (∀ s ∈ check_4e8c88a4fc02_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4e8c88a4fc02_1.general, e (.general s) = .yes) :=
  consistent_iff check_4e8c88a4fc02_1 e
example : tests check_4e8c88a4fc02_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，引导和规范文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0f638236db51_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0f638236db51_1 (e : Point → Fact) :
    review check_0f638236db51_1 e = .consistent ↔
    e (.aim check_0f638236db51_1.purpose) = .yes ∧ e (.localFacts check_0f638236db51_1.locality) = .yes ∧
    (∀ s ∈ check_0f638236db51_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0f638236db51_1.general, e (.general s) = .yes) :=
  consistent_iff check_0f638236db51_1 e
example : tests check_0f638236db51_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第一条（节选）　为了加强对档案的管理，有效地保护和利用档案，促进档案事业的发展，根据《中华人民共和国档案法》、《中华人民共和国档案法实施办法》和《黑龙江省档案管理条例》等有关法律、法规，结合我市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0dff670eab84_1 : Rule :=
  ⟨"加强对档案的管理，有效地保护和利用档案，促进档案事业的发展", ["中华人民共和国档案法", "中华人民共和国档案法实施办法", "黑龙江省档案管理条例"], some "等有关法律、法规", "结合我市实际"⟩
theorem rule_0dff670eab84_1 (e : Point → Fact) :
    review check_0dff670eab84_1 e = .consistent ↔
    e (.aim check_0dff670eab84_1.purpose) = .yes ∧ e (.localFacts check_0dff670eab84_1.locality) = .yes ∧
    (∀ s ∈ check_0dff670eab84_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0dff670eab84_1.general, e (.general s) = .yes) :=
  consistent_iff check_0dff670eab84_1 e
example : tests check_0dff670eab84_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第一条（节选）　为了防控违法建设，加强违法建设查处工作，保障城乡规划的实施，改善城乡容貌和人居环境，根据《中华人民共和国城乡规划法》《黑龙江省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_348b32b5451e_1 : Rule :=
  ⟨"防控违法建设，加强违法建设查处工作，保障城乡规划的实施，改善城乡容貌和人居环境", ["中华人民共和国城乡规划法", "黑龙江省城乡规划条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_348b32b5451e_1 (e : Point → Fact) :
    review check_348b32b5451e_1 e = .consistent ↔
    e (.aim check_348b32b5451e_1.purpose) = .yes ∧ e (.localFacts check_348b32b5451e_1.locality) = .yes ∧
    (∀ s ∈ check_348b32b5451e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_348b32b5451e_1.general, e (.general s) = .yes) :=
  consistent_iff check_348b32b5451e_1 e
example : tests check_348b32b5451e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第一条（节选）　为了更好地服务和融入国家发展战略，打造国家向北开放的门户枢纽、东北亚区域合作的国际化中心城市、对接国内国际双循环的中心节点，以高水平开放推动经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d11c90ac11e8_1 : Rule :=
  ⟨"更好地服务和融入国家发展战略，打造国家向北开放的门户枢纽、东北亚区域合作的国际化中心城市、对接国内国际双循环的中心节点，以高水平开放推动经济社会高质量发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_d11c90ac11e8_1 (e : Point → Fact) :
    review check_d11c90ac11e8_1 e = .consistent ↔
    e (.aim check_d11c90ac11e8_1.purpose) = .yes ∧ e (.localFacts check_d11c90ac11e8_1.locality) = .yes ∧
    (∀ s ∈ check_d11c90ac11e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d11c90ac11e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_d11c90ac11e8_1 e
example : tests check_d11c90ac11e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
