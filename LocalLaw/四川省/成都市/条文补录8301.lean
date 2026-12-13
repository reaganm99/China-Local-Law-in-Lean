import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第一条（节选）　为了规范成都市人民代表大会常务委员会任免国家机关工作人员的工作，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规的有关规定，结合成都市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fd803b1c39d5_1 : Rule :=
  ⟨"规范成都市人民代表大会常务委员会任免国家机关工作人员的工作", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律、法规的有关规定", "结合成都市实际"⟩
theorem rule_fd803b1c39d5_1 (e : Point → Fact) :
    review check_fd803b1c39d5_1 e = .consistent ↔
    e (.aim check_fd803b1c39d5_1.purpose) = .yes ∧ e (.localFacts check_fd803b1c39d5_1.locality) = .yes ∧
    (∀ s ∈ check_fd803b1c39d5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fd803b1c39d5_1.general, e (.general s) = .yes) :=
  consistent_iff check_fd803b1c39d5_1 e
example : tests check_fd803b1c39d5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第一条（节选）　为了推进完善现代旅游业体系，促进旅游业高质量发展，把旅游业培育成为支柱产业，建设世界文化旅游名城和国际消费中心城市，根据有关法律、法规，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_81eb5e09953f_1 : Rule :=
  ⟨"推进完善现代旅游业体系，促进旅游业高质量发展，把旅游业培育成为支柱产业，建设世界文化旅游名城和国际消费中心城市", [], some "有关法律、法规", "结合成都市实际"⟩
theorem rule_81eb5e09953f_1 (e : Point → Fact) :
    review check_81eb5e09953f_1 e = .consistent ↔
    e (.aim check_81eb5e09953f_1.purpose) = .yes ∧ e (.localFacts check_81eb5e09953f_1.locality) = .yes ∧
    (∀ s ∈ check_81eb5e09953f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_81eb5e09953f_1.general, e (.general s) = .yes) :=
  consistent_iff check_81eb5e09953f_1 e
example : tests check_81eb5e09953f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公众健康和人身财产安全，维护公共秩序和环境卫生，营造文明和谐的社会氛围，根据有关法律、法规的规定，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ee8c05b55d4d_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公众健康和人身财产安全，维护公共秩序和环境卫生，营造文明和谐的社会氛围", [], some "有关法律、法规的规定", "结合成都市实际"⟩
theorem rule_ee8c05b55d4d_1 (e : Point → Fact) :
    review check_ee8c05b55d4d_1 e = .consistent ↔
    e (.aim check_ee8c05b55d4d_1.purpose) = .yes ∧ e (.localFacts check_ee8c05b55d4d_1.locality) = .yes ∧
    (∀ s ∈ check_ee8c05b55d4d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ee8c05b55d4d_1.general, e (.general s) = .yes) :=
  consistent_iff check_ee8c05b55d4d_1 e
example : tests check_ee8c05b55d4d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第一条（节选）　为了加强城市景观风貌保护，构建优美公园城市形态，彰显地域特色，提升公共空间品质，建设美丽宜居公园城市，根据有关法律法规的规定，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9bd4cf5abcf3_1 : Rule :=
  ⟨"加强城市景观风貌保护，构建优美公园城市形态，彰显地域特色，提升公共空间品质，建设美丽宜居公园城市", [], some "有关法律法规的规定", "结合成都市实际"⟩
theorem rule_9bd4cf5abcf3_1 (e : Point → Fact) :
    review check_9bd4cf5abcf3_1 e = .consistent ↔
    e (.aim check_9bd4cf5abcf3_1.purpose) = .yes ∧ e (.localFacts check_9bd4cf5abcf3_1.locality) = .yes ∧
    (∀ s ∈ check_9bd4cf5abcf3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9bd4cf5abcf3_1.general, e (.general s) = .yes) :=
  consistent_iff check_9bd4cf5abcf3_1 e
example : tests check_9bd4cf5abcf3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第一条（节选）　为了规范城市照明规划建设和维护管理，改善城市照明环境，保障城市生产生活安全，助力经济高质量发展，提升公园城市示范区宜居生活品质，根据有关法律、法规，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3c7f56a488ab_1 : Rule :=
  ⟨"规范城市照明规划建设和维护管理，改善城市照明环境，保障城市生产生活安全，助力经济高质量发展，提升公园城市示范区宜居生活品质", [], some "有关法律、法规", "结合成都市实际"⟩
