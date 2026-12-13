import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第一条（节选）　为防止餐饮浪费，保障粮食安全，倡导文明、健康饮食文化，弘扬中华民族崇节尚俭传统美德，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》等法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_c455d5cc0af8_1 : Rule :=
  ⟨"防止餐饮浪费，保障粮食安全，倡导文明、健康饮食文化，弘扬中华民族崇节尚俭传统美德，践行社会主义核心价值观", ["中华人民共和国反食品浪费法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c455d5cc0af8_1 (e : Point → Fact) :
    review check_c455d5cc0af8_1 e = .consistent ↔
    e (.aim check_c455d5cc0af8_1.purpose) = .yes ∧ e (.localFacts check_c455d5cc0af8_1.locality) = .yes ∧
    (∀ s ∈ check_c455d5cc0af8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c455d5cc0af8_1.general, e (.general s) = .yes) :=
  consistent_iff check_c455d5cc0af8_1 e
example : tests check_c455d5cc0af8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第一条（节选）　为了加强城市文明养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8bed1bcc9ebe_1 : Rule :=
  ⟨"加强城市文明养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_8bed1bcc9ebe_1 (e : Point → Fact) :
    review check_8bed1bcc9ebe_1 e = .consistent ↔
    e (.aim check_8bed1bcc9ebe_1.purpose) = .yes ∧ e (.localFacts check_8bed1bcc9ebe_1.locality) = .yes ∧
    (∀ s ∈ check_8bed1bcc9ebe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8bed1bcc9ebe_1.general, e (.general s) = .yes) :=
  consistent_iff check_8bed1bcc9ebe_1 e
example : tests check_8bed1bcc9ebe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养与社会文明水平，建设文明安康，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a08ed858e78d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养与社会文明水平，建设文明安康", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a08ed858e78d_1 (e : Point → Fact) :
    review check_a08ed858e78d_1 e = .consistent ↔
    e (.aim check_a08ed858e78d_1.purpose) = .yes ∧ e (.localFacts check_a08ed858e78d_1.locality) = .yes ∧
    (∀ s ∈ check_a08ed858e78d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a08ed858e78d_1.general, e (.general s) = .yes) :=
  consistent_iff check_a08ed858e78d_1 e
example : tests check_a08ed858e78d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第一条（节选）　为了加强机动车停车管理，科学配置停车资源，规范停车秩序，满足人民群众合理停车需求，助推城市高质量发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_70263bde4585_1 : Rule :=
  ⟨"加强机动车停车管理，科学配置停车资源，规范停车秩序，满足人民群众合理停车需求，助推城市高质量发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_70263bde4585_1 (e : Point → Fact) :
    review check_70263bde4585_1 e = .consistent ↔
    e (.aim check_70263bde4585_1.purpose) = .yes ∧ e (.localFacts check_70263bde4585_1.locality) = .yes ∧
    (∀ s ∈ check_70263bde4585_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_70263bde4585_1.general, e (.general s) = .yes) :=
  consistent_iff check_70263bde4585_1 e
example : tests check_70263bde4585_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第一条（节选）　为了加强汉阴凤堰梯田保护与利用，赓续当地传统文化生态，推进人与自然和谐共生，促进汉阴凤堰梯田可持续发展，根据《中华人民共和国文物保护法》《中华人民共和国土地管理法》《中华人民共和国水法》和《陕西省秦岭生态环境保护条例》等有关法律法规，结合本地实际，制定本条例。
制定目的与混合依据核对
-/
def check_f31e7a2909a0_1 : Rule :=
  ⟨"加强汉阴凤堰梯田保护与利用，赓续当地传统文化生态，推进人与自然和谐共生，促进汉阴凤堰梯田可持续发展", ["中华人民共和国文物保护法", "中华人民共和国土地管理法", "中华人民共和国水法", "陕西省秦岭生态环境保护条例"], some "等有关法律法规", "结合本地实际"⟩
theorem rule_f31e7a2909a0_1 (e : Point → Fact) :
    review check_f31e7a2909a0_1 e = .consistent ↔
    e (.aim check_f31e7a2909a0_1.purpose) = .yes ∧ e (.localFacts check_f31e7a2909a0_1.locality) = .yes ∧
    (∀ s ∈ check_f31e7a2909a0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f31e7a2909a0_1.general, e (.general s) = .yes) :=
  consistent_iff check_f31e7a2909a0_1 e
example : tests check_f31e7a2909a0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安康市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c
原文节选
第一条（节选）　为深入践行习近平生态文明思想，促进生态文明建设，推进高质量发展，建设美丽安康，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5d7e0c0b3893_1 : Rule :=
  ⟨"深入践行习近平生态文明思想，促进生态文明建设，推进高质量发展，建设美丽安康", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_5d7e0c0b3893_1 (e : Point → Fact) :
    review check_5d7e0c0b3893_1 e = .consistent ↔
    e (.aim check_5d7e0c0b3893_1.purpose) = .yes ∧ e (.localFacts check_5d7e0c0b3893_1.locality) = .yes ∧
    (∀ s ∈ check_5d7e0c0b3893_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5d7e0c0b3893_1.general, e (.general s) = .yes) :=
  consistent_iff check_5d7e0c0b3893_1 e
example : tests check_5d7e0c0b3893_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安康市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30
原文节选
第一条（节选）　为了保护传承发展陕南民歌，弘扬中华优秀传统文化，践行社会主义核心价值观，根据《中华人民共和国非物质文化遗产法》、《中华人民共和国公共文化服务保障法》、《陕西省非物质文化遗产条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_335dc8225a58_1 : Rule :=
  ⟨"保护传承发展陕南民歌，弘扬中华优秀传统文化，践行社会主义核心价值观", ["中华人民共和国非物质文化遗产法", "中华人民共和国公共文化服务保障法", "陕西省非物质文化遗产条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_335dc8225a58_1 (e : Point → Fact) :
    review check_335dc8225a58_1 e = .consistent ↔
    e (.aim check_335dc8225a58_1.purpose) = .yes ∧ e (.localFacts check_335dc8225a58_1.locality) = .yes ∧
    (∀ s ∈ check_335dc8225a58_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_335dc8225a58_1.general, e (.general s) = .yes) :=
  consistent_iff check_335dc8225a58_1 e
example : tests check_335dc8225a58_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
