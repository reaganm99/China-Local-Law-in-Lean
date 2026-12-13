import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第一条（节选）　为了优化中小企业发展环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，扩大就业，充分发挥中小企业在经济和社会发展中的重要作用，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4fb0b796d6ac_1 : Rule :=
  ⟨"优化中小企业发展环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业高质量发展，扩大就业，充分发挥中小企业在经济和社会发展中的重要作用", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4fb0b796d6ac_1 (e : Point → Fact) :
    review check_4fb0b796d6ac_1 e = .consistent ↔
    e (.aim check_4fb0b796d6ac_1.purpose) = .yes ∧ e (.localFacts check_4fb0b796d6ac_1.locality) = .yes ∧
    (∀ s ∈ check_4fb0b796d6ac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4fb0b796d6ac_1.general, e (.general s) = .yes) :=
  consistent_iff check_4fb0b796d6ac_1 e
example : tests check_4fb0b796d6ac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f608e370159b_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f608e370159b_1 (e : Point → Fact) :
    review check_f608e370159b_1 e = .consistent ↔
    e (.aim check_f608e370159b_1.purpose) = .yes ∧ e (.localFacts check_f608e370159b_1.locality) = .yes ∧
    (∀ s ∈ check_f608e370159b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f608e370159b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f608e370159b_1 e
example : tests check_f608e370159b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第一条（节选）　为了预防和制止餐饮浪费行为，形成珍惜食物、反对浪费的社会风尚和餐饮习惯，弘扬中华民族传统美德，践行社会主义核心价值观，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_30883d445a01_1 : Rule :=
  ⟨"预防和制止餐饮浪费行为，形成珍惜食物、反对浪费的社会风尚和餐饮习惯，弘扬中华民族传统美德，践行社会主义核心价值观", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_30883d445a01_1 (e : Point → Fact) :
    review check_30883d445a01_1 e = .consistent ↔
    e (.aim check_30883d445a01_1.purpose) = .yes ∧ e (.localFacts check_30883d445a01_1.locality) = .yes ∧
    (∀ s ∈ check_30883d445a01_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30883d445a01_1.general, e (.general s) = .yes) :=
  consistent_iff check_30883d445a01_1 e
example : tests check_30883d445a01_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第一条（节选）　为了加强城市房地产交易管理，规范房地产交易行为，保障房地产交易当事人的合法权益，维护房地产市场秩序，促进房地产业健康发展，根据《中华人民共和国城市房地产管理法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_264a0976f5e9_1 : Rule :=
  ⟨"加强城市房地产交易管理，规范房地产交易行为，保障房地产交易当事人的合法权益，维护房地产市场秩序，促进房地产业健康发展", ["中华人民共和国城市房地产管理法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_264a0976f5e9_1 (e : Point → Fact) :
    review check_264a0976f5e9_1 e = .consistent ↔
    e (.aim check_264a0976f5e9_1.purpose) = .yes ∧ e (.localFacts check_264a0976f5e9_1.locality) = .yes ∧
    (∀ s ∈ check_264a0976f5e9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_264a0976f5e9_1.general, e (.general s) = .yes) :=
  consistent_iff check_264a0976f5e9_1 e
example : tests check_264a0976f5e9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第一条（节选）　为了加强对城市房地产开发经营活动的监督管理，规范房地产开发经营行为，维护房地产权利人的合法权益，保障和促进房地产业的健康发展，根据法律、法规的有关规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f1305c0c50b3_1 : Rule :=
  ⟨"加强对城市房地产开发经营活动的监督管理，规范房地产开发经营行为，维护房地产权利人的合法权益，保障和促进房地产业的健康发展", [], some "法律、法规的有关规定", "结合本市实际"⟩
theorem rule_f1305c0c50b3_1 (e : Point → Fact) :
    review check_f1305c0c50b3_1 e = .consistent ↔
    e (.aim check_f1305c0c50b3_1.purpose) = .yes ∧ e (.localFacts check_f1305c0c50b3_1.locality) = .yes ∧
    (∀ s ∈ check_f1305c0c50b3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f1305c0c50b3_1.general, e (.general s) = .yes) :=
  consistent_iff check_f1305c0c50b3_1 e
example : tests check_f1305c0c50b3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第一条（节选）　为了规范城市管理，提高城市公共服务水平，创建安全、文明、宜居的城市环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0b4d06f02c98_1 : Rule :=
  ⟨"规范城市管理，提高城市公共服务水平，创建安全、文明、宜居的城市环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0b4d06f02c98_1 (e : Point → Fact) :
    review check_0b4d06f02c98_1 e = .consistent ↔
    e (.aim check_0b4d06f02c98_1.purpose) = .yes ∧ e (.localFacts check_0b4d06f02c98_1.locality) = .yes ∧
    (∀ s ∈ check_0b4d06f02c98_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b4d06f02c98_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b4d06f02c98_1 e
example : tests check_0b4d06f02c98_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，美化生活环境，增进居民身心健康，全力建设绿色宜居森林城，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6bf7c35e6774_1 : Rule :=
  ⟨"促进城市绿化事业的发展，保护和改善城市生态环境，美化生活环境，增进居民身心健康，全力建设绿色宜居森林城", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6bf7c35e6774_1 (e : Point → Fact) :
    review check_6bf7c35e6774_1 e = .consistent ↔
    e (.aim check_6bf7c35e6774_1.purpose) = .yes ∧ e (.localFacts check_6bf7c35e6774_1.locality) = .yes ∧
    (∀ s ∈ check_6bf7c35e6774_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6bf7c35e6774_1.general, e (.general s) = .yes) :=
  consistent_iff check_6bf7c35e6774_1 e
example : tests check_6bf7c35e6774_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第一条（节选）　为了促进学前教育事业发展，规范学前教育行为，维护学龄前儿童合法权益，根据法律、法规有关规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d9106782bc39_1 : Rule :=
  ⟨"促进学前教育事业发展，规范学前教育行为，维护学龄前儿童合法权益", [], some "法律、法规有关规定", "结合本市实际"⟩
theorem rule_d9106782bc39_1 (e : Point → Fact) :
    review check_d9106782bc39_1 e = .consistent ↔
    e (.aim check_d9106782bc39_1.purpose) = .yes ∧ e (.localFacts check_d9106782bc39_1.locality) = .yes ∧
    (∀ s ∈ check_d9106782bc39_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d9106782bc39_1.general, e (.general s) = .yes) :=
  consistent_iff check_d9106782bc39_1 e
example : tests check_d9106782bc39_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第一条（节选）　为了规范房屋登记行为，维护房地产交易安全，保障权利人的合法权益，根据法律、法规的有关规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d00e61dcbfa1_1 : Rule :=
  ⟨"规范房屋登记行为，维护房地产交易安全，保障权利人的合法权益", [], some "法律、法规的有关规定", "结合本市实际"⟩
theorem rule_d00e61dcbfa1_1 (e : Point → Fact) :
    review check_d00e61dcbfa1_1 e = .consistent ↔
    e (.aim check_d00e61dcbfa1_1.purpose) = .yes ∧ e (.localFacts check_d00e61dcbfa1_1.locality) = .yes ∧
    (∀ s ∈ check_d00e61dcbfa1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d00e61dcbfa1_1.general, e (.general s) = .yes) :=
  consistent_iff check_d00e61dcbfa1_1 e
example : tests check_d00e61dcbfa1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第一条（节选）　为加强对文物的保护，根据《中华人民共和国文物保护法》和《吉林省文物保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5308d29a92f2_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法", "吉林省文物保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_5308d29a92f2_1 (e : Point → Fact) :
    review check_5308d29a92f2_1 e = .consistent ↔
    e (.aim check_5308d29a92f2_1.purpose) = .yes ∧ e (.localFacts check_5308d29a92f2_1.locality) = .yes ∧
    (∀ s ∈ check_5308d29a92f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5308d29a92f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_5308d29a92f2_1 e
example : tests check_5308d29a92f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第一条（节选）　为了保护和合理利用旅游资源，促进旅游业高质量发展，满足人民群众多样化多层次的旅游需求，打造文化旅游名城，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a355a167776d_1 : Rule :=
  ⟨"保护和合理利用旅游资源，促进旅游业高质量发展，满足人民群众多样化多层次的旅游需求，打造文化旅游名城", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a355a167776d_1 (e : Point → Fact) :
    review check_a355a167776d_1 e = .consistent ↔
    e (.aim check_a355a167776d_1.purpose) = .yes ∧ e (.localFacts check_a355a167776d_1.locality) = .yes ∧
    (∀ s ∈ check_a355a167776d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a355a167776d_1.general, e (.general s) = .yes) :=
  consistent_iff check_a355a167776d_1 e
example : tests check_a355a167776d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第一条（节选）　为了加强档案的科学管理，保障档案安全，延长档案寿命，有效地保护和利用档案，根据《中华人民共和国档案法》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9ee2f44c6a15_1 : Rule :=
  ⟨"加强档案的科学管理，保障档案安全，延长档案寿命，有效地保护和利用档案", ["中华人民共和国档案法"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_9ee2f44c6a15_1 (e : Point → Fact) :
    review check_9ee2f44c6a15_1 e = .consistent ↔
    e (.aim check_9ee2f44c6a15_1.purpose) = .yes ∧ e (.localFacts check_9ee2f44c6a15_1.locality) = .yes ∧
    (∀ s ∈ check_9ee2f44c6a15_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9ee2f44c6a15_1.general, e (.general s) = .yes) :=
  consistent_iff check_9ee2f44c6a15_1 e
example : tests check_9ee2f44c6a15_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第一条（节选）　为了征集和保护流散在社会的档案，防止其损毁和流失，使其服务社会，根据《中华人民共和国档案法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7edb59493f97_1 : Rule :=
  ⟨"征集和保护流散在社会的档案，防止其损毁和流失，使其服务社会", ["中华人民共和国档案法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_7edb59493f97_1 (e : Point → Fact) :
    review check_7edb59493f97_1 e = .consistent ↔
    e (.aim check_7edb59493f97_1.purpose) = .yes ∧ e (.localFacts check_7edb59493f97_1.locality) = .yes ∧
    (∀ s ∈ check_7edb59493f97_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7edb59493f97_1.general, e (.general s) = .yes) :=
  consistent_iff check_7edb59493f97_1 e
example : tests check_7edb59493f97_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第一条（节选）　为了保护、培育和合理利用森林资源，改善生态环境，加速森林城建设，适应社会主义建设和人民生活的需要，根据《中华人民共和国森林法》和《吉林省森林管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_08b28a7c83e7_1 : Rule :=
  ⟨"保护、培育和合理利用森林资源，改善生态环境，加速森林城建设，适应社会主义建设和人民生活的需要", ["中华人民共和国森林法", "吉林省森林管理条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_08b28a7c83e7_1 (e : Point → Fact) :
    review check_08b28a7c83e7_1 e = .consistent ↔
    e (.aim check_08b28a7c83e7_1.purpose) = .yes ∧ e (.localFacts check_08b28a7c83e7_1.locality) = .yes ∧
    (∀ s ∈ check_08b28a7c83e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_08b28a7c83e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_08b28a7c83e7_1 e
example : tests check_08b28a7c83e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_173809891173_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_173809891173_1 (e : Point → Fact) :
    review check_173809891173_1 e = .consistent ↔
    e (.aim check_173809891173_1.purpose) = .yes ∧ e (.localFacts check_173809891173_1.locality) = .yes ∧
    (∀ s ∈ check_173809891173_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_173809891173_1.general, e (.general s) = .yes) :=
  consistent_iff check_173809891173_1 e
example : tests check_173809891173_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，加快建设区域创新中心，支撑经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_61cff7ee9619_1 : Rule :=
  ⟨"深入实施创新驱动发展战略，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，加快建设区域创新中心，支撑经济社会高质量发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_61cff7ee9619_1 (e : Point → Fact) :
    review check_61cff7ee9619_1 e = .consistent ↔
    e (.aim check_61cff7ee9619_1.purpose) = .yes ∧ e (.localFacts check_61cff7ee9619_1.locality) = .yes ∧
    (∀ s ∈ check_61cff7ee9619_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61cff7ee9619_1.general, e (.general s) = .yes) :=
  consistent_iff check_61cff7ee9619_1 e
example : tests check_61cff7ee9619_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第一条（节选）　为了科学有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在掌握市情市力、服务经济社会发展中重要的综合性、基础性作用，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b878de13e74a_1 : Rule :=
  ⟨"科学有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在掌握市情市力、服务经济社会发展中重要的综合性、基础性作用", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_b878de13e74a_1 (e : Point → Fact) :
    review check_b878de13e74a_1 e = .consistent ↔
    e (.aim check_b878de13e74a_1.purpose) = .yes ∧ e (.localFacts check_b878de13e74a_1.locality) = .yes ∧
    (∀ s ∈ check_b878de13e74a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b878de13e74a_1.general, e (.general s) = .yes) :=
  consistent_iff check_b878de13e74a_1 e
example : tests check_b878de13e74a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第一条（节选）　为了加强肉品管理，规范肉品生产经营行为，保证肉品质量安全，维护消费者的合法权益，保障公众身体健康，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d77b6c85b624_1 : Rule :=
  ⟨"加强肉品管理，规范肉品生产经营行为，保证肉品质量安全，维护消费者的合法权益，保障公众身体健康", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d77b6c85b624_1 (e : Point → Fact) :
    review check_d77b6c85b624_1 e = .consistent ↔
    e (.aim check_d77b6c85b624_1.purpose) = .yes ∧ e (.localFacts check_d77b6c85b624_1.locality) = .yes ∧
    (∀ s ∈ check_d77b6c85b624_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d77b6c85b624_1.general, e (.general s) = .yes) :=
  consistent_iff check_d77b6c85b624_1 e
example : tests check_d77b6c85b624_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第一条（节选）　为了加强对预算的审查监督，规范预算行为，根据《中华人民共和国预算法》等法律、法规的有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_977e3322a93b_1 : Rule :=
  ⟨"加强对预算的审查监督，规范预算行为", ["中华人民共和国预算法"], some "等法律、法规的有关规定", "结合本市实际"⟩
theorem rule_977e3322a93b_1 (e : Point → Fact) :
    review check_977e3322a93b_1 e = .consistent ↔
    e (.aim check_977e3322a93b_1.purpose) = .yes ∧ e (.localFacts check_977e3322a93b_1.locality) = .yes ∧
    (∀ s ∈ check_977e3322a93b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_977e3322a93b_1.general, e (.general s) = .yes) :=
  consistent_iff check_977e3322a93b_1 e
example : tests check_977e3322a93b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