theorem rule_3c7f56a488ab_1 (e : Point → Fact) :
    review check_3c7f56a488ab_1 e = .consistent ↔
    e (.aim check_3c7f56a488ab_1.purpose) = .yes ∧ e (.localFacts check_3c7f56a488ab_1.locality) = .yes ∧
    (∀ s ∈ check_3c7f56a488ab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3c7f56a488ab_1.general, e (.general s) = .yes) :=
  consistent_iff check_3c7f56a488ab_1 e
example : tests check_3c7f56a488ab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第一条（节选）　为了规范城市轨道交通管理，保障安全，维护建设运营单位和乘客的合法权益，推动城市轨道交通行业高质量发展，助力提升城市宜业宜居品质，根据有关法律、法规，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_41d7b33bcc53_1 : Rule :=
  ⟨"规范城市轨道交通管理，保障安全，维护建设运营单位和乘客的合法权益，推动城市轨道交通行业高质量发展，助力提升城市宜业宜居品质", [], some "有关法律、法规", "结合成都市实际"⟩
theorem rule_41d7b33bcc53_1 (e : Point → Fact) :
    review check_41d7b33bcc53_1 e = .consistent ↔
    e (.aim check_41d7b33bcc53_1.purpose) = .yes ∧ e (.localFacts check_41d7b33bcc53_1.locality) = .yes ∧
    (∀ s ∈ check_41d7b33bcc53_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_41d7b33bcc53_1.general, e (.general s) = .yes) :=
  consistent_iff check_41d7b33bcc53_1 e
example : tests check_41d7b33bcc53_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第一条（节选）　为了规范客运出租汽车经营管理和服务行为，保障乘客、驾驶员和经营者的合法权益，更好满足社会公众多样化出行需求，促进客运出租汽车行业健康发展，根据有关法律、法规，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_113683b3c590_1 : Rule :=
  ⟨"规范客运出租汽车经营管理和服务行为，保障乘客、驾驶员和经营者的合法权益，更好满足社会公众多样化出行需求，促进客运出租汽车行业健康发展", [], some "有关法律、法规", "结合成都市实际"⟩
theorem rule_113683b3c590_1 (e : Point → Fact) :
    review check_113683b3c590_1 e = .consistent ↔
    e (.aim check_113683b3c590_1.purpose) = .yes ∧ e (.localFacts check_113683b3c590_1.locality) = .yes ∧
    (∀ s ∈ check_113683b3c590_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_113683b3c590_1.general, e (.general s) = .yes) :=
  consistent_iff check_113683b3c590_1 e
example : tests check_113683b3c590_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提升新时代公民文明素质和社会文明程度，推进社会主义现代化成都建设，根据有关法律、法规，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_fb6b8ec3676f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提升新时代公民文明素质和社会文明程度，推进社会主义现代化成都建设", [], some "有关法律、法规", "结合成都市实际"⟩
theorem rule_fb6b8ec3676f_1 (e : Point → Fact) :
    review check_fb6b8ec3676f_1 e = .consistent ↔
    e (.aim check_fb6b8ec3676f_1.purpose) = .yes ∧ e (.localFacts check_fb6b8ec3676f_1.locality) = .yes ∧
    (∀ s ∈ check_fb6b8ec3676f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fb6b8ec3676f_1.general, e (.general s) = .yes) :=
  consistent_iff check_fb6b8ec3676f_1 e
example : tests check_fb6b8ec3676f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第一条（节选）　为了加强本市机动车停车场的规划、建设、使用和管理，规范停车服务，提升空间资源利用效率，引导公众绿色出行，促进城市综合交通体系协调发展，助力提升城市宜业宜居品质，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》等有关法律法规，结合成都市实际，制定本条例。
制定目的与混合依据核对
-/
def check_7ec8d810156a_1 : Rule :=
  ⟨"加强本市机动车停车场的规划、建设、使用和管理，规范停车服务，提升空间资源利用效率，引导公众绿色出行，促进城市综合交通体系协调发展，助力提升城市宜业宜居品质", ["中华人民共和国城乡规划法", "中华人民共和国道路交通安全法"], some "等有关法律法规", "结合成都市实际"⟩
