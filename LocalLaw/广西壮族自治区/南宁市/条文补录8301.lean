import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第一条（节选）　为了科学规划和保护本市中小学校、幼儿园用地，保障中小学校、幼儿园规划建设与城乡发展、人口增长相适应，促进教育事业优先发展，根据《中华人民共和国教育法》《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b0480dd66ff8_1 : Rule :=
  ⟨"科学规划和保护本市中小学校、幼儿园用地，保障中小学校、幼儿园规划建设与城乡发展、人口增长相适应，促进教育事业优先发展", ["中华人民共和国教育法", "中华人民共和国城乡规划法", "中华人民共和国土地管理法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_b0480dd66ff8_1 (e : Point → Fact) :
    review check_b0480dd66ff8_1 e = .consistent ↔
    e (.aim check_b0480dd66ff8_1.purpose) = .yes ∧ e (.localFacts check_b0480dd66ff8_1.locality) = .yes ∧
    (∀ s ∈ check_b0480dd66ff8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b0480dd66ff8_1.general, e (.general s) = .yes) :=
  consistent_iff check_b0480dd66ff8_1 e
example : tests check_b0480dd66ff8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第一条（节选）　为了规范会展业市场秩序，促进会展业高质量发展，打造全国会展名城，建设区域性国际会展城市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b283db976a91_1 : Rule :=
  ⟨"规范会展业市场秩序，促进会展业高质量发展，打造全国会展名城，建设区域性国际会展城市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b283db976a91_1 (e : Point → Fact) :
    review check_b283db976a91_1 e = .consistent ↔
    e (.aim check_b283db976a91_1.purpose) = .yes ∧ e (.localFacts check_b283db976a91_1.locality) = .yes ∧
    (∀ s ∈ check_b283db976a91_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b283db976a91_1.general, e (.general s) = .yes) :=
  consistent_iff check_b283db976a91_1 e
example : tests check_b283db976a91_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南宁市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a886a6044a6
原文节选
第一条（节选）　为了促进全域旅游高质量发展，根据《中华人民共和国旅游法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3a54d505a63c_1 : Rule :=
  ⟨"促进全域旅游高质量发展", ["中华人民共和国旅游法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_3a54d505a63c_1 (e : Point → Fact) :
    review check_3a54d505a63c_1 e = .consistent ↔
    e (.aim check_3a54d505a63c_1.purpose) = .yes ∧ e (.localFacts check_3a54d505a63c_1.locality) = .yes ∧
    (∀ s ∈ check_3a54d505a63c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a54d505a63c_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a54d505a63c_1 e
example : tests check_3a54d505a63c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第一条（节选）　为了规范地下综合管廊的管理，集约利用地下空间，提高城镇综合承载能力，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a61a62e2ed06_1 : Rule :=
  ⟨"规范地下综合管廊的管理，集约利用地下空间，提高城镇综合承载能力", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a61a62e2ed06_1 (e : Point → Fact) :
    review check_a61a62e2ed06_1 e = .consistent ↔
    e (.aim check_a61a62e2ed06_1.purpose) = .yes ∧ e (.localFacts check_a61a62e2ed06_1.locality) = .yes ∧
    (∀ s ∈ check_a61a62e2ed06_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a61a62e2ed06_1.general, e (.general s) = .yes) :=
  consistent_iff check_a61a62e2ed06_1 e
example : tests check_a61a62e2ed06_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第一条（节选）　为了加强城市供水节水管理，根据《中华人民共和国水法》、《城市供水条例》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_517714ca337b_1 : Rule :=
  ⟨"加强城市供水节水管理", ["中华人民共和国水法", "城市供水条例"], some "和其他有关法律、法规", "结合本市实际"⟩
theorem rule_517714ca337b_1 (e : Point → Fact) :
    review check_517714ca337b_1 e = .consistent ↔
    e (.aim check_517714ca337b_1.purpose) = .yes ∧ e (.localFacts check_517714ca337b_1.locality) = .yes ∧
    (∀ s ∈ check_517714ca337b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_517714ca337b_1.general, e (.general s) = .yes) :=
  consistent_iff check_517714ca337b_1 e
example : tests check_517714ca337b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第一条（节选）　为了尊重少数民族的风俗习惯，保护少数民族的合法权益，规范清真食品的生产经营活动，扶持清真食品行业发展，维护民族团结，根据国家有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5663b490f8fb_1 : Rule :=
  ⟨"尊重少数民族的风俗习惯，保护少数民族的合法权益，规范清真食品的生产经营活动，扶持清真食品行业发展，维护民族团结", [], some "国家有关法律、法规", "结合本市实际"⟩
theorem rule_5663b490f8fb_1 (e : Point → Fact) :
    review check_5663b490f8fb_1 e = .consistent ↔
    e (.aim check_5663b490f8fb_1.purpose) = .yes ∧ e (.localFacts check_5663b490f8fb_1.locality) = .yes ∧
    (∀ s ∈ check_5663b490f8fb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5663b490f8fb_1.general, e (.general s) = .yes) :=
  consistent_iff check_5663b490f8fb_1 e
example : tests check_5663b490f8fb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第一条（节选）　为了动员全社会广泛参与爱国卫生运动，改善人居环境，提高生活质量，推进健康南宁建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5c3f6b84805c_1 : Rule :=
  ⟨"动员全社会广泛参与爱国卫生运动，改善人居环境，提高生活质量，推进健康南宁建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5c3f6b84805c_1 (e : Point → Fact) :
    review check_5c3f6b84805c_1 e = .consistent ↔
    e (.aim check_5c3f6b84805c_1.purpose) = .yes ∧ e (.localFacts check_5c3f6b84805c_1.locality) = .yes ∧
    (∀ s ∈ check_5c3f6b84805c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c3f6b84805c_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c3f6b84805c_1 e
example : tests check_5c3f6b84805c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第一条（节选）　为了制止和查处违法小广告，维护城乡容貌和环境卫生，根据《中华人民共和国广告法》《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_cdbf14db2846_1 : Rule :=
  ⟨"制止和查处违法小广告，维护城乡容貌和环境卫生", ["中华人民共和国广告法", "城市市容和环境卫生管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_cdbf14db2846_1 (e : Point → Fact) :
    review check_cdbf14db2846_1 e = .consistent ↔
    e (.aim check_cdbf14db2846_1.purpose) = .yes ∧ e (.localFacts check_cdbf14db2846_1.locality) = .yes ∧
    (∀ s ∈ check_cdbf14db2846_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cdbf14db2846_1.general, e (.general s) = .yes) :=
  consistent_iff check_cdbf14db2846_1 e
example : tests check_cdbf14db2846_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
