import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第一条（节选）　为了加强城市地下管线管理，合理利用地下空间，规范地下管线工程建设行为，保障地下管线运行安全，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《建设工程质量管理条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cb9c55c4cc90_1 : Rule :=
  ⟨"加强城市地下管线管理，合理利用地下空间，规范地下管线工程建设行为，保障地下管线运行安全", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "建设工程质量管理条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_cb9c55c4cc90_1 (e : Point → Fact) :
    review check_cb9c55c4cc90_1 e = .consistent ↔
    e (.aim check_cb9c55c4cc90_1.purpose) = .yes ∧ e (.localFacts check_cb9c55c4cc90_1.locality) = .yes ∧
    (∀ s ∈ check_cb9c55c4cc90_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cb9c55c4cc90_1.general, e (.general s) = .yes) :=
  consistent_iff check_cb9c55c4cc90_1 e
example : tests check_cb9c55c4cc90_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第一条（节选）　为了引导和促进文明行为，践行社会主义核心价值观，推动社会进步，建设文明瓷都，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_1a007cf594d0_1 : Rule :=
  ⟨"引导和促进文明行为，践行社会主义核心价值观，推动社会进步，建设文明瓷都", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_1a007cf594d0_1 (e : Point → Fact) :
    review check_1a007cf594d0_1 e = .consistent ↔
    e (.aim check_1a007cf594d0_1.purpose) = .yes ∧ e (.localFacts check_1a007cf594d0_1.locality) = .yes ∧
    (∀ s ∈ check_1a007cf594d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1a007cf594d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_1a007cf594d0_1 e
example : tests check_1a007cf594d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《景德镇市瓷业文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3b34f2c0dd6
原文节选
第一条（节选）　为了加强景德镇市瓷业文化遗产的保护管理，维护瓷业文化遗产的真实性和完整性，建好景德镇国家陶瓷文化传承创新试验区，打造对外文化交流新平台，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《江西省文物保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_aead137d30ba_1 : Rule :=
  ⟨"加强景德镇市瓷业文化遗产的保护管理，维护瓷业文化遗产的真实性和完整性，建好景德镇国家陶瓷文化传承创新试验区，打造对外文化交流新平台", ["中华人民共和国文物保护法", "中华人民共和国非物质文化遗产法", "江西省文物保护条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_aead137d30ba_1 (e : Point → Fact) :
    review check_aead137d30ba_1 e = .consistent ↔
    e (.aim check_aead137d30ba_1.purpose) = .yes ∧ e (.localFacts check_aead137d30ba_1.locality) = .yes ∧
    (∀ s ∈ check_aead137d30ba_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aead137d30ba_1.general, e (.general s) = .yes) :=
  consistent_iff check_aead137d30ba_1 e
example : tests check_aead137d30ba_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
