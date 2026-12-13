import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第一条（节选）　为了加强和规范人大代表联络站工作，践行全过程人民民主，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_599152f2ac93_1 : Rule :=
  ⟨"加强和规范人大代表联络站工作，践行全过程人民民主", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_599152f2ac93_1 (e : Point → Fact) :
    review check_599152f2ac93_1 e = .consistent ↔
    e (.aim check_599152f2ac93_1.purpose) = .yes ∧ e (.localFacts check_599152f2ac93_1.locality) = .yes ∧
    (∀ s ∈ check_599152f2ac93_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_599152f2ac93_1.general, e (.general s) = .yes) :=
  consistent_iff check_599152f2ac93_1 e
example : tests check_599152f2ac93_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，引导文明养犬，保障公民健康和人身安全，维护社会公共秩序和环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_19c6fb9332c4_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，引导文明养犬，保障公民健康和人身安全，维护社会公共秩序和环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_19c6fb9332c4_1 (e : Point → Fact) :
    review check_19c6fb9332c4_1 e = .consistent ↔
    e (.aim check_19c6fb9332c4_1.purpose) = .yes ∧ e (.localFacts check_19c6fb9332c4_1.locality) = .yes ∧
    (∀ s ∈ check_19c6fb9332c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_19c6fb9332c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_19c6fb9332c4_1 e
example : tests check_19c6fb9332c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第一条（节选）　为了促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_96feec3a0e45_1 : Rule :=
  ⟨"促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_96feec3a0e45_1 (e : Point → Fact) :
    review check_96feec3a0e45_1 e = .consistent ↔
    e (.aim check_96feec3a0e45_1.purpose) = .yes ∧ e (.localFacts check_96feec3a0e45_1.locality) = .yes ∧
    (∀ s ∈ check_96feec3a0e45_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_96feec3a0e45_1.general, e (.general s) = .yes) :=
  consistent_iff check_96feec3a0e45_1 e
example : tests check_96feec3a0e45_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第一条（节选）　为了预防和减少矛盾纠纷，促进和规范矛盾纠纷多元化解，保障当事人合法权益，维护社会和谐稳定，推动社会治理体系和治理能力现代化，高水平建设平安衢州，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f84fb5fab109_1 : Rule :=
  ⟨"预防和减少矛盾纠纷，促进和规范矛盾纠纷多元化解，保障当事人合法权益，维护社会和谐稳定，推动社会治理体系和治理能力现代化，高水平建设平安衢州", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f84fb5fab109_1 (e : Point → Fact) :
    review check_f84fb5fab109_1 e = .consistent ↔
    e (.aim check_f84fb5fab109_1.purpose) = .yes ∧ e (.localFacts check_f84fb5fab109_1.locality) = .yes ∧
    (∀ s ∈ check_f84fb5fab109_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f84fb5fab109_1.general, e (.general s) = .yes) :=
  consistent_iff check_f84fb5fab109_1 e
example : tests check_f84fb5fab109_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第一条（节选）　为了促进职业学校与企业的合作，深化产教融合、科教融汇，培养高素质技术技能人才，促进高质量就业创业，助力四省边际公共服务桥头堡建设，根据《中华人民共和国职业教育法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0bf9c85e0836_1 : Rule :=
  ⟨"促进职业学校与企业的合作，深化产教融合、科教融汇，培养高素质技术技能人才，促进高质量就业创业，助力四省边际公共服务桥头堡建设", ["中华人民共和国职业教育法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_0bf9c85e0836_1 (e : Point → Fact) :
    review check_0bf9c85e0836_1 e = .consistent ↔
    e (.aim check_0bf9c85e0836_1.purpose) = .yes ∧ e (.localFacts check_0bf9c85e0836_1.locality) = .yes ∧
    (∀ s ∈ check_0bf9c85e0836_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0bf9c85e0836_1.general, e (.general s) = .yes) :=
  consistent_iff check_0bf9c85e0836_1 e
example : tests check_0bf9c85e0836_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
