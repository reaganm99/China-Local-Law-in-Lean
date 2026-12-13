import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第一条（节选）　为了做好省人民代表大会常务委员会的人事任免工作，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他法律的有关规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_6b30b4b9e108_1 : Rule :=
  ⟨"做好省人民代表大会常务委员会的人事任免工作", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和其他法律的有关规定", "结合本省实际"⟩
theorem rule_6b30b4b9e108_1 (e : Point → Fact) :
    review check_6b30b4b9e108_1 e = .consistent ↔
    e (.aim check_6b30b4b9e108_1.purpose) = .yes ∧ e (.localFacts check_6b30b4b9e108_1.locality) = .yes ∧
    (∀ s ∈ check_6b30b4b9e108_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b30b4b9e108_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b30b4b9e108_1 e
example : tests check_6b30b4b9e108_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护劳动关系双方的合法权益，促进劳动关系的和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和其他法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_89b834292f78_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护劳动关系双方的合法权益，促进劳动关系的和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "和其他法律、行政法规", "结合本省实际"⟩
theorem rule_89b834292f78_1 (e : Point → Fact) :
    review check_89b834292f78_1 e = .consistent ↔
    e (.aim check_89b834292f78_1.purpose) = .yes ∧ e (.localFacts check_89b834292f78_1.locality) = .yes ∧
    (∀ s ∈ check_89b834292f78_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_89b834292f78_1.general, e (.general s) = .yes) :=
  consistent_iff check_89b834292f78_1 e
example : tests check_89b834292f78_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第一条（节选）　为了促进学生心理健康，培养德智体美劳全面发展的社会主义建设者和接班人，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_f33475c3527e_1 : Rule :=
  ⟨"促进学生心理健康，培养德智体美劳全面发展的社会主义建设者和接班人", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_f33475c3527e_1 (e : Point → Fact) :
    review check_f33475c3527e_1 e = .consistent ↔
    e (.aim check_f33475c3527e_1.purpose) = .yes ∧ e (.localFacts check_f33475c3527e_1.locality) = .yes ∧
    (∀ s ∈ check_f33475c3527e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f33475c3527e_1.general, e (.general s) = .yes) :=
  consistent_iff check_f33475c3527e_1 e
example : tests check_f33475c3527e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文节选
第一条（节选）　为了促进油茶产业高质量发展，根据有关法律、行政法规，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_0fc39a930393_1 : Rule :=
  ⟨"促进油茶产业高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_0fc39a930393_1 (e : Point → Fact) :
    review check_0fc39a930393_1 e = .consistent ↔
    e (.aim check_0fc39a930393_1.purpose) = .yes ∧ e (.localFacts check_0fc39a930393_1.locality) = .yes ∧
    (∀ s ∈ check_0fc39a930393_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0fc39a930393_1.general, e (.general s) = .yes) :=
  consistent_iff check_0fc39a930393_1 e
example : tests check_0fc39a930393_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第一条（节选）　为了发挥金融对科技创新和产业发展的支持作用，促进金融资本投早、投小、投长期、投硬科技，培育和发展新质生产力，打造具有核心竞争力的科技创新高地，根据《中华人民共和国科学技术进步法》《中华人民共和国中小企业促进法》和其他法律、行政法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_1e4949aef3e2_1 : Rule :=
  ⟨"发挥金融对科技创新和产业发展的支持作用，促进金融资本投早、投小、投长期、投硬科技，培育和发展新质生产力，打造具有核心竞争力的科技创新高地", ["中华人民共和国科学技术进步法", "中华人民共和国中小企业促进法"], some "和其他法律、行政法规", "结合本省实际"⟩
theorem rule_1e4949aef3e2_1 (e : Point → Fact) :
    review check_1e4949aef3e2_1 e = .consistent ↔
    e (.aim check_1e4949aef3e2_1.purpose) = .yes ∧ e (.localFacts check_1e4949aef3e2_1.locality) = .yes ∧
    (∀ s ∈ check_1e4949aef3e2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1e4949aef3e2_1.general, e (.general s) = .yes) :=
  consistent_iff check_1e4949aef3e2_1 e
example : tests check_1e4949aef3e2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第一条（节选）　为了促进先进制造业高质量发展，培育壮大新兴制造业、推进传统制造业转型升级，打造国家重要先进制造业高地，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c4e9f33397ec_1 : Rule :=
  ⟨"促进先进制造业高质量发展，培育壮大新兴制造业、推进传统制造业转型升级，打造国家重要先进制造业高地", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c4e9f33397ec_1 (e : Point → Fact) :
    review check_c4e9f33397ec_1 e = .consistent ↔
    e (.aim check_c4e9f33397ec_1.purpose) = .yes ∧ e (.localFacts check_c4e9f33397ec_1.locality) = .yes ∧
    (∀ s ∈ check_c4e9f33397ec_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c4e9f33397ec_1.general, e (.general s) = .yes) :=
  consistent_iff check_c4e9f33397ec_1 e
example : tests check_c4e9f33397ec_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第一条（节选）　为了加强对南岳衡山风景名胜区的保护，根据有关法律、法规，结合南岳衡山风景名胜区实际，制定本条例。
制定目的与概括依据核对
-/
def check_2190882a59d1_1 : Rule :=
  ⟨"加强对南岳衡山风景名胜区的保护", [], some "有关法律、法规", "结合南岳衡山风景名胜区实际"⟩
theorem rule_2190882a59d1_1 (e : Point → Fact) :
    review check_2190882a59d1_1 e = .consistent ↔
    e (.aim check_2190882a59d1_1.purpose) = .yes ∧ e (.localFacts check_2190882a59d1_1.locality) = .yes ∧
    (∀ s ∈ check_2190882a59d1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2190882a59d1_1.general, e (.general s) = .yes) :=
  consistent_iff check_2190882a59d1_1 e
example : tests check_2190882a59d1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第一条（节选）　为了加强土地监察工作，保护耕地和其他土地，保障土地管理法律、法规的贯彻实施，及时制止和纠正土地违法行为，根据《中华人民共和国土地管理法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5139f0d95453_1 : Rule :=
  ⟨"加强土地监察工作，保护耕地和其他土地，保障土地管理法律、法规的贯彻实施，及时制止和纠正土地违法行为", ["中华人民共和国土地管理法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_5139f0d95453_1 (e : Point → Fact) :
    review check_5139f0d95453_1 e = .consistent ↔
    e (.aim check_5139f0d95453_1.purpose) = .yes ∧ e (.localFacts check_5139f0d95453_1.locality) = .yes ∧
    (∀ s ∈ check_5139f0d95453_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5139f0d95453_1.general, e (.general s) = .yes) :=
  consistent_iff check_5139f0d95453_1 e
example : tests check_5139f0d95453_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第一条（节选）　为了加强城市综合管理，规范综合执法行为，建设文明宜居城市，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c80f74b9c063_1 : Rule :=
  ⟨"加强城市综合管理，规范综合执法行为，建设文明宜居城市", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c80f74b9c063_1 (e : Point → Fact) :
    review check_c80f74b9c063_1 e = .consistent ↔
    e (.aim check_c80f74b9c063_1.purpose) = .yes ∧ e (.localFacts check_c80f74b9c063_1.locality) = .yes ∧
    (∀ s ∈ check_c80f74b9c063_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c80f74b9c063_1.general, e (.general s) = .yes) :=
  consistent_iff check_c80f74b9c063_1 e
example : tests check_c80f74b9c063_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第一条（节选）　为了加强城镇蔬菜基地管理，稳定蔬菜种植面积，提高菜地质量，确保蔬菜供给和食用安全，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_5265bac1856e_1 : Rule :=
  ⟨"加强城镇蔬菜基地管理，稳定蔬菜种植面积，提高菜地质量，确保蔬菜供给和食用安全", [], some "国家有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_5265bac1856e_1 (e : Point → Fact) :
    review check_5265bac1856e_1 e = .consistent ↔
    e (.aim check_5265bac1856e_1.purpose) = .yes ∧ e (.localFacts check_5265bac1856e_1.locality) = .yes ∧
    (∀ s ∈ check_5265bac1856e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5265bac1856e_1.general, e (.general s) = .yes) :=
  consistent_iff check_5265bac1856e_1 e
example : tests check_5265bac1856e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第一条（节选）　为了加强我省居民委员会的建设，根据《中华人民共和国城市居民委员会组织法》，结合我省实际情况，制定本实施办法。
制定目的与具名依据核对
-/
def check_6751b24836d2_1 : Rule :=
  ⟨"加强我省居民委员会的建设", ["中华人民共和国城市居民委员会组织法"], none, "结合我省实际情况"⟩
theorem rule_6751b24836d2_1 (e : Point → Fact) :
    review check_6751b24836d2_1 e = .consistent ↔
    e (.aim check_6751b24836d2_1.purpose) = .yes ∧ e (.localFacts check_6751b24836d2_1.locality) = .yes ∧
    (∀ s ∈ check_6751b24836d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6751b24836d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_6751b24836d2_1 e
example : tests check_6751b24836d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第一条（节选）　为了促进家庭教育，保障未成年人健康成长，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培育和践行社会主义核心价值观，根据相关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_1a7c0d9fe3ff_1 : Rule :=
  ⟨"促进家庭教育，保障未成年人健康成长，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培育和践行社会主义核心价值观", [], some "相关法律、行政法规", "结合本省实际"⟩
theorem rule_1a7c0d9fe3ff_1 (e : Point → Fact) :
    review check_1a7c0d9fe3ff_1 e = .consistent ↔
    e (.aim check_1a7c0d9fe3ff_1.purpose) = .yes ∧ e (.localFacts check_1a7c0d9fe3ff_1.locality) = .yes ∧
    (∀ s ∈ check_1a7c0d9fe3ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1a7c0d9fe3ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_1a7c0d9fe3ff_1 e
example : tests check_1a7c0d9fe3ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第一条（节选）　为了打造内陆地区改革开放高地，以高水平开放推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_30369ea3c088_1 : Rule :=
  ⟨"打造内陆地区改革开放高地，以高水平开放推动高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_30369ea3c088_1 (e : Point → Fact) :
    review check_30369ea3c088_1 e = .consistent ↔
    e (.aim check_30369ea3c088_1.purpose) = .yes ∧ e (.localFacts check_30369ea3c088_1.locality) = .yes ∧
    (∀ s ∈ check_30369ea3c088_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30369ea3c088_1.general, e (.general s) = .yes) :=
  consistent_iff check_30369ea3c088_1 e
example : tests check_30369ea3c088_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第一条（节选）　为了扶持革命老区经济社会发展，根据国家法律、行政法规的有关规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6e03cfe2ca23_1 : Rule :=
  ⟨"扶持革命老区经济社会发展", [], some "国家法律、行政法规的有关规定", "结合本省实际"⟩
theorem rule_6e03cfe2ca23_1 (e : Point → Fact) :
    review check_6e03cfe2ca23_1 e = .consistent ↔
    e (.aim check_6e03cfe2ca23_1.purpose) = .yes ∧ e (.localFacts check_6e03cfe2ca23_1.locality) = .yes ∧
    (∀ s ∈ check_6e03cfe2ca23_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6e03cfe2ca23_1.general, e (.general s) = .yes) :=
  consistent_iff check_6e03cfe2ca23_1 e
example : tests check_6e03cfe2ca23_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省服务价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e11322c56
原文节选
第一条（节选）　为了规范服务价格行为，维护消费者、经营者的合法权益，发挥服务价格合理配置资源的作用，根据《中华人民共和国价格法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5b96e9738f0e_1 : Rule :=
  ⟨"规范服务价格行为，维护消费者、经营者的合法权益，发挥服务价格合理配置资源的作用", ["中华人民共和国价格法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_5b96e9738f0e_1 (e : Point → Fact) :
    review check_5b96e9738f0e_1 e = .consistent ↔
    e (.aim check_5b96e9738f0e_1.purpose) = .yes ∧ e (.localFacts check_5b96e9738f0e_1.locality) = .yes ∧
    (∀ s ∈ check_5b96e9738f0e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5b96e9738f0e_1.general, e (.general s) = .yes) :=
  consistent_iff check_5b96e9738f0e_1 e
example : tests check_5b96e9738f0e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第一条（节选）　为了规范森林公园管理，有效保护和合理利用森林风景资源，发展森林生态旅游，传播森林生态文化，促进生态文明建设，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_38973eedc423_1 : Rule :=
  ⟨"规范森林公园管理，有效保护和合理利用森林风景资源，发展森林生态旅游，传播森林生态文化，促进生态文明建设", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_38973eedc423_1 (e : Point → Fact) :
    review check_38973eedc423_1 e = .consistent ↔
    e (.aim check_38973eedc423_1.purpose) = .yes ∧ e (.localFacts check_38973eedc423_1.locality) = .yes ∧
    (∀ s ∈ check_38973eedc423_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_38973eedc423_1.general, e (.general s) = .yes) :=
  consistent_iff check_38973eedc423_1 e
example : tests check_38973eedc423_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第一条（节选）　为了促进民族自治地方科学技术进步，加速民族自治地方经济和社会发展，根据《中华人民共和国民族区域自治法》和《中华人民共和国科学技术进步法》，结合本省实际，制定本规定。
制定目的与具名依据核对
-/
def check_704c6151e89b_1 : Rule :=
  ⟨"促进民族自治地方科学技术进步，加速民族自治地方经济和社会发展", ["中华人民共和国民族区域自治法", "中华人民共和国科学技术进步法"], none, "结合本省实际"⟩
theorem rule_704c6151e89b_1 (e : Point → Fact) :
    review check_704c6151e89b_1 e = .consistent ↔
    e (.aim check_704c6151e89b_1.purpose) = .yes ∧ e (.localFacts check_704c6151e89b_1.locality) = .yes ∧
    (∀ s ∈ check_704c6151e89b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_704c6151e89b_1.general, e (.general s) = .yes) :=
  consistent_iff check_704c6151e89b_1 e
example : tests check_704c6151e89b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第一条（节选）　为了加强河道采砂管理、规范河道采砂行为，维护河势稳定，保障防洪、供水、通航安全，保护生态环境，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_21f949f58c39_1 : Rule :=
  ⟨"加强河道采砂管理、规范河道采砂行为，维护河势稳定，保障防洪、供水、通航安全，保护生态环境", [], some "国家有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_21f949f58c39_1 (e : Point → Fact) :
    review check_21f949f58c39_1 e = .consistent ↔
    e (.aim check_21f949f58c39_1.purpose) = .yes ∧ e (.localFacts check_21f949f58c39_1.locality) = .yes ∧
    (∀ s ∈ check_21f949f58c39_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_21f949f58c39_1.general, e (.general s) = .yes) :=
  consistent_iff check_21f949f58c39_1 e
example : tests check_21f949f58c39_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省涉案物价格认定若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f5cb9722628
原文节选
第一条（节选）　为了规范涉案物价格认定工作，保障涉案物价格认定的客观、公正，助力依法办案、公正司法，维护国家利益和公民、法人、其他组织合法权益，根据法律、行政法规的有关规定，结合本省实际，制定本规定。
制定目的与概括依据核对
-/
def check_98b21cedf5d7_1 : Rule :=
  ⟨"规范涉案物价格认定工作，保障涉案物价格认定的客观、公正，助力依法办案、公正司法，维护国家利益和公民、法人、其他组织合法权益", [], some "法律、行政法规的有关规定", "结合本省实际"⟩
theorem rule_98b21cedf5d7_1 (e : Point → Fact) :
    review check_98b21cedf5d7_1 e = .consistent ↔
    e (.aim check_98b21cedf5d7_1.purpose) = .yes ∧ e (.localFacts check_98b21cedf5d7_1.locality) = .yes ∧
    (∀ s ∈ check_98b21cedf5d7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_98b21cedf5d7_1.general, e (.general s) = .yes) :=
  consistent_iff check_98b21cedf5d7_1 e
example : tests check_98b21cedf5d7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第一条（节选）　为规范涉案物价格鉴证行为，保障涉案物价格鉴证的客观、公正，促进司法、行政执法工作的顺利进行，维护国家利益与公民、法人和其他组织的合法权益，根据《中华人民共和国价格法》和其他有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1e5077812212_1 : Rule :=
  ⟨"规范涉案物价格鉴证行为，保障涉案物价格鉴证的客观、公正，促进司法、行政执法工作的顺利进行，维护国家利益与公民、法人和其他组织的合法权益", ["中华人民共和国价格法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_1e5077812212_1 (e : Point → Fact) :
    review check_1e5077812212_1 e = .consistent ↔
    e (.aim check_1e5077812212_1.purpose) = .yes ∧ e (.localFacts check_1e5077812212_1.locality) = .yes ∧
    (∀ s ∈ check_1e5077812212_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1e5077812212_1.general, e (.general s) = .yes) :=
  consistent_iff check_1e5077812212_1 e
example : tests check_1e5077812212_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第一条（节选）　为了增强公民自愿参与现场救护的意识和能力，鼓励和规范现场救护行为，保障公民身体健康和生命安全，根据法律、行政法规的有关规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_8d908d3a1c8b_1 : Rule :=
  ⟨"增强公民自愿参与现场救护的意识和能力，鼓励和规范现场救护行为，保障公民身体健康和生命安全", [], some "法律、行政法规的有关规定", "结合本省实际"⟩
theorem rule_8d908d3a1c8b_1 (e : Point → Fact) :
    review check_8d908d3a1c8b_1 e = .consistent ↔
    e (.aim check_8d908d3a1c8b_1.purpose) = .yes ∧ e (.localFacts check_8d908d3a1c8b_1.locality) = .yes ∧
    (∀ s ∈ check_8d908d3a1c8b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8d908d3a1c8b_1.general, e (.general s) = .yes) :=
  consistent_iff check_8d908d3a1c8b_1 e
example : tests check_8d908d3a1c8b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第一条（节选）　为了保护和利用本省丰富的红色资源，彰显湖南作为伟人故里、将帅之乡、红色热土、革命摇篮的历史地位，发挥红色资源培根铸魂的作用，培育和践行社会主义核心价值观，激发全面建成社会主义现代化强国、实现中华民族伟大复兴中国梦的强大精神力量，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_01b09441d620_1 : Rule :=
  ⟨"保护和利用本省丰富的红色资源，彰显湖南作为伟人故里、将帅之乡、红色热土、革命摇篮的历史地位，发挥红色资源培根铸魂的作用，培育和践行社会主义核心价值观，激发全面建成社会主义现代化强国、实现中华民族伟大复兴中国梦的强大精神力量", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_01b09441d620_1 (e : Point → Fact) :
    review check_01b09441d620_1 e = .consistent ↔
    e (.aim check_01b09441d620_1.purpose) = .yes ∧ e (.localFacts check_01b09441d620_1.locality) = .yes ∧
    (∀ s ∈ check_01b09441d620_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_01b09441d620_1.general, e (.general s) = .yes) :=
  consistent_iff check_01b09441d620_1 e
example : tests check_01b09441d620_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第一条（节选）　为了推动职业教育高质量发展，构建职普融通、产教融合的职业教育体系，提高劳动者素质和技术技能水平，促进就业创业，建设教育强省、科技强省、人才强省和技能型社会，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国职业教育法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_387dd6040a52_1 : Rule :=
  ⟨"推动职业教育高质量发展，构建职普融通、产教融合的职业教育体系，提高劳动者素质和技术技能水平，促进就业创业，建设教育强省、科技强省、人才强省和技能型社会，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国职业教育法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_387dd6040a52_1 (e : Point → Fact) :
    review check_387dd6040a52_1 e = .consistent ↔
    e (.aim check_387dd6040a52_1.purpose) = .yes ∧ e (.localFacts check_387dd6040a52_1.locality) = .yes ∧
    (∀ s ∈ check_387dd6040a52_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_387dd6040a52_1.general, e (.general s) = .yes) :=
  consistent_iff check_387dd6040a52_1 e
example : tests check_387dd6040a52_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第一条（节选）　为了奖励和保护见义勇为人员，弘扬社会正气，加强社会主义精神文明建设，根据国家有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_8e02ce192b2c_1 : Rule :=
  ⟨"奖励和保护见义勇为人员，弘扬社会正气，加强社会主义精神文明建设", [], some "国家有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_8e02ce192b2c_1 (e : Point → Fact) :
    review check_8e02ce192b2c_1 e = .consistent ↔
    e (.aim check_8e02ce192b2c_1.purpose) = .yes ∧ e (.localFacts check_8e02ce192b2c_1.locality) = .yes ∧
    (∀ s ∈ check_8e02ce192b2c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8e02ce192b2c_1.general, e (.general s) = .yes) :=
  consistent_iff check_8e02ce192b2c_1 e
example : tests check_8e02ce192b2c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第一条（节选）　为了引领和推动本省行政区域低空空域管理改革，有效利用低空空域资源，加强通用航空管理，促进通用航空产业发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_32d2c9be3bea_1 : Rule :=
  ⟨"引领和推动本省行政区域低空空域管理改革，有效利用低空空域资源，加强通用航空管理，促进通用航空产业发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_32d2c9be3bea_1 (e : Point → Fact) :
    review check_32d2c9be3bea_1 e = .consistent ↔
    e (.aim check_32d2c9be3bea_1.purpose) = .yes ∧ e (.localFacts check_32d2c9be3bea_1.locality) = .yes ∧
    (∀ s ∈ check_32d2c9be3bea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32d2c9be3bea_1.general, e (.general s) = .yes) :=
  consistent_iff check_32d2c9be3bea_1 e
example : tests check_32d2c9be3bea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第一条（节选）　为了促进和保障长株潭国家自主创新示范区建设，提高自主创新能力，把长株潭国家自主创新示范区建设成为创新驱动发展引领区、体制机制改革先行区、军民融合创新示范区和中西部地区发展新的增长极，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_92f6502760a3_1 : Rule :=
  ⟨"促进和保障长株潭国家自主创新示范区建设，提高自主创新能力，把长株潭国家自主创新示范区建设成为创新驱动发展引领区、体制机制改革先行区、军民融合创新示范区和中西部地区发展新的增长极", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_92f6502760a3_1 (e : Point → Fact) :
    review check_92f6502760a3_1 e = .consistent ↔
    e (.aim check_92f6502760a3_1.purpose) = .yes ∧ e (.localFacts check_92f6502760a3_1.locality) = .yes ∧
    (∀ s ∈ check_92f6502760a3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_92f6502760a3_1.general, e (.general s) = .yes) :=
  consistent_iff check_92f6502760a3_1 e
example : tests check_92f6502760a3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第一条（节选）　为贯彻习近平生态文明思想，加强长株潭生态绿心保护，创新绿色转型发展路径和模式，发挥生态源地、生态屏障和生态融通功能，实现生态绿心保值增值，打造具有世界重要影响的城市群生态绿心，谱写中国式现代化湖南篇章，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a82c2c0dc2e1_1 : Rule :=
  ⟨"贯彻习近平生态文明思想，加强长株潭生态绿心保护，创新绿色转型发展路径和模式，发挥生态源地、生态屏障和生态融通功能，实现生态绿心保值增值，打造具有世界重要影响的城市群生态绿心，谱写中国式现代化湖南篇章", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_a82c2c0dc2e1_1 (e : Point → Fact) :
    review check_a82c2c0dc2e1_1 e = .consistent ↔
    e (.aim check_a82c2c0dc2e1_1.purpose) = .yes ∧ e (.localFacts check_a82c2c0dc2e1_1.locality) = .yes ∧
    (∀ s ∈ check_a82c2c0dc2e1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a82c2c0dc2e1_1.general, e (.general s) = .yes) :=
  consistent_iff check_a82c2c0dc2e1_1 e
example : tests check_a82c2c0dc2e1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
