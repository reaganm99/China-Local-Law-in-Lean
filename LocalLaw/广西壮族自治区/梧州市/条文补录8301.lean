import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第一条（节选）　为了规范养犬行为，保障公民身体健康和人身安全，维护环境卫生和社会秩序，建设文明和谐社会，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_de6a1a24cc7b_1 : Rule :=
  ⟨"规范养犬行为，保障公民身体健康和人身安全，维护环境卫生和社会秩序，建设文明和谐社会", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_de6a1a24cc7b_1 (e : Point → Fact) :
    review check_de6a1a24cc7b_1 e = .consistent ↔
    e (.aim check_de6a1a24cc7b_1.purpose) = .yes ∧ e (.localFacts check_de6a1a24cc7b_1.locality) = .yes ∧
    (∀ s ∈ check_de6a1a24cc7b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_de6a1a24cc7b_1.general, e (.general s) = .yes) :=
  consistent_iff check_de6a1a24cc7b_1 e
example : tests check_de6a1a24cc7b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第一条（节选）　为了倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动物质文明与精神文明协调发展，建设富裕、宜居、开放、文明梧州，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_1e87e22ea954_1 : Rule :=
  ⟨"倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动物质文明与精神文明协调发展，建设富裕、宜居、开放、文明梧州", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_1e87e22ea954_1 (e : Point → Fact) :
    review check_1e87e22ea954_1 e = .consistent ↔
    e (.aim check_1e87e22ea954_1.purpose) = .yes ∧ e (.localFacts check_1e87e22ea954_1.locality) = .yes ∧
    (∀ s ∈ check_1e87e22ea954_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1e87e22ea954_1.general, e (.general s) = .yes) :=
  consistent_iff check_1e87e22ea954_1 e
example : tests check_1e87e22ea954_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第一条（节选）　为了加强红色文化遗存的保护、管理、传承和利用，彰显梧州作为广西地方党组织策源地的历史地位，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_63389f3fca5b_1 : Rule :=
  ⟨"加强红色文化遗存的保护、管理、传承和利用，彰显梧州作为广西地方党组织策源地的历史地位，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_63389f3fca5b_1 (e : Point → Fact) :
    review check_63389f3fca5b_1 e = .consistent ↔
    e (.aim check_63389f3fca5b_1.purpose) = .yes ∧ e (.localFacts check_63389f3fca5b_1.locality) = .yes ∧
    (∀ s ∈ check_63389f3fca5b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_63389f3fca5b_1.general, e (.general s) = .yes) :=
  consistent_iff check_63389f3fca5b_1 e
example : tests check_63389f3fca5b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第一条（节选）　为了促进藤县狮舞传承发展，坚定文化自信，弘扬中华优秀传统文化，铸牢中华民族共同体意识，根据《中华人民共和国非物质文化遗产法》、《广西壮族自治区非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e83b47643908_1 : Rule :=
  ⟨"促进藤县狮舞传承发展，坚定文化自信，弘扬中华优秀传统文化，铸牢中华民族共同体意识", ["中华人民共和国非物质文化遗产法", "广西壮族自治区非物质文化遗产保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_e83b47643908_1 (e : Point → Fact) :
    review check_e83b47643908_1 e = .consistent ↔
    e (.aim check_e83b47643908_1.purpose) = .yes ∧ e (.localFacts check_e83b47643908_1.locality) = .yes ∧
    (∀ s ∈ check_e83b47643908_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e83b47643908_1.general, e (.general s) = .yes) :=
  consistent_iff check_e83b47643908_1 e
example : tests check_e83b47643908_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
