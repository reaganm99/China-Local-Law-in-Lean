import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_997e8192ec38_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_997e8192ec38_1 (e : Point → Fact) :
    review check_997e8192ec38_1 e = .consistent ↔
    e (.aim check_997e8192ec38_1.purpose) = .yes ∧ e (.localFacts check_997e8192ec38_1.locality) = .yes ∧
    (∀ s ∈ check_997e8192ec38_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_997e8192ec38_1.general, e (.general s) = .yes) :=
  consistent_iff check_997e8192ec38_1 e
example : tests check_997e8192ec38_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第一条（节选）　为了引导促进文明行为，治理不文明行为，提高文明行为促进工作的保障水平，提升公民文明素质和社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_32d176ff7408_1 : Rule :=
  ⟨"引导促进文明行为，治理不文明行为，提高文明行为促进工作的保障水平，提升公民文明素质和社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_32d176ff7408_1 (e : Point → Fact) :
    review check_32d176ff7408_1 e = .consistent ↔
    e (.aim check_32d176ff7408_1.purpose) = .yes ∧ e (.localFacts check_32d176ff7408_1.locality) = .yes ∧
    (∀ s ∈ check_32d176ff7408_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32d176ff7408_1.general, e (.general s) = .yes) :=
  consistent_iff check_32d176ff7408_1 e
example : tests check_32d176ff7408_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第一条（节选）　为了优化民营企业科技创新环境，激发民营企业科技创新活力，推动科技创新支撑和引领经济社会高质量发展，高水平建设国家创新型城市，根据《中华人民共和国科学技术进步法》《浙江省科学技术进步条例》《浙江省民营企业发展促进条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d245458ab8c0_1 : Rule :=
  ⟨"优化民营企业科技创新环境，激发民营企业科技创新活力，推动科技创新支撑和引领经济社会高质量发展，高水平建设国家创新型城市", ["中华人民共和国科学技术进步法", "浙江省科学技术进步条例", "浙江省民营企业发展促进条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_d245458ab8c0_1 (e : Point → Fact) :
    review check_d245458ab8c0_1 e = .consistent ↔
    e (.aim check_d245458ab8c0_1.purpose) = .yes ∧ e (.localFacts check_d245458ab8c0_1.locality) = .yes ∧
    (∀ s ∈ check_d245458ab8c0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d245458ab8c0_1.general, e (.general s) = .yes) :=
  consistent_iff check_d245458ab8c0_1 e
example : tests check_d245458ab8c0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第一条（节选）　为了加强永嘉昆曲保护，赓续南戏故里历史文脉，传承和弘扬优秀传统文化，根据《中华人民共和国非物质文化遗产法》《浙江省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_322ca1b35b72_1 : Rule :=
  ⟨"加强永嘉昆曲保护，赓续南戏故里历史文脉，传承和弘扬优秀传统文化", ["中华人民共和国非物质文化遗产法", "浙江省非物质文化遗产保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_322ca1b35b72_1 (e : Point → Fact) :
    review check_322ca1b35b72_1 e = .consistent ↔
    e (.aim check_322ca1b35b72_1.purpose) = .yes ∧ e (.localFacts check_322ca1b35b72_1.locality) = .yes ∧
    (∀ s ∈ check_322ca1b35b72_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_322ca1b35b72_1.general, e (.general s) = .yes) :=
  consistent_iff check_322ca1b35b72_1 e
example : tests check_322ca1b35b72_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第一条（节选）　为了规范生态环境服务行为，促进生态环境服务市场健康发展，推进生态文明建设，根据《中华人民共和国生态环境法典》《浙江省生态环境保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ab14418ded0d_1 : Rule :=
  ⟨"规范生态环境服务行为，促进生态环境服务市场健康发展，推进生态文明建设", ["中华人民共和国生态环境法典", "浙江省生态环境保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_ab14418ded0d_1 (e : Point → Fact) :
    review check_ab14418ded0d_1 e = .consistent ↔
    e (.aim check_ab14418ded0d_1.purpose) = .yes ∧ e (.localFacts check_ab14418ded0d_1.locality) = .yes ∧
    (∀ s ∈ check_ab14418ded0d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab14418ded0d_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab14418ded0d_1 e
example : tests check_ab14418ded0d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第一条（节选）　为了鼓励和褒奖在本市经济发展、社会进步、对外交流合作、提升形象和影响力等方面作出突出贡献的温州市外人士，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3539a86ca16b_1 : Rule :=
  ⟨"鼓励和褒奖在本市经济发展、社会进步、对外交流合作、提升形象和影响力等方面作出突出贡献的温州市外人士", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等有关规定", "结合本市实际"⟩
theorem rule_3539a86ca16b_1 (e : Point → Fact) :
    review check_3539a86ca16b_1 e = .consistent ↔
    e (.aim check_3539a86ca16b_1.purpose) = .yes ∧ e (.localFacts check_3539a86ca16b_1.locality) = .yes ∧
    (∀ s ∈ check_3539a86ca16b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3539a86ca16b_1.general, e (.general s) = .yes) :=
  consistent_iff check_3539a86ca16b_1 e
example : tests check_3539a86ca16b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
