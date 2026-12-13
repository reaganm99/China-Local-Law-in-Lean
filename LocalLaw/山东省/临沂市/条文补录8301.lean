import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第一条（节选）　为了加快推进临沂商城国际化，打造具有全球辐射力的国际商品集散中心和国际物流枢纽中心，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_83876447cc30_1 : Rule :=
  ⟨"加快推进临沂商城国际化，打造具有全球辐射力的国际商品集散中心和国际物流枢纽中心", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_83876447cc30_1 (e : Point → Fact) :
    review check_83876447cc30_1 e = .consistent ↔
    e (.aim check_83876447cc30_1.purpose) = .yes ∧ e (.localFacts check_83876447cc30_1.locality) = .yes ∧
    (∀ s ∈ check_83876447cc30_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_83876447cc30_1.general, e (.general s) = .yes) :=
  consistent_iff check_83876447cc30_1 e
example : tests check_83876447cc30_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第一条（节选）　为了加强12345政务服务便民热线的建设和管理，规范诉求办理活动，提升政务服务和社会治理水平，践行和弘扬沂蒙精神，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_40881c0ebe39_1 : Rule :=
  ⟨"加强12345政务服务便民热线的建设和管理，规范诉求办理活动，提升政务服务和社会治理水平，践行和弘扬沂蒙精神", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_40881c0ebe39_1 (e : Point → Fact) :
    review check_40881c0ebe39_1 e = .consistent ↔
    e (.aim check_40881c0ebe39_1.purpose) = .yes ∧ e (.localFacts check_40881c0ebe39_1.locality) = .yes ∧
    (∀ s ∈ check_40881c0ebe39_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_40881c0ebe39_1.general, e (.general s) = .yes) :=
  consistent_iff check_40881c0ebe39_1 e
example : tests check_40881c0ebe39_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第一条（节选）　为了加强供热管理，规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业健康和谐发展，根据《山东省供热条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_48a761f06ac4_1 : Rule :=
  ⟨"加强供热管理，规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业健康和谐发展", ["山东省供热条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_48a761f06ac4_1 (e : Point → Fact) :
    review check_48a761f06ac4_1 e = .consistent ↔
    e (.aim check_48a761f06ac4_1.purpose) = .yes ∧ e (.localFacts check_48a761f06ac4_1.locality) = .yes ∧
    (∀ s ∈ check_48a761f06ac4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_48a761f06ac4_1.general, e (.general s) = .yes) :=
  consistent_iff check_48a761f06ac4_1 e
example : tests check_48a761f06ac4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第一条（节选）　为了科学制定和严格实施城乡规划，加强城乡规划管理，统筹城乡空间布局，优化人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d85671a16a8c_1 : Rule :=
  ⟨"科学制定和严格实施城乡规划，加强城乡规划管理，统筹城乡空间布局，优化人居环境，促进城乡经济社会全面协调可持续发展", ["中华人民共和国城乡规划法", "山东省城乡规划条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_d85671a16a8c_1 (e : Point → Fact) :
    review check_d85671a16a8c_1 e = .consistent ↔
    e (.aim check_d85671a16a8c_1.purpose) = .yes ∧ e (.localFacts check_d85671a16a8c_1.locality) = .yes ∧
    (∀ s ∈ check_d85671a16a8c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d85671a16a8c_1.general, e (.general s) = .yes) :=
  consistent_iff check_d85671a16a8c_1 e
example : tests check_d85671a16a8c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进文明行为，提升公民文明素养与社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_73eaa93fea6d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，促进文明行为，提升公民文明素养与社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_73eaa93fea6d_1 (e : Point → Fact) :
    review check_73eaa93fea6d_1 e = .consistent ↔
    e (.aim check_73eaa93fea6d_1.purpose) = .yes ∧ e (.localFacts check_73eaa93fea6d_1.locality) = .yes ∧
    (∀ s ∈ check_73eaa93fea6d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_73eaa93fea6d_1.general, e (.general s) = .yes) :=
  consistent_iff check_73eaa93fea6d_1 e
example : tests check_73eaa93fea6d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第一条（节选）　为了深化普惠金融服务乡村振兴改革创新，助力农村经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3fefb085defd_1 : Rule :=
  ⟨"深化普惠金融服务乡村振兴改革创新，助力农村经济社会高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3fefb085defd_1 (e : Point → Fact) :
    review check_3fefb085defd_1 e = .consistent ↔
    e (.aim check_3fefb085defd_1.purpose) = .yes ∧ e (.localFacts check_3fefb085defd_1.locality) = .yes ∧
    (∀ s ∈ check_3fefb085defd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3fefb085defd_1.general, e (.general s) = .yes) :=
  consistent_iff check_3fefb085defd_1 e
example : tests check_3fefb085defd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第一条（节选）　为了提升海绵城市建设管理水平，涵养城市水资源，增强城市排水防涝能力，改善城市生态系统功能，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8e079a8d6a6a_1 : Rule :=
  ⟨"提升海绵城市建设管理水平，涵养城市水资源，增强城市排水防涝能力，改善城市生态系统功能", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8e079a8d6a6a_1 (e : Point → Fact) :
    review check_8e079a8d6a6a_1 e = .consistent ↔
    e (.aim check_8e079a8d6a6a_1.purpose) = .yes ∧ e (.localFacts check_8e079a8d6a6a_1.locality) = .yes ∧
    (∀ s ∈ check_8e079a8d6a6a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8e079a8d6a6a_1.general, e (.general s) = .yes) :=
  consistent_iff check_8e079a8d6a6a_1 e
example : tests check_8e079a8d6a6a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
