import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9646b249413f_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_9646b249413f_1 (e : Point → Fact) :
    review check_9646b249413f_1 e = .consistent ↔
    e (.aim check_9646b249413f_1.purpose) = .yes ∧ e (.localFacts check_9646b249413f_1.locality) = .yes ∧
    (∀ s ∈ check_9646b249413f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9646b249413f_1.general, e (.general s) = .yes) :=
  consistent_iff check_9646b249413f_1 e
example : tests check_9646b249413f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进文明行为，提升社会文明水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ba6bf778f9ca_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，促进文明行为，提升社会文明水平", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_ba6bf778f9ca_1 (e : Point → Fact) :
    review check_ba6bf778f9ca_1 e = .consistent ↔
    e (.aim check_ba6bf778f9ca_1.purpose) = .yes ∧ e (.localFacts check_ba6bf778f9ca_1.locality) = .yes ∧
    (∀ s ∈ check_ba6bf778f9ca_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ba6bf778f9ca_1.general, e (.general s) = .yes) :=
  consistent_iff check_ba6bf778f9ca_1 e
example : tests check_ba6bf778f9ca_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第一条（节选）　为了保障对科学技术的投入，加强科学技术资金的管理，加速科学技术进步，促进经济建设和社会发展，根据《中华人民共和国科学技术进步法》和其他有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6314b74d9d4b_1 : Rule :=
  ⟨"保障对科学技术的投入，加强科学技术资金的管理，加速科学技术进步，促进经济建设和社会发展", ["中华人民共和国科学技术进步法"], some "和其他有关法律、法规的规定", "结合本市实际"⟩
theorem rule_6314b74d9d4b_1 (e : Point → Fact) :
    review check_6314b74d9d4b_1 e = .consistent ↔
    e (.aim check_6314b74d9d4b_1.purpose) = .yes ∧ e (.localFacts check_6314b74d9d4b_1.locality) = .yes ∧
    (∀ s ∈ check_6314b74d9d4b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6314b74d9d4b_1.general, e (.general s) = .yes) :=
  consistent_iff check_6314b74d9d4b_1 e
example : tests check_6314b74d9d4b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第一条（节选）　为了褒奖对本市经济社会发展和对外交流合作等方面作出突出贡献的非本市人士，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_84a2604601ac_1 : Rule :=
  ⟨"褒奖对本市经济社会发展和对外交流合作等方面作出突出贡献的非本市人士", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_84a2604601ac_1 (e : Point → Fact) :
    review check_84a2604601ac_1 e = .consistent ↔
    e (.aim check_84a2604601ac_1.purpose) = .yes ∧ e (.localFacts check_84a2604601ac_1.locality) = .yes ∧
    (∀ s ∈ check_84a2604601ac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_84a2604601ac_1.general, e (.general s) = .yes) :=
  consistent_iff check_84a2604601ac_1 e
example : tests check_84a2604601ac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第一条（节选）　为了加强对青山湖的保护，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_69694ad9599f_1 : Rule :=
  ⟨"加强对青山湖的保护", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_69694ad9599f_1 (e : Point → Fact) :
    review check_69694ad9599f_1 e = .consistent ↔
    e (.aim check_69694ad9599f_1.purpose) = .yes ∧ e (.localFacts check_69694ad9599f_1.locality) = .yes ∧
    (∀ s ∈ check_69694ad9599f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_69694ad9599f_1.general, e (.general s) = .yes) :=
  consistent_iff check_69694ad9599f_1 e
example : tests check_69694ad9599f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
