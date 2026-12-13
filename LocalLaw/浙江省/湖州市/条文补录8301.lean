import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第一条（节选）　为了促进乡村旅游高质量发展，助力乡村全面振兴，加快城乡融合发展，推动城乡共同富裕，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3e788260db51_1 : Rule :=
  ⟨"促进乡村旅游高质量发展，助力乡村全面振兴，加快城乡融合发展，推动城乡共同富裕", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3e788260db51_1 (e : Point → Fact) :
    review check_3e788260db51_1 e = .consistent ↔
    e (.aim check_3e788260db51_1.purpose) = .yes ∧ e (.localFacts check_3e788260db51_1.locality) = .yes ∧
    (∀ s ∈ check_3e788260db51_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3e788260db51_1.general, e (.general s) = .yes) :=
  consistent_iff check_3e788260db51_1 e
example : tests check_3e788260db51_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，改善城乡环境卫生，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_cc49ff1c59b4_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会公共秩序，改善城乡环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_cc49ff1c59b4_1 (e : Point → Fact) :
    review check_cc49ff1c59b4_1 e = .consistent ↔
    e (.aim check_cc49ff1c59b4_1.purpose) = .yes ∧ e (.localFacts check_cc49ff1c59b4_1.locality) = .yes ∧
    (∀ s ∈ check_cc49ff1c59b4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cc49ff1c59b4_1.general, e (.general s) = .yes) :=
  consistent_iff check_cc49ff1c59b4_1 e
example : tests check_cc49ff1c59b4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第一条（节选）　为了规范客运出租汽车经营行为，保障乘客、驾驶员和经营者的合法权益，促进客运出租汽车行业健康发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7a0e1e066337_1 : Rule :=
  ⟨"规范客运出租汽车经营行为，保障乘客、驾驶员和经营者的合法权益，促进客运出租汽车行业健康发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7a0e1e066337_1 (e : Point → Fact) :
    review check_7a0e1e066337_1 e = .consistent ↔
    e (.aim check_7a0e1e066337_1.purpose) = .yes ∧ e (.localFacts check_7a0e1e066337_1.locality) = .yes ∧
    (∀ s ∈ check_7a0e1e066337_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7a0e1e066337_1.general, e (.general s) = .yes) :=
  consistent_iff check_7a0e1e066337_1 e
example : tests check_7a0e1e066337_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第一条（节选）　为了规范和促进居家养老服务，缩小城乡养老服务差距，满足日益增长的养老服务需求，根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0f1d40b64078_1 : Rule :=
  ⟨"规范和促进居家养老服务，缩小城乡养老服务差距，满足日益增长的养老服务需求", ["中华人民共和国老年人权益保障法", "浙江省社会养老服务促进条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0f1d40b64078_1 (e : Point → Fact) :
    review check_0f1d40b64078_1 e = .consistent ↔
    e (.aim check_0f1d40b64078_1.purpose) = .yes ∧ e (.localFacts check_0f1d40b64078_1.locality) = .yes ∧
    (∀ s ∈ check_0f1d40b64078_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0f1d40b64078_1.general, e (.general s) = .yes) :=
  consistent_iff check_0f1d40b64078_1 e
example : tests check_0f1d40b64078_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第一条（节选）　为了促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e82a6e792077_1 : Rule :=
  ⟨"促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_e82a6e792077_1 (e : Point → Fact) :
    review check_e82a6e792077_1 e = .consistent ↔
    e (.aim check_e82a6e792077_1.purpose) = .yes ∧ e (.localFacts check_e82a6e792077_1.locality) = .yes ∧
    (∀ s ∈ check_e82a6e792077_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e82a6e792077_1.general, e (.general s) = .yes) :=
  consistent_iff check_e82a6e792077_1 e
example : tests check_e82a6e792077_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第一条（节选）　为了促进智能网联车辆产业高质量发展，推动创新应用，强化安全保障，加快培育新质生产力，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_88b65eb38de8_1 : Rule :=
  ⟨"促进智能网联车辆产业高质量发展，推动创新应用，强化安全保障，加快培育新质生产力", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_88b65eb38de8_1 (e : Point → Fact) :
    review check_88b65eb38de8_1 e = .consistent ↔
    e (.aim check_88b65eb38de8_1.purpose) = .yes ∧ e (.localFacts check_88b65eb38de8_1.locality) = .yes ∧
    (∀ s ∈ check_88b65eb38de8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88b65eb38de8_1.general, e (.general s) = .yes) :=
  consistent_iff check_88b65eb38de8_1 e
example : tests check_88b65eb38de8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第一条（节选）　为了高质量发展建设生态文明典范城市，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8e345b48dcf6_1 : Rule :=
  ⟨"高质量发展建设生态文明典范城市", ["中华人民共和国生态环境法典"], some "等法律、法规", "结合本市实际"⟩
theorem rule_8e345b48dcf6_1 (e : Point → Fact) :
    review check_8e345b48dcf6_1 e = .consistent ↔
    e (.aim check_8e345b48dcf6_1.purpose) = .yes ∧ e (.localFacts check_8e345b48dcf6_1.locality) = .yes ∧
    (∀ s ∈ check_8e345b48dcf6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8e345b48dcf6_1.general, e (.general s) = .yes) :=
  consistent_iff check_8e345b48dcf6_1 e
example : tests check_8e345b48dcf6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第一条（节选）　为了规范美丽乡村建设行为，建设生态宜居的美丽乡村，促进农村可持续发展，推动乡村全面振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc287a6484ac_1 : Rule :=
  ⟨"规范美丽乡村建设行为，建设生态宜居的美丽乡村，促进农村可持续发展，推动乡村全面振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_bc287a6484ac_1 (e : Point → Fact) :
    review check_bc287a6484ac_1 e = .consistent ↔
    e (.aim check_bc287a6484ac_1.purpose) = .yes ∧ e (.localFacts check_bc287a6484ac_1.locality) = .yes ∧
    (∀ s ∈ check_bc287a6484ac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc287a6484ac_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc287a6484ac_1 e
example : tests check_bc287a6484ac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
