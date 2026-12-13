import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第一条（节选）　为落实本溪生态立市战略，彰显城市特色，建设生态宜居城市，根据《中华人民共和国土地管理法》《中华人民共和国矿产资源法》《中华人民共和国森林法》《中华人民共和国环境保护法》《中华人民共和国城乡规划法》《中华人民共和国固体废物污染环境防治法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3672ba66ac04_1 : Rule :=
  ⟨"落实本溪生态立市战略，彰显城市特色，建设生态宜居城市", ["中华人民共和国土地管理法", "中华人民共和国矿产资源法", "中华人民共和国森林法", "中华人民共和国环境保护法", "中华人民共和国城乡规划法", "中华人民共和国固体废物污染环境防治法"], some "等法律法规", "结合本市实际"⟩
theorem rule_3672ba66ac04_1 (e : Point → Fact) :
    review check_3672ba66ac04_1 e = .consistent ↔
    e (.aim check_3672ba66ac04_1.purpose) = .yes ∧ e (.localFacts check_3672ba66ac04_1.locality) = .yes ∧
    (∀ s ∈ check_3672ba66ac04_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3672ba66ac04_1.general, e (.general s) = .yes) :=
  consistent_iff check_3672ba66ac04_1 e
example : tests check_3672ba66ac04_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第一条（节选）　为加强城市供热管理，规范供热行为，维护供用热双方的合法权益，根据《辽宁省城市供热条例》及有关法律法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d01c37a854c2_1 : Rule :=
  ⟨"加强城市供热管理，规范供热行为，维护供用热双方的合法权益", ["辽宁省城市供热条例"], some "及有关法律法规规定", "结合本市实际"⟩
theorem rule_d01c37a854c2_1 (e : Point → Fact) :
    review check_d01c37a854c2_1 e = .consistent ↔
    e (.aim check_d01c37a854c2_1.purpose) = .yes ∧ e (.localFacts check_d01c37a854c2_1.locality) = .yes ∧
    (∀ s ∈ check_d01c37a854c2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d01c37a854c2_1.general, e (.general s) = .yes) :=
  consistent_iff check_d01c37a854c2_1 e
example : tests check_d01c37a854c2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第一条（节选）　为了科学地制定城市规划，加强城市规划管理，保证城市规划的实施，根据《中华人民共和国城市规划法》和《辽宁省实施〈中华人民共和国城市规划法〉办法》及有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2665932de1b0_1 : Rule :=
  ⟨"科学地制定城市规划，加强城市规划管理，保证城市规划的实施", ["中华人民共和国城市规划法", "辽宁省实施〈中华人民共和国城市规划法〉办法"], some "及有关法律、法规", "结合本市实际"⟩
theorem rule_2665932de1b0_1 (e : Point → Fact) :
    review check_2665932de1b0_1 e = .consistent ↔
    e (.aim check_2665932de1b0_1.purpose) = .yes ∧ e (.localFacts check_2665932de1b0_1.locality) = .yes ∧
    (∀ s ∈ check_2665932de1b0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2665932de1b0_1.general, e (.general s) = .yes) :=
  consistent_iff check_2665932de1b0_1 e
example : tests check_2665932de1b0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_757fea11c5aa_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_757fea11c5aa_1 (e : Point → Fact) :
    review check_757fea11c5aa_1 e = .consistent ↔
    e (.aim check_757fea11c5aa_1.purpose) = .yes ∧ e (.localFacts check_757fea11c5aa_1.locality) = .yes ∧
    (∀ s ∈ check_757fea11c5aa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_757fea11c5aa_1.general, e (.general s) = .yes) :=
  consistent_iff check_757fea11c5aa_1 e
example : tests check_757fea11c5aa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第一条（节选）　为规范森林资源流转行为，保障流转双方当事人的合法权益，保护森林资源，促进林业可持续发展，根据《中华人民共和国森林法》《中华人民共和国土地承包法》等相关法律、法规，结合我市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f68e13a011d1_1 : Rule :=
  ⟨"规范森林资源流转行为，保障流转双方当事人的合法权益，保护森林资源，促进林业可持续发展", ["中华人民共和国森林法", "中华人民共和国土地承包法"], some "等相关法律、法规", "结合我市实际"⟩
theorem rule_f68e13a011d1_1 (e : Point → Fact) :
    review check_f68e13a011d1_1 e = .consistent ↔
    e (.aim check_f68e13a011d1_1.purpose) = .yes ∧ e (.localFacts check_f68e13a011d1_1.locality) = .yes ∧
    (∀ s ∈ check_f68e13a011d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f68e13a011d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_f68e13a011d1_1 e
example : tests check_f68e13a011d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第一条（节选）　为了加强森林采伐管理，及时更新采伐迹地，恢复和扩大森林资源，根据《中华人民共和国森林法》及有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fcf47e6b22a1_1 : Rule :=
  ⟨"加强森林采伐管理，及时更新采伐迹地，恢复和扩大森林资源", ["中华人民共和国森林法"], some "及有关法律法规", "结合本市实际"⟩
theorem rule_fcf47e6b22a1_1 (e : Point → Fact) :
    review check_fcf47e6b22a1_1 e = .consistent ↔
    e (.aim check_fcf47e6b22a1_1.purpose) = .yes ∧ e (.localFacts check_fcf47e6b22a1_1.locality) = .yes ∧
    (∀ s ∈ check_fcf47e6b22a1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fcf47e6b22a1_1.general, e (.general s) = .yes) :=
  consistent_iff check_fcf47e6b22a1_1 e
example : tests check_fcf47e6b22a1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第一条（节选）　为了维护残疾人合法权益，保障残疾人平等地充分参与社会生活，共享社会物质文化发展成果，根据《中华人民共和国残疾人保障法》《辽宁省实施〈中华人民共和国残疾人保障法〉办法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c08150552c65_1 : Rule :=
  ⟨"维护残疾人合法权益，保障残疾人平等地充分参与社会生活，共享社会物质文化发展成果", ["中华人民共和国残疾人保障法", "辽宁省实施〈中华人民共和国残疾人保障法〉办法"], some "等法律法规", "结合本市实际"⟩
theorem rule_c08150552c65_1 (e : Point → Fact) :
    review check_c08150552c65_1 e = .consistent ↔
    e (.aim check_c08150552c65_1.purpose) = .yes ∧ e (.localFacts check_c08150552c65_1.locality) = .yes ∧
    (∀ s ∈ check_c08150552c65_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c08150552c65_1.general, e (.general s) = .yes) :=
  consistent_iff check_c08150552c65_1 e
example : tests check_c08150552c65_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第一条（节选）　为了加强红色资源的保护和传承，弘扬抗联精神，赓续红色血脉，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1358dffe842e_1 : Rule :=
  ⟨"加强红色资源的保护和传承，弘扬抗联精神，赓续红色血脉，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_1358dffe842e_1 (e : Point → Fact) :
    review check_1358dffe842e_1 e = .consistent ↔
    e (.aim check_1358dffe842e_1.purpose) = .yes ∧ e (.localFacts check_1358dffe842e_1.locality) = .yes ∧
    (∀ s ∈ check_1358dffe842e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1358dffe842e_1.general, e (.general s) = .yes) :=
  consistent_iff check_1358dffe842e_1 e
example : tests check_1358dffe842e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
