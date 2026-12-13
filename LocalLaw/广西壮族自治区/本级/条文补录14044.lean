import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第一条（节选）　为了及时调解、处理土地山林水利权属纠纷，保护权属纠纷当事人的合法权益，维护社会和谐稳定，促进经济发展，根据有关法律、行政法规的规定，结合本自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_edea94233596_1 : Rule :=
  ⟨"及时调解、处理土地山林水利权属纠纷，保护权属纠纷当事人的合法权益，维护社会和谐稳定，促进经济发展", [], some "有关法律、行政法规的规定", "结合本自治区实际"⟩
theorem rule_edea94233596_1 (e : Point → Fact) :
    review check_edea94233596_1 e = .consistent ↔
    e (.aim check_edea94233596_1.purpose) = .yes ∧ e (.localFacts check_edea94233596_1.locality) = .yes ∧
    (∀ s ∈ check_edea94233596_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_edea94233596_1.general, e (.general s) = .yes) :=
  consistent_iff check_edea94233596_1 e
example : tests check_edea94233596_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第一条（节选）　为了保护和合理利用地质环境，防治地质灾害，保护公共财产和公民生命财产安全，促进经济和社会的可持续发展，根据国家有关法律、法规，结合本自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_092116ffa523_1 : Rule :=
  ⟨"保护和合理利用地质环境，防治地质灾害，保护公共财产和公民生命财产安全，促进经济和社会的可持续发展", [], some "国家有关法律、法规", "结合本自治区实际"⟩
theorem rule_092116ffa523_1 (e : Point → Fact) :
    review check_092116ffa523_1 e = .consistent ↔
    e (.aim check_092116ffa523_1.purpose) = .yes ∧ e (.localFacts check_092116ffa523_1.locality) = .yes ∧
    (∀ s ∈ check_092116ffa523_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_092116ffa523_1.general, e (.general s) = .yes) :=
  consistent_iff check_092116ffa523_1 e
example : tests check_092116ffa523_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第一条（节选）　为及时、有效地开展海上搜寻救助，保障海上人命安全，保护海洋环境，根据国家有关法律法规，结合本自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_2042e8c3318b_1 : Rule :=
  ⟨"及时、有效地开展海上搜寻救助，保障海上人命安全，保护海洋环境", [], some "国家有关法律法规", "结合本自治区实际"⟩
theorem rule_2042e8c3318b_1 (e : Point → Fact) :
    review check_2042e8c3318b_1 e = .consistent ↔
    e (.aim check_2042e8c3318b_1.purpose) = .yes ∧ e (.localFacts check_2042e8c3318b_1.locality) = .yes ∧
    (∀ s ∈ check_2042e8c3318b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2042e8c3318b_1.general, e (.general s) = .yes) :=
  consistent_iff check_2042e8c3318b_1 e
example : tests check_2042e8c3318b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第一条（节选）　为了加强红色资源保护管理和传承弘扬，充分发挥红色资源在开展爱国主义教育、传承红色基因、培育和践行社会主义核心价值观中的重要作用，汇聚起建设新时代中国特色社会主义壮美广西的强大精神力量，根据有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_0e52eec342f2_1 : Rule :=
  ⟨"加强红色资源保护管理和传承弘扬，充分发挥红色资源在开展爱国主义教育、传承红色基因、培育和践行社会主义核心价值观中的重要作用，汇聚起建设新时代中国特色社会主义壮美广西的强大精神力量", [], some "有关法律、行政法规", "结合本自治区实际"⟩
theorem rule_0e52eec342f2_1 (e : Point → Fact) :
    review check_0e52eec342f2_1 e = .consistent ↔
    e (.aim check_0e52eec342f2_1.purpose) = .yes ∧ e (.localFacts check_0e52eec342f2_1.locality) = .yes ∧
    (∀ s ∈ check_0e52eec342f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0e52eec342f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_0e52eec342f2_1 e
example : tests check_0e52eec342f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第一条（节选）　为及时准确认定赃物的价值，有利于行政执法、司法活动的正常进行，保护国家、公民和法人的合法权益，根据国家有关法律、法规的规定，结合本自治区的实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_fb53560c8771_1 : Rule :=
  ⟨"及时准确认定赃物的价值，有利于行政执法、司法活动的正常进行，保护国家、公民和法人的合法权益", [], some "国家有关法律、法规的规定", "结合本自治区的实际情况"⟩
theorem rule_fb53560c8771_1 (e : Point → Fact) :
    review check_fb53560c8771_1 e = .consistent ↔
    e (.aim check_fb53560c8771_1.purpose) = .yes ∧ e (.localFacts check_fb53560c8771_1.locality) = .yes ∧
    (∀ s ∈ check_fb53560c8771_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fb53560c8771_1.general, e (.general s) = .yes) :=
  consistent_iff check_fb53560c8771_1 e
example : tests check_fb53560c8771_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信和信息安全，保护用户、邮政企业和快递企业的合法权益，促进邮政业的健康发展，适应经济社会发展和人民生活需要，根据《中华人民共和国邮政法》和有关法律、行政法规，结合本自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_395b168e7eb3_1 : Rule :=
  ⟨"保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信和信息安全，保护用户、邮政企业和快递企业的合法权益，促进邮政业的健康发展，适应经济社会发展和人民生活需要", ["中华人民共和国邮政法"], some "和有关法律、行政法规", "结合本自治区实际"⟩
theorem rule_395b168e7eb3_1 (e : Point → Fact) :
    review check_395b168e7eb3_1 e = .consistent ↔
    e (.aim check_395b168e7eb3_1.purpose) = .yes ∧ e (.localFacts check_395b168e7eb3_1.locality) = .yes ∧
    (∀ s ∈ check_395b168e7eb3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_395b168e7eb3_1.general, e (.general s) = .yes) :=
  consistent_iff check_395b168e7eb3_1 e
example : tests check_395b168e7eb3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
