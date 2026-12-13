import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，做到文明养犬，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0ed234e1bec3_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，做到文明养犬，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_0ed234e1bec3_1 (e : Point → Fact) :
    review check_0ed234e1bec3_1 e = .consistent ↔
    e (.aim check_0ed234e1bec3_1.purpose) = .yes ∧ e (.localFacts check_0ed234e1bec3_1.locality) = .yes ∧
    (∀ s ∈ check_0ed234e1bec3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0ed234e1bec3_1.general, e (.general s) = .yes) :=
  consistent_iff check_0ed234e1bec3_1 e
example : tests check_0ed234e1bec3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第一条（节选）　为了制止餐饮浪费，倡导文明、健康的饮食文化，弘扬厉行节约、反对浪费、促进理性消费的社会风尚，增强粮食安全危机意识，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_19c55b744c7d_1 : Rule :=
  ⟨"制止餐饮浪费，倡导文明、健康的饮食文化，弘扬厉行节约、反对浪费、促进理性消费的社会风尚，增强粮食安全危机意识", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_19c55b744c7d_1 (e : Point → Fact) :
    review check_19c55b744c7d_1 e = .consistent ↔
    e (.aim check_19c55b744c7d_1.purpose) = .yes ∧ e (.localFacts check_19c55b744c7d_1.locality) = .yes ∧
    (∀ s ∈ check_19c55b744c7d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_19c55b744c7d_1.general, e (.general s) = .yes) :=
  consistent_iff check_19c55b744c7d_1 e
example : tests check_19c55b744c7d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第一条（节选）　为了规范劳动用工行为，保护劳动者合法权益，构建和发展和谐稳定的劳动关系，依据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国就业促进法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6b6e6808be09_1 : Rule :=
  ⟨"规范劳动用工行为，保护劳动者合法权益，构建和发展和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国就业促进法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_6b6e6808be09_1 (e : Point → Fact) :
    review check_6b6e6808be09_1 e = .consistent ↔
    e (.aim check_6b6e6808be09_1.purpose) = .yes ∧ e (.localFacts check_6b6e6808be09_1.locality) = .yes ∧
    (∀ s ∈ check_6b6e6808be09_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b6e6808be09_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b6e6808be09_1 e
example : tests check_6b6e6808be09_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第一条（节选）　为了科学制定和管理城乡规划，协调城乡空间布局，改善人居环境，根据《中华人民共和国城乡规划法》、《安徽省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_17f0adbb0342_1 : Rule :=
  ⟨"科学制定和管理城乡规划，协调城乡空间布局，改善人居环境", ["中华人民共和国城乡规划法", "安徽省城乡规划条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_17f0adbb0342_1 (e : Point → Fact) :
    review check_17f0adbb0342_1 e = .consistent ↔
    e (.aim check_17f0adbb0342_1.purpose) = .yes ∧ e (.localFacts check_17f0adbb0342_1.locality) = .yes ∧
    (∀ s ∈ check_17f0adbb0342_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_17f0adbb0342_1.general, e (.general s) = .yes) :=
  consistent_iff check_17f0adbb0342_1 e
example : tests check_17f0adbb0342_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，创建文明、和谐、宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c30e87c6a164_1 : Rule :=
  ⟨"规范城市管理，提高城市公共服务水平，创建文明、和谐、宜居的城市环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c30e87c6a164_1 (e : Point → Fact) :
    review check_c30e87c6a164_1 e = .consistent ↔
    e (.aim check_c30e87c6a164_1.purpose) = .yes ∧ e (.localFacts check_c30e87c6a164_1.locality) = .yes ∧
    (∀ s ∈ check_c30e87c6a164_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c30e87c6a164_1.general, e (.general s) = .yes) :=
  consistent_iff check_c30e87c6a164_1 e
example : tests check_c30e87c6a164_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第一条（节选）　为了规范城市供热服务和用热行为，节约能源、减少大气污染，促进集中供热事业可持续发展，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ee7cbd50941c_1 : Rule :=
  ⟨"规范城市供热服务和用热行为，节约能源、减少大气污染，促进集中供热事业可持续发展", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_ee7cbd50941c_1 (e : Point → Fact) :
    review check_ee7cbd50941c_1 e = .consistent ↔
    e (.aim check_ee7cbd50941c_1.purpose) = .yes ∧ e (.localFacts check_ee7cbd50941c_1.locality) = .yes ∧
    (∀ s ∈ check_ee7cbd50941c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ee7cbd50941c_1.general, e (.general s) = .yes) :=
  consistent_iff check_ee7cbd50941c_1 e
example : tests check_ee7cbd50941c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第一条（节选）　为了规范与引导公民行为，提升城市文明程度，践行社会主义核心价值观，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_78a127bf9176_1 : Rule :=
  ⟨"规范与引导公民行为，提升城市文明程度，践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_78a127bf9176_1 (e : Point → Fact) :
    review check_78a127bf9176_1 e = .consistent ↔
    e (.aim check_78a127bf9176_1.purpose) = .yes ∧ e (.localFacts check_78a127bf9176_1.locality) = .yes ∧
    (∀ s ∈ check_78a127bf9176_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_78a127bf9176_1.general, e (.general s) = .yes) :=
  consistent_iff check_78a127bf9176_1 e
example : tests check_78a127bf9176_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第一条（节选）　为了加强对预算的审查监督，规范预算行为，确保预算的执行，促进经济和社会全面发展，根据《中华人民共和国预算法》和有关法律、法规，结合我市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b0a200cd1d0b_1 : Rule :=
  ⟨"加强对预算的审查监督，规范预算行为，确保预算的执行，促进经济和社会全面发展", ["中华人民共和国预算法"], some "和有关法律、法规", "结合我市实际"⟩
theorem rule_b0a200cd1d0b_1 (e : Point → Fact) :
    review check_b0a200cd1d0b_1 e = .consistent ↔
    e (.aim check_b0a200cd1d0b_1.purpose) = .yes ∧ e (.localFacts check_b0a200cd1d0b_1.locality) = .yes ∧
    (∀ s ∈ check_b0a200cd1d0b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b0a200cd1d0b_1.general, e (.general s) = .yes) :=
  consistent_iff check_b0a200cd1d0b_1 e
example : tests check_b0a200cd1d0b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
