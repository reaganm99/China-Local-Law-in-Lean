import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第一条（节选）　为了加强传统村落保护和利用，保持村落传统风貌，传承优秀历史文化遗产，推进美丽乡村建设，促进乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7902e4e621f0_1 : Rule :=
  ⟨"加强传统村落保护和利用，保持村落传统风貌，传承优秀历史文化遗产，推进美丽乡村建设，促进乡村振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7902e4e621f0_1 (e : Point → Fact) :
    review check_7902e4e621f0_1 e = .consistent ↔
    e (.aim check_7902e4e621f0_1.purpose) = .yes ∧ e (.localFacts check_7902e4e621f0_1.locality) = .yes ∧
    (∀ s ∈ check_7902e4e621f0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7902e4e621f0_1.general, e (.general s) = .yes) :=
  consistent_iff check_7902e4e621f0_1 e
example : tests check_7902e4e621f0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_839a5fcdf7d8_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_839a5fcdf7d8_1 (e : Point → Fact) :
    review check_839a5fcdf7d8_1 e = .consistent ↔
    e (.aim check_839a5fcdf7d8_1.purpose) = .yes ∧ e (.localFacts check_839a5fcdf7d8_1.locality) = .yes ∧
    (∀ s ∈ check_839a5fcdf7d8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_839a5fcdf7d8_1.general, e (.general s) = .yes) :=
  consistent_iff check_839a5fcdf7d8_1 e
example : tests check_839a5fcdf7d8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第一条（节选）　为进一步加强青田稻鱼共生系统的保护利用，深入挖掘其经济、社会、文化、生态、科技等价值，推进农业文化遗产保护传承和农业产业高质量发展，促进乡村全面振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5fe519a4b377_1 : Rule :=
  ⟨"进一步加强青田稻鱼共生系统的保护利用，深入挖掘其经济、社会、文化、生态、科技等价值，推进农业文化遗产保护传承和农业产业高质量发展，促进乡村全面振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5fe519a4b377_1 (e : Point → Fact) :
    review check_5fe519a4b377_1 e = .consistent ↔
    e (.aim check_5fe519a4b377_1.purpose) = .yes ∧ e (.localFacts check_5fe519a4b377_1.locality) = .yes ∧
    (∀ s ∈ check_5fe519a4b377_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5fe519a4b377_1.general, e (.general s) = .yes) :=
  consistent_iff check_5fe519a4b377_1 e
example : tests check_5fe519a4b377_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
