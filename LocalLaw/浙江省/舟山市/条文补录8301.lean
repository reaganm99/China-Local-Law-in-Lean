import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，改善城乡环境卫生，维护公共秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_771c48d5516c_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，改善城乡环境卫生，维护公共秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_771c48d5516c_1 (e : Point → Fact) :
    review check_771c48d5516c_1 e = .consistent ↔
    e (.aim check_771c48d5516c_1.purpose) = .yes ∧ e (.localFacts check_771c48d5516c_1.locality) = .yes ∧
    (∀ s ∈ check_771c48d5516c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_771c48d5516c_1.general, e (.general s) = .yes) :=
  consistent_iff check_771c48d5516c_1 e
example : tests check_771c48d5516c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第一条（节选）　为了规范客运出租汽车经营服务行为，保障经营者、驾驶员和乘客等相关各方的合法权益，促进行业健康发展，根据《浙江省道路运输条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f6201bbfb285_1 : Rule :=
  ⟨"规范客运出租汽车经营服务行为，保障经营者、驾驶员和乘客等相关各方的合法权益，促进行业健康发展", ["浙江省道路运输条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_f6201bbfb285_1 (e : Point → Fact) :
    review check_f6201bbfb285_1 e = .consistent ↔
    e (.aim check_f6201bbfb285_1.purpose) = .yes ∧ e (.localFacts check_f6201bbfb285_1.locality) = .yes ∧
    (∀ s ∈ check_f6201bbfb285_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f6201bbfb285_1.general, e (.general s) = .yes) :=
  consistent_iff check_f6201bbfb285_1 e
example : tests check_f6201bbfb285_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第一条（节选）　为了引导和规范文明行为，践行社会主义核心价值观，促进文明建设，推动社会进步，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_93f0a4f444e3_1 : Rule :=
  ⟨"引导和规范文明行为，践行社会主义核心价值观，促进文明建设，推动社会进步", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_93f0a4f444e3_1 (e : Point → Fact) :
    review check_93f0a4f444e3_1 e = .consistent ↔
    e (.aim check_93f0a4f444e3_1.purpose) = .yes ∧ e (.localFacts check_93f0a4f444e3_1.locality) = .yes ∧
    (∀ s ∈ check_93f0a4f444e3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_93f0a4f444e3_1.general, e (.general s) = .yes) :=
  consistent_iff check_93f0a4f444e3_1 e
example : tests check_93f0a4f444e3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
