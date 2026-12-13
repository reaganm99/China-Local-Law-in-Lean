import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第一条（节选）　为了规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，保障和改善民生，根据《山东省供热条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b895a1a5951d_1 : Rule :=
  ⟨"规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，保障和改善民生", ["山东省供热条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_b895a1a5951d_1 (e : Point → Fact) :
    review check_b895a1a5951d_1 e = .consistent ↔
    e (.aim check_b895a1a5951d_1.purpose) = .yes ∧ e (.localFacts check_b895a1a5951d_1.locality) = .yes ∧
    (∀ s ∈ check_b895a1a5951d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b895a1a5951d_1.general, e (.general s) = .yes) :=
  consistent_iff check_b895a1a5951d_1 e
example : tests check_b895a1a5951d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第一条（节选）　为了规范出租汽车经营服务行为，维护出租汽车市场秩序，促进出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_c545c05869d9_1 : Rule :=
  ⟨"规范出租汽车经营服务行为，维护出租汽车市场秩序，促进出租汽车行业健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c545c05869d9_1 (e : Point → Fact) :
    review check_c545c05869d9_1 e = .consistent ↔
    e (.aim check_c545c05869d9_1.purpose) = .yes ∧ e (.localFacts check_c545c05869d9_1.locality) = .yes ∧
    (∀ s ∈ check_c545c05869d9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c545c05869d9_1.general, e (.general s) = .yes) :=
  consistent_iff check_c545c05869d9_1 e
example : tests check_c545c05869d9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第一条（节选）　为了加强历史文化名城保护，传承和弘扬优秀历史文化，践行社会主义核心价值观，促进城市建设与社会文化协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》《山东省历史文化名城名镇名村保护条例》等法律法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_25ca18dd5896_1 : Rule :=
  ⟨"加强历史文化名城保护，传承和弘扬优秀历史文化，践行社会主义核心价值观，促进城市建设与社会文化协调发展", ["中华人民共和国城乡规划法", "中华人民共和国文物保护法", "历史文化名城名镇名村保护条例", "山东省历史文化名城名镇名村保护条例"], some "等法律法规规定", "结合本市实际"⟩
theorem rule_25ca18dd5896_1 (e : Point → Fact) :
    review check_25ca18dd5896_1 e = .consistent ↔
    e (.aim check_25ca18dd5896_1.purpose) = .yes ∧ e (.localFacts check_25ca18dd5896_1.locality) = .yes ∧
    (∀ s ∈ check_25ca18dd5896_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_25ca18dd5896_1.general, e (.general s) = .yes) :=
  consistent_iff check_25ca18dd5896_1 e
example : tests check_25ca18dd5896_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡树新时代美德健康生活方式，传承和弘扬中华优秀传统美德，引导和促进文明行为，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_13f2540452ed_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡树新时代美德健康生活方式，传承和弘扬中华优秀传统美德，引导和促进文明行为", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_13f2540452ed_1 (e : Point → Fact) :
    review check_13f2540452ed_1 e = .consistent ↔
    e (.aim check_13f2540452ed_1.purpose) = .yes ∧ e (.localFacts check_13f2540452ed_1.locality) = .yes ∧
    (∀ s ∈ check_13f2540452ed_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13f2540452ed_1.general, e (.general s) = .yes) :=
  consistent_iff check_13f2540452ed_1 e
example : tests check_13f2540452ed_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第一条（节选）　为了推进海绵城市建设，涵养城市水资源，提升城市防涝能力，增强城市生态系统功能，有效改善人居环境，促进人与自然和谐发展，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《中华人民共和国水法》《城镇排水与污水处理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4d56495935c9_1 : Rule :=
  ⟨"推进海绵城市建设，涵养城市水资源，提升城市防涝能力，增强城市生态系统功能，有效改善人居环境，促进人与自然和谐发展", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "中华人民共和国水法", "城镇排水与污水处理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_4d56495935c9_1 (e : Point → Fact) :
    review check_4d56495935c9_1 e = .consistent ↔
    e (.aim check_4d56495935c9_1.purpose) = .yes ∧ e (.localFacts check_4d56495935c9_1.locality) = .yes ∧
    (∀ s ∈ check_4d56495935c9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4d56495935c9_1.general, e (.general s) = .yes) :=
  consistent_iff check_4d56495935c9_1 e
example : tests check_4d56495935c9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第一条（节选）　为了加强红色文化资源保护，弘扬红色文化，传承红色基因，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《山东省红色文化保护传承条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0aed0c475d80_1 : Rule :=
  ⟨"加强红色文化资源保护，弘扬红色文化，传承红色基因，进行爱国主义和革命传统教育，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法", "山东省红色文化保护传承条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0aed0c475d80_1 (e : Point → Fact) :
    review check_0aed0c475d80_1 e = .consistent ↔
    e (.aim check_0aed0c475d80_1.purpose) = .yes ∧ e (.localFacts check_0aed0c475d80_1.locality) = .yes ∧
    (∀ s ∈ check_0aed0c475d80_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0aed0c475d80_1.general, e (.general s) = .yes) :=
  consistent_iff check_0aed0c475d80_1 e
example : tests check_0aed0c475d80_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第一条（节选）　为了加强青州古城保护，保持古城历史风貌与特色，传承弘扬优秀传统文化，根据相关法律法规，结合青州古城实际，制定本条例。
制定目的与概括依据核对
-/
def check_b4d17d614b45_1 : Rule :=
  ⟨"加强青州古城保护，保持古城历史风貌与特色，传承弘扬优秀传统文化", [], some "相关法律法规", "结合青州古城实际"⟩
theorem rule_b4d17d614b45_1 (e : Point → Fact) :
    review check_b4d17d614b45_1 e = .consistent ↔
    e (.aim check_b4d17d614b45_1.purpose) = .yes ∧ e (.localFacts check_b4d17d614b45_1.locality) = .yes ∧
    (∀ s ∈ check_b4d17d614b45_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b4d17d614b45_1.general, e (.general s) = .yes) :=
  consistent_iff check_b4d17d614b45_1 e
example : tests check_b4d17d614b45_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
