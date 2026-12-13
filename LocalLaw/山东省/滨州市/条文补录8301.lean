import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第一条（节选）　为了规范供热用热行为，提高供热服务质量，维护供用热双方的合法权益，节约能源和资源，促进供热事业健康发展，根据《山东省供热条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5d7cb166ef77_1 : Rule :=
  ⟨"规范供热用热行为，提高供热服务质量，维护供用热双方的合法权益，节约能源和资源，促进供热事业健康发展", ["山东省供热条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_5d7cb166ef77_1 (e : Point → Fact) :
    review check_5d7cb166ef77_1 e = .consistent ↔
    e (.aim check_5d7cb166ef77_1.purpose) = .yes ∧ e (.localFacts check_5d7cb166ef77_1.locality) = .yes ∧
    (∀ s ∈ check_5d7cb166ef77_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5d7cb166ef77_1.general, e (.general s) = .yes) :=
  consistent_iff check_5d7cb166ef77_1 e
example : tests check_5d7cb166ef77_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第一条（节选）　为了加强城市景观风貌保护，提升城市品质，彰显滨州地域特色、历史文化、人文精神，根据有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6b1adc7dcc75_1 : Rule :=
  ⟨"加强城市景观风貌保护，提升城市品质，彰显滨州地域特色、历史文化、人文精神", [], some "有关法律法规规定", "结合本市实际"⟩
theorem rule_6b1adc7dcc75_1 (e : Point → Fact) :
    review check_6b1adc7dcc75_1 e = .consistent ↔
    e (.aim check_6b1adc7dcc75_1.purpose) = .yes ∧ e (.localFacts check_6b1adc7dcc75_1.locality) = .yes ∧
    (∀ s ∈ check_6b1adc7dcc75_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b1adc7dcc75_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b1adc7dcc75_1 e
example : tests check_6b1adc7dcc75_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第一条（节选）　为了加强城市绿地管理，美化城市环境，增进市民身心健康，推进生态文明建设，根据《城市绿化条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2047fc9d98bc_1 : Rule :=
  ⟨"加强城市绿地管理，美化城市环境，增进市民身心健康，推进生态文明建设", ["城市绿化条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_2047fc9d98bc_1 (e : Point → Fact) :
    review check_2047fc9d98bc_1 e = .consistent ↔
    e (.aim check_2047fc9d98bc_1.purpose) = .yes ∧ e (.localFacts check_2047fc9d98bc_1.locality) = .yes ∧
    (∀ s ∈ check_2047fc9d98bc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2047fc9d98bc_1.general, e (.general s) = .yes) :=
  consistent_iff check_2047fc9d98bc_1 e
example : tests check_2047fc9d98bc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范、引导和促进文明行为，提高市民素质和城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_381d90849260_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范、引导和促进文明行为，提高市民素质和城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_381d90849260_1 (e : Point → Fact) :
    review check_381d90849260_1 e = .consistent ↔
    e (.aim check_381d90849260_1.purpose) = .yes ∧ e (.localFacts check_381d90849260_1.locality) = .yes ∧
    (∀ s ∈ check_381d90849260_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_381d90849260_1.general, e (.general s) = .yes) :=
  consistent_iff check_381d90849260_1 e
example : tests check_381d90849260_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第一条（节选）　为了有效保护海岸带生态环境，加强海岸带综合管理，在经略海洋战略实施中合理利用海岸带资源，推进海洋生态文明建设，根据《中华人民共和国生态环境法典》《中华人民共和国海域使用管理法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f21cdff5701b_1 : Rule :=
  ⟨"有效保护海岸带生态环境，加强海岸带综合管理，在经略海洋战略实施中合理利用海岸带资源，推进海洋生态文明建设", ["中华人民共和国生态环境法典", "中华人民共和国海域使用管理法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f21cdff5701b_1 (e : Point → Fact) :
    review check_f21cdff5701b_1 e = .consistent ↔
    e (.aim check_f21cdff5701b_1.purpose) = .yes ∧ e (.localFacts check_f21cdff5701b_1.locality) = .yes ∧
    (∀ s ∈ check_f21cdff5701b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f21cdff5701b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f21cdff5701b_1 e
example : tests check_f21cdff5701b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文节选
第一条（节选）　为了规范社会心理服务工作，提升公众心理健康水平，培育自尊自信、理性平和、积极向上的社会心态，有效化解社会矛盾，推进社会治理现代化，实现社会安定和谐进步，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c22166a9042d_1 : Rule :=
  ⟨"规范社会心理服务工作，提升公众心理健康水平，培育自尊自信、理性平和、积极向上的社会心态，有效化解社会矛盾，推进社会治理现代化，实现社会安定和谐进步", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_c22166a9042d_1 (e : Point → Fact) :
    review check_c22166a9042d_1 e = .consistent ↔
    e (.aim check_c22166a9042d_1.purpose) = .yes ∧ e (.localFacts check_c22166a9042d_1.locality) = .yes ∧
    (∀ s ∈ check_c22166a9042d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c22166a9042d_1.general, e (.general s) = .yes) :=
  consistent_iff check_c22166a9042d_1 e
example : tests check_c22166a9042d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
