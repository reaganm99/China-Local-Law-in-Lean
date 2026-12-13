import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第一条（节选）　为了保障全民阅读权利，培养全民阅读习惯，提高全民阅读能力，推动文明城市和文化强市建设，根据《中华人民共和国公共文化服务保障法》《中华人民共和国公共图书馆法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0c6c2b6f14c4_1 : Rule :=
  ⟨"保障全民阅读权利，培养全民阅读习惯，提高全民阅读能力，推动文明城市和文化强市建设", ["中华人民共和国公共文化服务保障法", "中华人民共和国公共图书馆法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0c6c2b6f14c4_1 (e : Point → Fact) :
    review check_0c6c2b6f14c4_1 e = .consistent ↔
    e (.aim check_0c6c2b6f14c4_1.purpose) = .yes ∧ e (.localFacts check_0c6c2b6f14c4_1.locality) = .yes ∧
    (∀ s ∈ check_0c6c2b6f14c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0c6c2b6f14c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_0c6c2b6f14c4_1 e
example : tests check_0c6c2b6f14c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第一条（节选）　为了规范养犬行为，保障公民人身安全，维护社会公共秩序，改善市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_65ac9a69cffc_1 : Rule :=
  ⟨"规范养犬行为，保障公民人身安全，维护社会公共秩序，改善市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_65ac9a69cffc_1 (e : Point → Fact) :
    review check_65ac9a69cffc_1 e = .consistent ↔
    e (.aim check_65ac9a69cffc_1.purpose) = .yes ∧ e (.localFacts check_65ac9a69cffc_1.locality) = .yes ∧
    (∀ s ∈ check_65ac9a69cffc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_65ac9a69cffc_1.general, e (.general s) = .yes) :=
  consistent_iff check_65ac9a69cffc_1 e
example : tests check_65ac9a69cffc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《烟台市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
原文节选
第一条（节选）　为了规范客运出租汽车经营服务行为，维护客运出租汽车市场秩序，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_d84e3e4c5e29_1 : Rule :=
  ⟨"规范客运出租汽车经营服务行为，维护客运出租汽车市场秩序，促进客运出租汽车行业健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d84e3e4c5e29_1 (e : Point → Fact) :
    review check_d84e3e4c5e29_1 e = .consistent ↔
    e (.aim check_d84e3e4c5e29_1.purpose) = .yes ∧ e (.localFacts check_d84e3e4c5e29_1.locality) = .yes ∧
    (∀ s ∈ check_d84e3e4c5e29_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d84e3e4c5e29_1.general, e (.general s) = .yes) :=
  consistent_iff check_d84e3e4c5e29_1 e
example : tests check_d84e3e4c5e29_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b4325cb4e769_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b4325cb4e769_1 (e : Point → Fact) :
    review check_b4325cb4e769_1 e = .consistent ↔
    e (.aim check_b4325cb4e769_1.purpose) = .yes ∧ e (.localFacts check_b4325cb4e769_1.locality) = .yes ∧
    (∀ s ∈ check_b4325cb4e769_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b4325cb4e769_1.general, e (.general s) = .yes) :=
  consistent_iff check_b4325cb4e769_1 e
example : tests check_b4325cb4e769_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第一条（节选）　为了加快推进海绵城市建设，规范海绵城市建设管理，涵养水资源，保护和改善城市生态环境，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_dc5d019adc77_1 : Rule :=
  ⟨"加快推进海绵城市建设，规范海绵城市建设管理，涵养水资源，保护和改善城市生态环境", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_dc5d019adc77_1 (e : Point → Fact) :
    review check_dc5d019adc77_1 e = .consistent ↔
    e (.aim check_dc5d019adc77_1.purpose) = .yes ∧ e (.localFacts check_dc5d019adc77_1.locality) = .yes ∧
    (∀ s ∈ check_dc5d019adc77_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dc5d019adc77_1.general, e (.general s) = .yes) :=
  consistent_iff check_dc5d019adc77_1 e
example : tests check_dc5d019adc77_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
