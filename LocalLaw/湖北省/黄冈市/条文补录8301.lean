import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，改善市容环境卫生，维护社会公共秩序，保障公民健康和人身安全，提高城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e9d04fe8975e_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，改善市容环境卫生，维护社会公共秩序，保障公民健康和人身安全，提高城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e9d04fe8975e_1 (e : Point → Fact) :
    review check_e9d04fe8975e_1 e = .consistent ↔
    e (.aim check_e9d04fe8975e_1.purpose) = .yes ∧ e (.localFacts check_e9d04fe8975e_1.locality) = .yes ∧
    (∀ s ∈ check_e9d04fe8975e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e9d04fe8975e_1.general, e (.general s) = .yes) :=
  consistent_iff check_e9d04fe8975e_1 e
example : tests check_e9d04fe8975e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第一条（节选）　为了优先发展城市公共交通，方便公众出行，规范城市公共交通秩序，保障运营安全，引导绿色发展，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_828faf43a59b_1 : Rule :=
  ⟨"优先发展城市公共交通，方便公众出行，规范城市公共交通秩序，保障运营安全，引导绿色发展", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_828faf43a59b_1 (e : Point → Fact) :
    review check_828faf43a59b_1 e = .consistent ↔
    e (.aim check_828faf43a59b_1.purpose) = .yes ∧ e (.localFacts check_828faf43a59b_1.locality) = .yes ∧
    (∀ s ∈ check_828faf43a59b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_828faf43a59b_1.general, e (.general s) = .yes) :=
  consistent_iff check_828faf43a59b_1 e
example : tests check_828faf43a59b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，鼓励与促进文明行为，提升公民文明素养和社会文明程度，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_32969c8180e7_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，鼓励与促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_32969c8180e7_1 (e : Point → Fact) :
    review check_32969c8180e7_1 e = .consistent ↔
    e (.aim check_32969c8180e7_1.purpose) = .yes ∧ e (.localFacts check_32969c8180e7_1.locality) = .yes ∧
    (∀ s ∈ check_32969c8180e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32969c8180e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_32969c8180e7_1 e
example : tests check_32969c8180e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第一条（节选）　为了加强城乡规划建设管理，有效治理违法建设，保障城乡规划有效实施，根据《中华人民共和国城乡规划法》《湖北省城乡规划条例》等法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3d4d48a10e05_1 : Rule :=
  ⟨"加强城乡规划建设管理，有效治理违法建设，保障城乡规划有效实施", ["中华人民共和国城乡规划法", "湖北省城乡规划条例"], some "等法律法规的规定", "结合本市实际"⟩
theorem rule_3d4d48a10e05_1 (e : Point → Fact) :
    review check_3d4d48a10e05_1 e = .consistent ↔
    e (.aim check_3d4d48a10e05_1.purpose) = .yes ∧ e (.localFacts check_3d4d48a10e05_1.locality) = .yes ∧
    (∀ s ∈ check_3d4d48a10e05_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3d4d48a10e05_1.general, e (.general s) = .yes) :=
  consistent_iff check_3d4d48a10e05_1 e
example : tests check_3d4d48a10e05_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