theorem rule_7ec8d810156a_1 (e : Point → Fact) :
    review check_7ec8d810156a_1 e = .consistent ↔
    e (.aim check_7ec8d810156a_1.purpose) = .yes ∧ e (.localFacts check_7ec8d810156a_1.locality) = .yes ∧
    (∀ s ∈ check_7ec8d810156a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7ec8d810156a_1.general, e (.general s) = .yes) :=
  consistent_iff check_7ec8d810156a_1 e
example : tests check_7ec8d810156a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第一条（节选）　为了规范清真食品生产、经营活动，尊重食用清真食品的少数民族的风俗习惯，保障食用清真食品的少数民族的合法权益，维护民族团结，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_9deddc531d50_1 : Rule :=
  ⟨"规范清真食品生产、经营活动，尊重食用清真食品的少数民族的风俗习惯，保障食用清真食品的少数民族的合法权益，维护民族团结", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_9deddc531d50_1 (e : Point → Fact) :
    review check_9deddc531d50_1 e = .consistent ↔
    e (.aim check_9deddc531d50_1.purpose) = .yes ∧ e (.localFacts check_9deddc531d50_1.locality) = .yes ∧
    (∀ s ∈ check_9deddc531d50_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9deddc531d50_1.general, e (.general s) = .yes) :=
  consistent_iff check_9deddc531d50_1 e
example : tests check_9deddc531d50_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第一条（节选）　为了适应现代产业发展要求，建立现代职业教育体系，培养技术技能人才，提高劳动者就业能力，促进经济社会发展，根据《中华人民共和国职业教育法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_76cf1a8fa0d1_1 : Rule :=
  ⟨"适应现代产业发展要求，建立现代职业教育体系，培养技术技能人才，提高劳动者就业能力，促进经济社会发展", ["中华人民共和国职业教育法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_76cf1a8fa0d1_1 (e : Point → Fact) :
    review check_76cf1a8fa0d1_1 e = .consistent ↔
    e (.aim check_76cf1a8fa0d1_1.purpose) = .yes ∧ e (.localFacts check_76cf1a8fa0d1_1.locality) = .yes ∧
    (∀ s ∈ check_76cf1a8fa0d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_76cf1a8fa0d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_76cf1a8fa0d1_1 e
example : tests check_76cf1a8fa0d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第一条（节选）　为了规范行政执法行为，促进行政执法机关依法行使职权，维护公民、法人和其他组织的合法权益，保障法律、法规、规章的正确实施，根据有关法律、法规，结合成都市实际，制定本条例。
制定目的与概括依据核对
-/
def check_007131cf00a5_1 : Rule :=
  ⟨"规范行政执法行为，促进行政执法机关依法行使职权，维护公民、法人和其他组织的合法权益，保障法律、法规、规章的正确实施", [], some "有关法律、法规", "结合成都市实际"⟩
theorem rule_007131cf00a5_1 (e : Point → Fact) :
    review check_007131cf00a5_1 e = .consistent ↔
    e (.aim check_007131cf00a5_1.purpose) = .yes ∧ e (.localFacts check_007131cf00a5_1.locality) = .yes ∧
    (∀ s ∈ check_007131cf00a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_007131cf00a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_007131cf00a5_1 e
example : tests check_007131cf00a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第一条（节选）　为了有效治理违法建设，维护城乡规划管理秩序，建设践行新发展理念的公园城市示范区，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律法规，结合成都市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f71d83d87f9e_1 : Rule :=
  ⟨"有效治理违法建设，维护城乡规划管理秩序，建设践行新发展理念的公园城市示范区", ["中华人民共和国城乡规划法", "四川省城乡规划条例", "四川省人民代表大会常务委员会关于制止和查处违法建设的决定"], some "等法律法规", "结合成都市实际"⟩
theorem rule_f71d83d87f9e_1 (e : Point → Fact) :
    review check_f71d83d87f9e_1 e = .consistent ↔
    e (.aim check_f71d83d87f9e_1.purpose) = .yes ∧ e (.localFacts check_f71d83d87f9e_1.locality) = .yes ∧
    (∀ s ∈ check_f71d83d87f9e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f71d83d87f9e_1.general, e (.general s) = .yes) :=
  consistent_iff check_f71d83d87f9e_1 e
example : tests check_f71d83d87f9e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
