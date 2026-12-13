import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第一条（节选）　为了公正及时解决劳动争议，促进劳动关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》、《中华人民共和国人民调解法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e4657d5ccd5d_1 : Rule :=
  ⟨"公正及时解决劳动争议，促进劳动关系和谐稳定", ["中华人民共和国劳动争议调解仲裁法", "中华人民共和国人民调解法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_e4657d5ccd5d_1 (e : Point → Fact) :
    review check_e4657d5ccd5d_1 e = .consistent ↔
    e (.aim check_e4657d5ccd5d_1.purpose) = .yes ∧ e (.localFacts check_e4657d5ccd5d_1.locality) = .yes ∧
    (∀ s ∈ check_e4657d5ccd5d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4657d5ccd5d_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4657d5ccd5d_1 e
example : tests check_e4657d5ccd5d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第一条（节选）　为加强对文物的保护，根据《中华人民共和国文物保护法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_37542dca459f_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_37542dca459f_1 (e : Point → Fact) :
    review check_37542dca459f_1 e = .consistent ↔
    e (.aim check_37542dca459f_1.purpose) = .yes ∧ e (.localFacts check_37542dca459f_1.locality) = .yes ∧
    (∀ s ∈ check_37542dca459f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_37542dca459f_1.general, e (.general s) = .yes) :=
  consistent_iff check_37542dca459f_1 e
example : tests check_37542dca459f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第一条（节选）　为了加强城市机动车停车场的规划、建设、管理，规范城市机动车停放行为，维护城市机动车停放秩序，改善城市交通环境，根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2429ea763ce3_1 : Rule :=
  ⟨"加强城市机动车停车场的规划、建设、管理，规范城市机动车停放行为，维护城市机动车停放秩序，改善城市交通环境", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_2429ea763ce3_1 (e : Point → Fact) :
    review check_2429ea763ce3_1 e = .consistent ↔
    e (.aim check_2429ea763ce3_1.purpose) = .yes ∧ e (.localFacts check_2429ea763ce3_1.locality) = .yes ∧
    (∀ s ∈ check_2429ea763ce3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2429ea763ce3_1.general, e (.general s) = .yes) :=
  consistent_iff check_2429ea763ce3_1 e
example : tests check_2429ea763ce3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第一条（节选）　为了保障妇女的合法权益，根据《中华人民共和国妇女权益保障法》、《辽宁省实施〈中华人民共和国妇女权益保障法〉规定》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6c9e04c59817_1 : Rule :=
  ⟨"保障妇女的合法权益", ["中华人民共和国妇女权益保障法", "辽宁省实施〈中华人民共和国妇女权益保障法〉规定"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_6c9e04c59817_1 (e : Point → Fact) :
    review check_6c9e04c59817_1 e = .consistent ↔
    e (.aim check_6c9e04c59817_1.purpose) = .yes ∧ e (.localFacts check_6c9e04c59817_1.locality) = .yes ∧
    (∀ s ∈ check_6c9e04c59817_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c9e04c59817_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c9e04c59817_1 e
example : tests check_6c9e04c59817_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第一条（节选）　为了促进技术市场的发展，加速科学技术成果的转化，维护技术市场秩序，保护技术贸易当事人的合法权益，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9eb3f11d76c3_1 : Rule :=
  ⟨"促进技术市场的发展，加速科学技术成果的转化，维护技术市场秩序，保护技术贸易当事人的合法权益", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_9eb3f11d76c3_1 (e : Point → Fact) :
    review check_9eb3f11d76c3_1 e = .consistent ↔
    e (.aim check_9eb3f11d76c3_1.purpose) = .yes ∧ e (.localFacts check_9eb3f11d76c3_1.locality) = .yes ∧
    (∀ s ∈ check_9eb3f11d76c3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9eb3f11d76c3_1.general, e (.general s) = .yes) :=
  consistent_iff check_9eb3f11d76c3_1 e
example : tests check_9eb3f11d76c3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第一条（节选）　为了引导和促进公民实施文明行为，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4d4d502c67ce_1 : Rule :=
  ⟨"引导和促进公民实施文明行为，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4d4d502c67ce_1 (e : Point → Fact) :
    review check_4d4d502c67ce_1 e = .consistent ↔
    e (.aim check_4d4d502c67ce_1.purpose) = .yes ∧ e (.localFacts check_4d4d502c67ce_1.locality) = .yes ∧
    (∀ s ∈ check_4d4d502c67ce_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4d4d502c67ce_1.general, e (.general s) = .yes) :=
  consistent_iff check_4d4d502c67ce_1 e
example : tests check_4d4d502c67ce_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第一条（节选）　为了加强档案管理工作，有效地保护和利用档案，为国民经济和社会发展服务，根据《中华人民共和国档案法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f70145dd7620_1 : Rule :=
  ⟨"加强档案管理工作，有效地保护和利用档案，为国民经济和社会发展服务", ["中华人民共和国档案法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_f70145dd7620_1 (e : Point → Fact) :
    review check_f70145dd7620_1 e = .consistent ↔
    e (.aim check_f70145dd7620_1.purpose) = .yes ∧ e (.localFacts check_f70145dd7620_1.locality) = .yes ∧
    (∀ s ∈ check_f70145dd7620_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f70145dd7620_1.general, e (.general s) = .yes) :=
  consistent_iff check_f70145dd7620_1 e
example : tests check_f70145dd7620_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第一条（节选）　为了加强供热用热管理，规范供热用热行为，维护供热用热双方的合法权益，保障供热安全，根据相关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8bc4ec1029c8_1 : Rule :=
  ⟨"加强供热用热管理，规范供热用热行为，维护供热用热双方的合法权益，保障供热安全", [], some "相关法律、法规", "结合本市实际"⟩
theorem rule_8bc4ec1029c8_1 (e : Point → Fact) :
    review check_8bc4ec1029c8_1 e = .consistent ↔
    e (.aim check_8bc4ec1029c8_1.purpose) = .yes ∧ e (.localFacts check_8bc4ec1029c8_1.locality) = .yes ∧
    (∀ s ∈ check_8bc4ec1029c8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8bc4ec1029c8_1.general, e (.general s) = .yes) :=
  consistent_iff check_8bc4ec1029c8_1 e
example : tests check_8bc4ec1029c8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《沈阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69ee697a577c
原文节选
第一条（节选）　为了推进社会信用体系建设高质量发展，创新社会治理，优化营商环境，保障社会信用主体合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7964b1f8de6f_1 : Rule :=
  ⟨"推进社会信用体系建设高质量发展，创新社会治理，优化营商环境，保障社会信用主体合法权益", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_7964b1f8de6f_1 (e : Point → Fact) :
    review check_7964b1f8de6f_1 e = .consistent ↔
    e (.aim check_7964b1f8de6f_1.purpose) = .yes ∧ e (.localFacts check_7964b1f8de6f_1.locality) = .yes ∧
    (∀ s ∈ check_7964b1f8de6f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7964b1f8de6f_1.general, e (.general s) = .yes) :=
  consistent_iff check_7964b1f8de6f_1 e
example : tests check_7964b1f8de6f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
