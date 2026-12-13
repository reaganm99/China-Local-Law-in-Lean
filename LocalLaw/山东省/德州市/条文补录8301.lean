import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第一条（节选）　为了加强乐陵金丝小枣资源保护与合理利用，传承和弘扬乐陵金丝小枣文化，促进金丝小枣产业高质量发展，助力乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_44f21b9e8bee_1 : Rule :=
  ⟨"加强乐陵金丝小枣资源保护与合理利用，传承和弘扬乐陵金丝小枣文化，促进金丝小枣产业高质量发展，助力乡村振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_44f21b9e8bee_1 (e : Point → Fact) :
    review check_44f21b9e8bee_1 e = .consistent ↔
    e (.aim check_44f21b9e8bee_1.purpose) = .yes ∧ e (.localFacts check_44f21b9e8bee_1.locality) = .yes ∧
    (∀ s ∈ check_44f21b9e8bee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_44f21b9e8bee_1.general, e (.general s) = .yes) :=
  consistent_iff check_44f21b9e8bee_1 e
example : tests check_44f21b9e8bee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第一条（节选）　为规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业高质量发展，保障和改善民生，根据《山东省供热条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_43aa2e61ea56_1 : Rule :=
  ⟨"规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业高质量发展，保障和改善民生", ["山东省供热条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_43aa2e61ea56_1 (e : Point → Fact) :
    review check_43aa2e61ea56_1 e = .consistent ↔
    e (.aim check_43aa2e61ea56_1.purpose) = .yes ∧ e (.localFacts check_43aa2e61ea56_1.locality) = .yes ∧
    (∀ s ∈ check_43aa2e61ea56_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_43aa2e61ea56_1.general, e (.general s) = .yes) :=
  consistent_iff check_43aa2e61ea56_1 e
example : tests check_43aa2e61ea56_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护社会公共秩序和城乡环境卫生，保障公民人身安全和健康，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8d0b85326c95_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护社会公共秩序和城乡环境卫生，保障公民人身安全和健康", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8d0b85326c95_1 (e : Point → Fact) :
    review check_8d0b85326c95_1 e = .consistent ↔
    e (.aim check_8d0b85326c95_1.purpose) = .yes ∧ e (.localFacts check_8d0b85326c95_1.locality) = .yes ∧
    (∀ s ∈ check_8d0b85326c95_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d0b85326c95_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d0b85326c95_1 e
example : tests check_8d0b85326c95_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
