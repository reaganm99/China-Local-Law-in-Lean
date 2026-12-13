import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第一条（节选）　为了促进乡村旅游高质量发展，助力乡村全面振兴，根据《中华人民共和国青藏高原生态保护法》、《中华人民共和国黄河保护法》、《中华人民共和国旅游法》、《中华人民共和国乡村振兴促进法》和《青海省旅游条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_63da0db82e1a_1 : Rule :=
  ⟨"促进乡村旅游高质量发展，助力乡村全面振兴", ["中华人民共和国青藏高原生态保护法", "中华人民共和国黄河保护法", "中华人民共和国旅游法", "中华人民共和国乡村振兴促进法", "青海省旅游条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_63da0db82e1a_1 (e : Point → Fact) :
    review check_63da0db82e1a_1 e = .consistent ↔
    e (.aim check_63da0db82e1a_1.purpose) = .yes ∧ e (.localFacts check_63da0db82e1a_1.locality) = .yes ∧
    (∀ s ∈ check_63da0db82e1a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_63da0db82e1a_1.general, e (.general s) = .yes) :=
  consistent_iff check_63da0db82e1a_1 e
example : tests check_63da0db82e1a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
原文节选
第一条（节选）　为了提高全民义务植树意识，树立生态文明理念，保护和改善生态环境，根据《中华人民共和国森林法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6ff530eceab7_1 : Rule :=
  ⟨"提高全民义务植树意识，树立生态文明理念，保护和改善生态环境", ["中华人民共和国森林法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_6ff530eceab7_1 (e : Point → Fact) :
    review check_6ff530eceab7_1 e = .consistent ↔
    e (.aim check_6ff530eceab7_1.purpose) = .yes ∧ e (.localFacts check_6ff530eceab7_1.locality) = .yes ∧
    (∀ s ∈ check_6ff530eceab7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6ff530eceab7_1.general, e (.general s) = .yes) :=
  consistent_iff check_6ff530eceab7_1 e
example : tests check_6ff530eceab7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第一条（节选）　为了规范城市地下综合管廊的规划、建设与管理，集约利用城市土地和优化地下空间，保障城市地下管线安全运行，提高城市综合承载能力，根据《中华人民共和国城乡规划法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b49acdd4bc7e_1 : Rule :=
  ⟨"规范城市地下综合管廊的规划、建设与管理，集约利用城市土地和优化地下空间，保障城市地下管线安全运行，提高城市综合承载能力", ["中华人民共和国城乡规划法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_b49acdd4bc7e_1 (e : Point → Fact) :
    review check_b49acdd4bc7e_1 e = .consistent ↔
    e (.aim check_b49acdd4bc7e_1.purpose) = .yes ∧ e (.localFacts check_b49acdd4bc7e_1.locality) = .yes ∧
    (∀ s ∈ check_b49acdd4bc7e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b49acdd4bc7e_1.general, e (.general s) = .yes) :=
  consistent_iff check_b49acdd4bc7e_1 e
example : tests check_b49acdd4bc7e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，创建整洁有序、文明和谐、宜居宜业宜游的城市环境，推进城市治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_acc75c4018f7_1 : Rule :=
  ⟨"规范城市管理，提高城市公共服务水平，创建整洁有序、文明和谐、宜居宜业宜游的城市环境，推进城市治理体系和治理能力现代化", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_acc75c4018f7_1 (e : Point → Fact) :
    review check_acc75c4018f7_1 e = .consistent ↔
    e (.aim check_acc75c4018f7_1.purpose) = .yes ∧ e (.localFacts check_acc75c4018f7_1.locality) = .yes ∧
    (∀ s ∈ check_acc75c4018f7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_acc75c4018f7_1.general, e (.general s) = .yes) :=
  consistent_iff check_acc75c4018f7_1 e
example : tests check_acc75c4018f7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第一条（节选）　为了规范美丽乡村建设行为，建设生态宜居的美丽乡村，实现乡村全面发展和有效治理，推进乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8935f8495fab_1 : Rule :=
  ⟨"规范美丽乡村建设行为，建设生态宜居的美丽乡村，实现乡村全面发展和有效治理，推进乡村振兴", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8935f8495fab_1 (e : Point → Fact) :
    review check_8935f8495fab_1 e = .consistent ↔
    e (.aim check_8935f8495fab_1.purpose) = .yes ∧ e (.localFacts check_8935f8495fab_1.locality) = .yes ∧
    (∀ s ∈ check_8935f8495fab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8935f8495fab_1.general, e (.general s) = .yes) :=
  consistent_iff check_8935f8495fab_1 e
example : tests check_8935f8495fab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
