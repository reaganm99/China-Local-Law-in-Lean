import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第一条（节选）　为了深化行政审批制度改革,优化行政审批流程，规范行政审批行为，提高行政审批效能，根据《中华人民共和国行政许可法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0e9bc235eedd_1 : Rule :=
  ⟨"深化行政审批制度改革,优化行政审批流程，规范行政审批行为，提高行政审批效能", ["中华人民共和国行政许可法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0e9bc235eedd_1 (e : Point → Fact) :
    review check_0e9bc235eedd_1 e = .consistent ↔
    e (.aim check_0e9bc235eedd_1.purpose) = .yes ∧ e (.localFacts check_0e9bc235eedd_1.locality) = .yes ∧
    (∀ s ∈ check_0e9bc235eedd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0e9bc235eedd_1.general, e (.general s) = .yes) :=
  consistent_iff check_0e9bc235eedd_1 e
example : tests check_0e9bc235eedd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第一条（节选）　为鼓励见义勇为行为，保护见义勇为人员的合法权益，弘扬社会正气，维护社会安定，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9043f43d9c55_1 : Rule :=
  ⟨"鼓励见义勇为行为，保护见义勇为人员的合法权益，弘扬社会正气，维护社会安定", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9043f43d9c55_1 (e : Point → Fact) :
    review check_9043f43d9c55_1 e = .consistent ↔
    e (.aim check_9043f43d9c55_1.purpose) = .yes ∧ e (.localFacts check_9043f43d9c55_1.locality) = .yes ∧
    (∀ s ∈ check_9043f43d9c55_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9043f43d9c55_1.general, e (.general s) = .yes) :=
  consistent_iff check_9043f43d9c55_1 e
example : tests check_9043f43d9c55_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第一条（节选）　为了加强停车场的建设管理，增加停车位供给，规范停车秩序，方便公众安全快捷出行，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6c355f97f29f_1 : Rule :=
  ⟨"加强停车场的建设管理，增加停车位供给，规范停车秩序，方便公众安全快捷出行", ["中华人民共和国城乡规划法", "中华人民共和国道路交通安全法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_6c355f97f29f_1 (e : Point → Fact) :
    review check_6c355f97f29f_1 e = .consistent ↔
    e (.aim check_6c355f97f29f_1.purpose) = .yes ∧ e (.localFacts check_6c355f97f29f_1.locality) = .yes ∧
    (∀ s ∈ check_6c355f97f29f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c355f97f29f_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c355f97f29f_1 e
example : tests check_6c355f97f29f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_78121957ff9c_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_78121957ff9c_1 (e : Point → Fact) :
    review check_78121957ff9c_1 e = .consistent ↔
    e (.aim check_78121957ff9c_1.purpose) = .yes ∧ e (.localFacts check_78121957ff9c_1.locality) = .yes ∧
    (∀ s ∈ check_78121957ff9c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_78121957ff9c_1.general, e (.general s) = .yes) :=
  consistent_iff check_78121957ff9c_1 e
example : tests check_78121957ff9c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第一条（节选）　为了防止餐饮浪费，营造节约资源、保护环境、反对浪费的文明风尚，弘扬中华民族传统美德，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6d7eafdbf981_1 : Rule :=
  ⟨"防止餐饮浪费，营造节约资源、保护环境、反对浪费的文明风尚，弘扬中华民族传统美德，践行社会主义核心价值观", ["中华人民共和国反食品浪费法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_6d7eafdbf981_1 (e : Point → Fact) :
    review check_6d7eafdbf981_1 e = .consistent ↔
    e (.aim check_6d7eafdbf981_1.purpose) = .yes ∧ e (.localFacts check_6d7eafdbf981_1.locality) = .yes ∧
    (∀ s ∈ check_6d7eafdbf981_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6d7eafdbf981_1.general, e (.general s) = .yes) :=
  consistent_iff check_6d7eafdbf981_1 e
example : tests check_6d7eafdbf981_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第一条（节选）　为了科学制定城乡规划，加强城乡规划管理，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《安徽省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_52f23aa4c87d_1 : Rule :=
  ⟨"科学制定城乡规划，加强城乡规划管理，改善人居环境，促进城乡经济社会全面协调可持续发展", ["中华人民共和国城乡规划法", "安徽省城乡规划条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_52f23aa4c87d_1 (e : Point → Fact) :
    review check_52f23aa4c87d_1 e = .consistent ↔
    e (.aim check_52f23aa4c87d_1.purpose) = .yes ∧ e (.localFacts check_52f23aa4c87d_1.locality) = .yes ∧
    (∀ s ∈ check_52f23aa4c87d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_52f23aa4c87d_1.general, e (.general s) = .yes) :=
  consistent_iff check_52f23aa4c87d_1 e
example : tests check_52f23aa4c87d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第一条（节选）　为了加强政府在住房领域的社会保障职能，逐步解决城市中低收入家庭的住房困难，促进和谐社会建设，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9e2aeb89dcff_1 : Rule :=
  ⟨"加强政府在住房领域的社会保障职能，逐步解决城市中低收入家庭的住房困难，促进和谐社会建设", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_9e2aeb89dcff_1 (e : Point → Fact) :
    review check_9e2aeb89dcff_1 e = .consistent ↔
    e (.aim check_9e2aeb89dcff_1.purpose) = .yes ∧ e (.localFacts check_9e2aeb89dcff_1.locality) = .yes ∧
    (∀ s ∈ check_9e2aeb89dcff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9e2aeb89dcff_1.general, e (.general s) = .yes) :=
  consistent_iff check_9e2aeb89dcff_1 e
example : tests check_9e2aeb89dcff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第一条（节选）　为了加强城市管理，提高城市公共服务水平，创建文明、和谐、宜居的城市环境，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_46977e581c83_1 : Rule :=
  ⟨"加强城市管理，提高城市公共服务水平，创建文明、和谐、宜居的城市环境", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_46977e581c83_1 (e : Point → Fact) :
    review check_46977e581c83_1 e = .consistent ↔
    e (.aim check_46977e581c83_1.purpose) = .yes ∧ e (.localFacts check_46977e581c83_1.locality) = .yes ∧
    (∀ s ∈ check_46977e581c83_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_46977e581c83_1.general, e (.general s) = .yes) :=
  consistent_iff check_46977e581c83_1 e
example : tests check_46977e581c83_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第一条（节选）　为了规范与引导公民行为，提高公民文明素质和社会文明程度，践行社会主义核心价值观，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8331c10064b1_1 : Rule :=
  ⟨"规范与引导公民行为，提高公民文明素质和社会文明程度，践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_8331c10064b1_1 (e : Point → Fact) :
    review check_8331c10064b1_1 e = .consistent ↔
    e (.aim check_8331c10064b1_1.purpose) = .yes ∧ e (.localFacts check_8331c10064b1_1.locality) = .yes ∧
    (∀ s ∈ check_8331c10064b1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8331c10064b1_1.general, e (.general s) = .yes) :=
  consistent_iff check_8331c10064b1_1 e
example : tests check_8331c10064b1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
