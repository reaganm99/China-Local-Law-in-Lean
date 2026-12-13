import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第一条（节选）　为了创建干净整洁、文明有序、和谐美好的城乡人居环境，提升城市品位，促进乡村振兴，建设美丽临沧，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8ddda9670c42_1 : Rule :=
  ⟨"创建干净整洁、文明有序、和谐美好的城乡人居环境，提升城市品位，促进乡村振兴，建设美丽临沧", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_8ddda9670c42_1 (e : Point → Fact) :
    review check_8ddda9670c42_1 e = .consistent ↔
    e (.aim check_8ddda9670c42_1.purpose) = .yes ∧ e (.localFacts check_8ddda9670c42_1.locality) = .yes ∧
    (∀ s ∈ check_8ddda9670c42_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8ddda9670c42_1.general, e (.general s) = .yes) :=
  consistent_iff check_8ddda9670c42_1 e
example : tests check_8ddda9670c42_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第一条（节选）　为了加强网络餐饮服务食品安全监督管理，规范网络餐饮服务经营行为，保证网络餐饮食品安全，保障公众身体健康，根据《中华人民共和国食品安全法》、《中华人民共和国电子商务法》、《中华人民共和国食品安全法实施条例》等法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_15836e2851bd_1 : Rule :=
  ⟨"加强网络餐饮服务食品安全监督管理，规范网络餐饮服务经营行为，保证网络餐饮食品安全，保障公众身体健康", ["中华人民共和国食品安全法", "中华人民共和国电子商务法", "中华人民共和国食品安全法实施条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_15836e2851bd_1 (e : Point → Fact) :
    review check_15836e2851bd_1 e = .consistent ↔
    e (.aim check_15836e2851bd_1.purpose) = .yes ∧ e (.localFacts check_15836e2851bd_1.locality) = .yes ∧
    (∀ s ∈ check_15836e2851bd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_15836e2851bd_1.general, e (.general s) = .yes) :=
  consistent_iff check_15836e2851bd_1 e
example : tests check_15836e2851bd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
