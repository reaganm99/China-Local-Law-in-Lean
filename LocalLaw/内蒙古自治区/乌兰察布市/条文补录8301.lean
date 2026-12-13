import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第一条（节选）　为了保护农业生态环境，防治农业面源污染，科学管理农用地膜，推进废旧农用地膜回收利用，促进农业可持续发展和美丽乡村建设，根据《中华人民共和国生态环境法典》、《内蒙古自治区农用薄膜污染防治条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_011a6b502191_1 : Rule :=
  ⟨"保护农业生态环境，防治农业面源污染，科学管理农用地膜，推进废旧农用地膜回收利用，促进农业可持续发展和美丽乡村建设", ["中华人民共和国生态环境法典", "内蒙古自治区农用薄膜污染防治条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_011a6b502191_1 (e : Point → Fact) :
    review check_011a6b502191_1 e = .consistent ↔
    e (.aim check_011a6b502191_1.purpose) = .yes ∧ e (.localFacts check_011a6b502191_1.locality) = .yes ∧
    (∀ s ∈ check_011a6b502191_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_011a6b502191_1.general, e (.general s) = .yes) :=
  consistent_iff check_011a6b502191_1 e
example : tests check_011a6b502191_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第一条（节选）　为了加强城乡规划管理，规范城乡建设行为，协调城乡空间布局，改善人居环境，促进全市城乡经济社会全面协调可持续发展，依据《中华人民共和国城乡规划法》《内蒙古自治区城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4e29d5ce8ad7_1 : Rule :=
  ⟨"加强城乡规划管理，规范城乡建设行为，协调城乡空间布局，改善人居环境，促进全市城乡经济社会全面协调可持续发展", ["中华人民共和国城乡规划法", "内蒙古自治区城乡规划条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_4e29d5ce8ad7_1 (e : Point → Fact) :
    review check_4e29d5ce8ad7_1 e = .consistent ↔
    e (.aim check_4e29d5ce8ad7_1.purpose) = .yes ∧ e (.localFacts check_4e29d5ce8ad7_1.locality) = .yes ∧
    (∀ s ∈ check_4e29d5ce8ad7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4e29d5ce8ad7_1.general, e (.general s) = .yes) :=
  consistent_iff check_4e29d5ce8ad7_1 e
example : tests check_4e29d5ce8ad7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第一条（节选）　为了保障见义勇为人员的合法权益，鼓励和支持见义勇为行为，营造见义勇为社会氛围，弘扬社会正气，培育和践行社会主义核心价值观，根据《内蒙古自治区见义勇为人员奖励和保护条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9905b1f4c055_1 : Rule :=
  ⟨"保障见义勇为人员的合法权益，鼓励和支持见义勇为行为，营造见义勇为社会氛围，弘扬社会正气，培育和践行社会主义核心价值观", ["内蒙古自治区见义勇为人员奖励和保护条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_9905b1f4c055_1 (e : Point → Fact) :
    review check_9905b1f4c055_1 e = .consistent ↔
    e (.aim check_9905b1f4c055_1.purpose) = .yes ∧ e (.localFacts check_9905b1f4c055_1.locality) = .yes ∧
    (∀ s ∈ check_9905b1f4c055_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9905b1f4c055_1.general, e (.general s) = .yes) :=
  consistent_iff check_9905b1f4c055_1 e
example : tests check_9905b1f4c055_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
