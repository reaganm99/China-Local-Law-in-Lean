import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第一条（节选）　为加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，推进文明城市建设，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_057c25c95265_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，推进文明城市建设", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_057c25c95265_1 (e : Point → Fact) :
    review check_057c25c95265_1 e = .consistent ↔
    e (.aim check_057c25c95265_1.purpose) = .yes ∧ e (.localFacts check_057c25c95265_1.locality) = .yes ∧
    (∀ s ∈ check_057c25c95265_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_057c25c95265_1.general, e (.general s) = .yes) :=
  consistent_iff check_057c25c95265_1 e
example : tests check_057c25c95265_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第一条（节选）　为了加强历史文化遗产的保护，传承中华民族优秀历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，传承中华优秀传统文化，铸牢中华民族共同体意识，增强历史自觉、坚定文化自信，建设社会主义精神文明和物质文明，根据《中华人民共和国文物保护法》《新疆维吾尔自治区非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_982e49a788dd_1 : Rule :=
  ⟨"加强历史文化遗产的保护，传承中华民族优秀历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，传承中华优秀传统文化，铸牢中华民族共同体意识，增强历史自觉、坚定文化自信，建设社会主义精神文明和物质文明", ["中华人民共和国文物保护法", "新疆维吾尔自治区非物质文化遗产保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_982e49a788dd_1 (e : Point → Fact) :
    review check_982e49a788dd_1 e = .consistent ↔
    e (.aim check_982e49a788dd_1.purpose) = .yes ∧ e (.localFacts check_982e49a788dd_1.locality) = .yes ∧
    (∀ s ∈ check_982e49a788dd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_982e49a788dd_1.general, e (.general s) = .yes) :=
  consistent_iff check_982e49a788dd_1 e
example : tests check_982e49a788dd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第一条（节选）　为了加强城市供热用热管理，规范供热用热行为，维护供热用热双方合法权益，保护环境、节约能源和改善民生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6b3f4aedbbce_1 : Rule :=
  ⟨"加强城市供热用热管理，规范供热用热行为，维护供热用热双方合法权益，保护环境、节约能源和改善民生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6b3f4aedbbce_1 (e : Point → Fact) :
    review check_6b3f4aedbbce_1 e = .consistent ↔
    e (.aim check_6b3f4aedbbce_1.purpose) = .yes ∧ e (.localFacts check_6b3f4aedbbce_1.locality) = .yes ∧
    (∀ s ∈ check_6b3f4aedbbce_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b3f4aedbbce_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b3f4aedbbce_1 e
example : tests check_6b3f4aedbbce_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导文明行为，提升社会文明程度，维护社会稳定和长治久安，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6dfdd79723ff_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导文明行为，提升社会文明程度，维护社会稳定和长治久安", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6dfdd79723ff_1 (e : Point → Fact) :
    review check_6dfdd79723ff_1 e = .consistent ↔
    e (.aim check_6dfdd79723ff_1.purpose) = .yes ∧ e (.localFacts check_6dfdd79723ff_1.locality) = .yes ∧
    (∀ s ∈ check_6dfdd79723ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6dfdd79723ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_6dfdd79723ff_1 e
example : tests check_6dfdd79723ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
