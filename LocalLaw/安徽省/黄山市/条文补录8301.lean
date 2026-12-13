import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第一条（节选）　为加强徽州古城的保护和管理，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等有关法律、行政法规，结合徽州古城实际，制定本条例。
制定目的与混合依据核对
-/
def check_e00c3f7fa86a_1 : Rule :=
  ⟨"加强徽州古城的保护和管理", ["中华人民共和国城乡规划法", "中华人民共和国文物保护法", "历史文化名城名镇名村保护条例"], some "等有关法律、行政法规", "结合徽州古城实际"⟩
theorem rule_e00c3f7fa86a_1 (e : Point → Fact) :
    review check_e00c3f7fa86a_1 e = .consistent ↔
    e (.aim check_e00c3f7fa86a_1.purpose) = .yes ∧ e (.localFacts check_e00c3f7fa86a_1.locality) = .yes ∧
    (∀ s ∈ check_e00c3f7fa86a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e00c3f7fa86a_1.general, e (.general s) = .yes) :=
  consistent_iff check_e00c3f7fa86a_1 e
example : tests check_e00c3f7fa86a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护社会公共秩序和市容环境，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1697c28ebab5_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护社会公共秩序和市容环境", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_1697c28ebab5_1 (e : Point → Fact) :
    review check_1697c28ebab5_1 e = .consistent ↔
    e (.aim check_1697c28ebab5_1.purpose) = .yes ∧ e (.localFacts check_1697c28ebab5_1.locality) = .yes ∧
    (∀ s ∈ check_1697c28ebab5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1697c28ebab5_1.general, e (.general s) = .yes) :=
  consistent_iff check_1697c28ebab5_1 e
example : tests check_1697c28ebab5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第一条（节选）　为了制止餐饮浪费行为，倡导文明、健康的饮食文化，弘扬厉行节约、反对浪费的社会风尚，保障粮食安全，根据有关法律、行政法规，结合黄山市实际，制定本条例。
制定目的与概括依据核对
-/
def check_68630ddc37b0_1 : Rule :=
  ⟨"制止餐饮浪费行为，倡导文明、健康的饮食文化，弘扬厉行节约、反对浪费的社会风尚，保障粮食安全", [], some "有关法律、行政法规", "结合黄山市实际"⟩
theorem rule_68630ddc37b0_1 (e : Point → Fact) :
    review check_68630ddc37b0_1 e = .consistent ↔
    e (.aim check_68630ddc37b0_1.purpose) = .yes ∧ e (.localFacts check_68630ddc37b0_1.locality) = .yes ∧
    (∀ s ∈ check_68630ddc37b0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_68630ddc37b0_1.general, e (.general s) = .yes) :=
  consistent_iff check_68630ddc37b0_1 e
example : tests check_68630ddc37b0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第一条（节选）　为了加强对徽州文书档案的保护和利用，根据《中华人民共和国档案法》《中华人民共和国文物保护法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_29a86f92f04e_1 : Rule :=
  ⟨"加强对徽州文书档案的保护和利用", ["中华人民共和国档案法", "中华人民共和国文物保护法"], some "和有关法律、行政法规的规定", "结合本市实际"⟩
theorem rule_29a86f92f04e_1 (e : Point → Fact) :
    review check_29a86f92f04e_1 e = .consistent ↔
    e (.aim check_29a86f92f04e_1.purpose) = .yes ∧ e (.localFacts check_29a86f92f04e_1.locality) = .yes ∧
    (∀ s ∈ check_29a86f92f04e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_29a86f92f04e_1.general, e (.general s) = .yes) :=
  consistent_iff check_29a86f92f04e_1 e
example : tests check_29a86f92f04e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升黄山市国际旅游城市的文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_96bf4bd3dc1d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升黄山市国际旅游城市的文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_96bf4bd3dc1d_1 (e : Point → Fact) :
    review check_96bf4bd3dc1d_1 e = .consistent ↔
    e (.aim check_96bf4bd3dc1d_1.purpose) = .yes ∧ e (.localFacts check_96bf4bd3dc1d_1.locality) = .yes ∧
    (∀ s ∈ check_96bf4bd3dc1d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_96bf4bd3dc1d_1.general, e (.general s) = .yes) :=
  consistent_iff check_96bf4bd3dc1d_1 e
example : tests check_96bf4bd3dc1d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
