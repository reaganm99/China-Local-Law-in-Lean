import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第一条（节选）　为了加强供热用热管理，规范供热用热行为，维护供热用热双方合法权益，促进供热用热事业高质量发展，保障和改善民生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9320edbd03ef_1 : Rule :=
  ⟨"加强供热用热管理，规范供热用热行为，维护供热用热双方合法权益，促进供热用热事业高质量发展，保障和改善民生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9320edbd03ef_1 (e : Point → Fact) :
    review check_9320edbd03ef_1 e = .consistent ↔
    e (.aim check_9320edbd03ef_1.purpose) = .yes ∧ e (.localFacts check_9320edbd03ef_1.locality) = .yes ∧
    (∀ s ∈ check_9320edbd03ef_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9320edbd03ef_1.general, e (.general s) = .yes) :=
  consistent_iff check_9320edbd03ef_1 e
example : tests check_9320edbd03ef_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第一条（节选）　为了引导和规范公共文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，推进新时代城乡文明建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c660a187536d_1 : Rule :=
  ⟨"引导和规范公共文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，推进新时代城乡文明建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_c660a187536d_1 (e : Point → Fact) :
    review check_c660a187536d_1 e = .consistent ↔
    e (.aim check_c660a187536d_1.purpose) = .yes ∧ e (.localFacts check_c660a187536d_1.locality) = .yes ∧
    (∀ s ∈ check_c660a187536d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c660a187536d_1.general, e (.general s) = .yes) :=
  consistent_iff check_c660a187536d_1 e
example : tests check_c660a187536d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第一条（节选）　为科学制定城乡规划，加强城乡规划管理，协调城乡空间布局，统筹城乡建设，改善人居环境，促进城乡经济和社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《河北省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c9f8eb2faa87_1 : Rule :=
  ⟨"科学制定城乡规划，加强城乡规划管理，协调城乡空间布局，统筹城乡建设，改善人居环境，促进城乡经济和社会全面协调可持续发展", ["中华人民共和国城乡规划法", "河北省城乡规划条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_c9f8eb2faa87_1 (e : Point → Fact) :
    review check_c9f8eb2faa87_1 e = .consistent ↔
    e (.aim check_c9f8eb2faa87_1.purpose) = .yes ∧ e (.localFacts check_c9f8eb2faa87_1.locality) = .yes ∧
    (∀ s ∈ check_c9f8eb2faa87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c9f8eb2faa87_1.general, e (.general s) = .yes) :=
  consistent_iff check_c9f8eb2faa87_1 e
example : tests check_c9f8eb2faa87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第一条（节选）　为加强城市排水管理，规范排水行为，保障城市排水设施安全正常运行，防治城市水污染和内涝灾害，保障公民生命、财产安全和公共安全，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8af34adee6d2_1 : Rule :=
  ⟨"加强城市排水管理，规范排水行为，保障城市排水设施安全正常运行，防治城市水污染和内涝灾害，保障公民生命、财产安全和公共安全", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8af34adee6d2_1 (e : Point → Fact) :
    review check_8af34adee6d2_1 e = .consistent ↔
    e (.aim check_8af34adee6d2_1.purpose) = .yes ∧ e (.localFacts check_8af34adee6d2_1.locality) = .yes ∧
    (∀ s ∈ check_8af34adee6d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8af34adee6d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_8af34adee6d2_1 e
example : tests check_8af34adee6d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第一条（节选）　为了加强市花的管理，彰显城市底蕴特色，展现城市魅力，提升城市品质，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_c1e68a807069_1 : Rule :=
  ⟨"加强市花的管理，彰显城市底蕴特色，展现城市魅力，提升城市品质", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c1e68a807069_1 (e : Point → Fact) :
    review check_c1e68a807069_1 e = .consistent ↔
    e (.aim check_c1e68a807069_1.purpose) = .yes ∧ e (.localFacts check_c1e68a807069_1.locality) = .yes ∧
    (∀ s ∈ check_c1e68a807069_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c1e68a807069_1.general, e (.general s) = .yes) :=
  consistent_iff check_c1e68a807069_1 e
example : tests check_c1e68a807069_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第一条（节选）　为了规范肉品生产经营行为，保证肉品质量，维护消费者的合法权益，保障人民身体健康，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_05399d7e0318_1 : Rule :=
  ⟨"规范肉品生产经营行为，保证肉品质量，维护消费者的合法权益，保障人民身体健康", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_05399d7e0318_1 (e : Point → Fact) :
    review check_05399d7e0318_1 e = .consistent ↔
    e (.aim check_05399d7e0318_1.purpose) = .yes ∧ e (.localFacts check_05399d7e0318_1.locality) = .yes ∧
    (∀ s ∈ check_05399d7e0318_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_05399d7e0318_1.general, e (.general s) = .yes) :=
  consistent_iff check_05399d7e0318_1 e
example : tests check_05399d7e0318_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第一条（节选）　为了加强对西柏坡红色旅游区的保护与管理，弘扬西柏坡精神，传承红色历史文化，践行社会主义核心价值观，根据《中华人民共和国文物保护法》等有关法律法规，结合西柏坡红色旅游区实际，制定本条例。
制定目的与混合依据核对
-/
def check_529e4f948d9e_1 : Rule :=
  ⟨"加强对西柏坡红色旅游区的保护与管理，弘扬西柏坡精神，传承红色历史文化，践行社会主义核心价值观", ["中华人民共和国文物保护法"], some "等有关法律法规", "结合西柏坡红色旅游区实际"⟩
theorem rule_529e4f948d9e_1 (e : Point → Fact) :
    review check_529e4f948d9e_1 e = .consistent ↔
    e (.aim check_529e4f948d9e_1.purpose) = .yes ∧ e (.localFacts check_529e4f948d9e_1.locality) = .yes ∧
    (∀ s ∈ check_529e4f948d9e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_529e4f948d9e_1.general, e (.general s) = .yes) :=
  consistent_iff check_529e4f948d9e_1 e
example : tests check_529e4f948d9e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
