import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第一条（节选）　为了加强城市地下管线管理，合理利用地下空间资源，规范地下管线工程建设行为，保障地下管线运行安全，根据有关法律、法规，结合宜宾市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5791222809b9_1 : Rule :=
  ⟨"加强城市地下管线管理，合理利用地下空间资源，规范地下管线工程建设行为，保障地下管线运行安全", [], some "有关法律、法规", "结合宜宾市实际"⟩
theorem rule_5791222809b9_1 (e : Point → Fact) :
    review check_5791222809b9_1 e = .consistent ↔
    e (.aim check_5791222809b9_1.purpose) = .yes ∧ e (.localFacts check_5791222809b9_1.locality) = .yes ∧
    (∀ s ∈ check_5791222809b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5791222809b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_5791222809b9_1 e
example : tests check_5791222809b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第一条（节选）　为了贯彻落实习近平生态文明思想，改善生态环境，美化人居环境，增进人民身心健康，根据相关法律法规，结合宜宾市实际，制定本条例。
制定目的与概括依据核对
-/
def check_861b96fa9ff0_1 : Rule :=
  ⟨"贯彻落实习近平生态文明思想，改善生态环境，美化人居环境，增进人民身心健康", [], some "相关法律法规", "结合宜宾市实际"⟩
theorem rule_861b96fa9ff0_1 (e : Point → Fact) :
    review check_861b96fa9ff0_1 e = .consistent ↔
    e (.aim check_861b96fa9ff0_1.purpose) = .yes ∧ e (.localFacts check_861b96fa9ff0_1.locality) = .yes ∧
    (∀ s ∈ check_861b96fa9ff0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_861b96fa9ff0_1.general, e (.general s) = .yes) :=
  consistent_iff check_861b96fa9ff0_1 e
example : tests check_861b96fa9ff0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提升公民文明素养与社会文明程度，厚植基层社会治理基础，根据有关法律、法规，结合宜宾市实际，制定本条例。
制定目的与概括依据核对
-/
def check_614c6c0a2801_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，提升公民文明素养与社会文明程度，厚植基层社会治理基础", [], some "有关法律、法规", "结合宜宾市实际"⟩
theorem rule_614c6c0a2801_1 (e : Point → Fact) :
    review check_614c6c0a2801_1 e = .consistent ↔
    e (.aim check_614c6c0a2801_1.purpose) = .yes ∧ e (.localFacts check_614c6c0a2801_1.locality) = .yes ∧
    (∀ s ∈ check_614c6c0a2801_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_614c6c0a2801_1.general, e (.general s) = .yes) :=
  consistent_iff check_614c6c0a2801_1 e
example : tests check_614c6c0a2801_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市水生态、涵养水资源，提升城市排水防涝能力，推动城市高质量发展，筑牢长江上游生态屏障，根据有关法律法规规定，结合宜宾市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc812ecb41d5_1 : Rule :=
  ⟨"规范海绵城市建设管理，保护和改善城市水生态、涵养水资源，提升城市排水防涝能力，推动城市高质量发展，筑牢长江上游生态屏障", [], some "有关法律法规规定", "结合宜宾市实际"⟩
theorem rule_bc812ecb41d5_1 (e : Point → Fact) :
    review check_bc812ecb41d5_1 e = .consistent ↔
    e (.aim check_bc812ecb41d5_1.purpose) = .yes ∧ e (.localFacts check_bc812ecb41d5_1.locality) = .yes ∧
    (∀ s ∈ check_bc812ecb41d5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc812ecb41d5_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc812ecb41d5_1 e
example : tests check_bc812ecb41d5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第一条（节选）　为了加强宜宾茶文化保护，彰显早茶之乡、川红故里独特地理人文特色，促进宜宾茶产业高质量发展，根据《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规，结合宜宾市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e092c89d0bea_1 : Rule :=
  ⟨"加强宜宾茶文化保护，彰显早茶之乡、川红故里独特地理人文特色，促进宜宾茶产业高质量发展", ["中华人民共和国文物保护法", "中华人民共和国非物质文化遗产法"], some "等法律、法规", "结合宜宾市实际"⟩
theorem rule_e092c89d0bea_1 (e : Point → Fact) :
    review check_e092c89d0bea_1 e = .consistent ↔
    e (.aim check_e092c89d0bea_1.purpose) = .yes ∧ e (.localFacts check_e092c89d0bea_1.locality) = .yes ∧
    (∀ s ∈ check_e092c89d0bea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e092c89d0bea_1.general, e (.general s) = .yes) :=
  consistent_iff check_e092c89d0bea_1 e
example : tests check_e092c89d0bea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
