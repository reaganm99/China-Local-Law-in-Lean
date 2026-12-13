import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第一条（节选）　为了加强南京城墙保护，促进城墙合理利用，彰显历史文化名城特色，根据《中华人民共和国文物保护法》、《江苏省历史文化名城名镇保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_36ace71d0dac_1 : Rule :=
  ⟨"加强南京城墙保护，促进城墙合理利用，彰显历史文化名城特色", ["中华人民共和国文物保护法", "江苏省历史文化名城名镇保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_36ace71d0dac_1 (e : Point → Fact) :
    review check_36ace71d0dac_1 e = .consistent ↔
    e (.aim check_36ace71d0dac_1.purpose) = .yes ∧ e (.localFacts check_36ace71d0dac_1.locality) = .yes ∧
    (∀ s ∈ check_36ace71d0dac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_36ace71d0dac_1.general, e (.general s) = .yes) :=
  consistent_iff check_36ace71d0dac_1 e
example : tests check_36ace71d0dac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第一条（节选）　为了科学规划和保护中小学、幼儿园用地，保障中小学、幼儿园规划建设与城市发展、人口增长相适应，推进学校标准化建设，促进教育事业优先发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2b08650ee011_1 : Rule :=
  ⟨"科学规划和保护中小学、幼儿园用地，保障中小学、幼儿园规划建设与城市发展、人口增长相适应，推进学校标准化建设，促进教育事业优先发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2b08650ee011_1 (e : Point → Fact) :
    review check_2b08650ee011_1 e = .consistent ↔
    e (.aim check_2b08650ee011_1.purpose) = .yes ∧ e (.localFacts check_2b08650ee011_1.locality) = .yes ∧
    (∀ s ∈ check_2b08650ee011_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2b08650ee011_1.general, e (.general s) = .yes) :=
  consistent_iff check_2b08650ee011_1 e
example : tests check_2b08650ee011_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第一条（节选）　为促进技术转移，推动技术创新，规范技术转移行为，维护技术转移各方合法权益，推动科学技术为经济建设和社会发展服务，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_69fd8b4c0f87_1 : Rule :=
  ⟨"促进技术转移，推动技术创新，规范技术转移行为，维护技术转移各方合法权益，推动科学技术为经济建设和社会发展服务", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法"], some "等法律法规", "结合本市实际"⟩
theorem rule_69fd8b4c0f87_1 (e : Point → Fact) :
    review check_69fd8b4c0f87_1 e = .consistent ↔
    e (.aim check_69fd8b4c0f87_1.purpose) = .yes ∧ e (.localFacts check_69fd8b4c0f87_1.locality) = .yes ∧
    (∀ s ∈ check_69fd8b4c0f87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_69fd8b4c0f87_1.general, e (.general s) = .yes) :=
  consistent_iff check_69fd8b4c0f87_1 e
example : tests check_69fd8b4c0f87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第一条（节选）　为了规范养犬和养犬管理行为，保障公民人身健康和安全，维护市容环境和公共秩序，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7856588b0f28_1 : Rule :=
  ⟨"规范养犬和养犬管理行为，保障公民人身健康和安全，维护市容环境和公共秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7856588b0f28_1 (e : Point → Fact) :
    review check_7856588b0f28_1 e = .consistent ↔
    e (.aim check_7856588b0f28_1.purpose) = .yes ∧ e (.localFacts check_7856588b0f28_1.locality) = .yes ∧
    (∀ s ∈ check_7856588b0f28_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7856588b0f28_1.general, e (.general s) = .yes) :=
  consistent_iff check_7856588b0f28_1 e
example : tests check_7856588b0f28_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第一条（节选）　为了加强南朝陵墓石刻保护，挖掘南朝陵墓石刻承载的历史、文化、艺术价值，传承中华民族优秀历史文化遗产，推动文明交流互鉴，根据《中华人民共和国文物保护法》、《江苏省文物保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d871679cdd1c_1 : Rule :=
  ⟨"加强南朝陵墓石刻保护，挖掘南朝陵墓石刻承载的历史、文化、艺术价值，传承中华民族优秀历史文化遗产，推动文明交流互鉴", ["中华人民共和国文物保护法", "江苏省文物保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_d871679cdd1c_1 (e : Point → Fact) :
    review check_d871679cdd1c_1 e = .consistent ↔
    e (.aim check_d871679cdd1c_1.purpose) = .yes ∧ e (.localFacts check_d871679cdd1c_1.locality) = .yes ∧
    (∀ s ∈ check_d871679cdd1c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d871679cdd1c_1.general, e (.general s) = .yes) :=
  consistent_iff check_d871679cdd1c_1 e
example : tests check_d871679cdd1c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第一条（节选）　为了表彰和鼓励为本市作出突出贡献的市外人士，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定，结合本市实际，制定本条例。
制定目的与具名依据核对
-/
def check_09e123a1c40b_1 : Rule :=
  ⟨"表彰和鼓励为本市作出突出贡献的市外人士", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合本市实际"⟩
theorem rule_09e123a1c40b_1 (e : Point → Fact) :
    review check_09e123a1c40b_1 e = .consistent ↔
    e (.aim check_09e123a1c40b_1.purpose) = .yes ∧ e (.localFacts check_09e123a1c40b_1.locality) = .yes ∧
    (∀ s ∈ check_09e123a1c40b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_09e123a1c40b_1.general, e (.general s) = .yes) :=
  consistent_iff check_09e123a1c40b_1 e
example : tests check_09e123a1c40b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第一条（节选）　为了加强政府投资建设项目审计监督，规范投资行为，提高投资效益，根据《中华人民共和国审计法》等相关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b57331b048d5_1 : Rule :=
  ⟨"加强政府投资建设项目审计监督，规范投资行为，提高投资效益", ["中华人民共和国审计法"], some "等相关规定", "结合本市实际"⟩
theorem rule_b57331b048d5_1 (e : Point → Fact) :
    review check_b57331b048d5_1 e = .consistent ↔
    e (.aim check_b57331b048d5_1.purpose) = .yes ∧ e (.localFacts check_b57331b048d5_1.locality) = .yes ∧
    (∀ s ∈ check_b57331b048d5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b57331b048d5_1.general, e (.general s) = .yes) :=
  consistent_iff check_b57331b048d5_1 e
example : tests check_b57331b048d5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和倡导文明行为，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_df0d94c62513_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和倡导文明行为，提高公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_df0d94c62513_1 (e : Point → Fact) :
    review check_df0d94c62513_1 e = .consistent ↔
    e (.aim check_df0d94c62513_1.purpose) = .yes ∧ e (.localFacts check_df0d94c62513_1.locality) = .yes ∧
    (∀ s ∈ check_df0d94c62513_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_df0d94c62513_1.general, e (.general s) = .yes) :=
  consistent_iff check_df0d94c62513_1 e
example : tests check_df0d94c62513_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第一条（节选）　为了加强档案事业建设，有效保护和利用档案，为国民经济和社会发展服务，根据《中华人民共和国档案法》和《江苏省档案管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9e9aaedc9ae2_1 : Rule :=
  ⟨"加强档案事业建设，有效保护和利用档案，为国民经济和社会发展服务", ["中华人民共和国档案法", "江苏省档案管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_9e9aaedc9ae2_1 (e : Point → Fact) :
    review check_9e9aaedc9ae2_1 e = .consistent ↔
    e (.aim check_9e9aaedc9ae2_1.purpose) = .yes ∧ e (.localFacts check_9e9aaedc9ae2_1.locality) = .yes ∧
    (∀ s ∈ check_9e9aaedc9ae2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9e9aaedc9ae2_1.general, e (.general s) = .yes) :=
  consistent_iff check_9e9aaedc9ae2_1 e
example : tests check_9e9aaedc9ae2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第一条（节选）　为了维护残疾人的合法权益，促进残疾人事业全面发展，保障残疾人平等充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》《江苏省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b6dd69a2af10_1 : Rule :=
  ⟨"维护残疾人的合法权益，促进残疾人事业全面发展，保障残疾人平等充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "江苏省残疾人保障条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_b6dd69a2af10_1 (e : Point → Fact) :
    review check_b6dd69a2af10_1 e = .consistent ↔
    e (.aim check_b6dd69a2af10_1.purpose) = .yes ∧ e (.localFacts check_b6dd69a2af10_1.locality) = .yes ∧
    (∀ s ∈ check_b6dd69a2af10_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b6dd69a2af10_1.general, e (.general s) = .yes) :=
  consistent_iff check_b6dd69a2af10_1 e
example : tests check_b6dd69a2af10_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第一条（节选）　为了加强社会信用体系建设，创新社会治理，完善社会主义市场经济体制，弘扬和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_515e0fb155dc_1 : Rule :=
  ⟨"加强社会信用体系建设，创新社会治理，完善社会主义市场经济体制，弘扬和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_515e0fb155dc_1 (e : Point → Fact) :
    review check_515e0fb155dc_1 e = .consistent ↔
    e (.aim check_515e0fb155dc_1.purpose) = .yes ∧ e (.localFacts check_515e0fb155dc_1.locality) = .yes ∧
    (∀ s ∈ check_515e0fb155dc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_515e0fb155dc_1.general, e (.general s) = .yes) :=
  consistent_iff check_515e0fb155dc_1 e
example : tests check_515e0fb155dc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第一条（节选）　为了充分发挥科学技术第一生产力、人才第一资源、创新第一动力的作用，持续深入实施科教兴国战略、人才强国战略、创新驱动发展战略，服务高水平科技自立自强，加快构建现代化产业体系，打造具有全球影响力的产业科技创新中心主承载区，建设东部产业创新中心和区域性科技创新高地，推动以科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》《江苏省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3287e27298cb_1 : Rule :=
  ⟨"充分发挥科学技术第一生产力、人才第一资源、创新第一动力的作用，持续深入实施科教兴国战略、人才强国战略、创新驱动发展战略，服务高水平科技自立自强，加快构建现代化产业体系，打造具有全球影响力的产业科技创新中心主承载区，建设东部产业创新中心和区域性科技创新高地，推动以科技创新支撑和引领经济社会高质量发展", ["中华人民共和国科学技术进步法", "江苏省科学技术进步条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_3287e27298cb_1 (e : Point → Fact) :
    review check_3287e27298cb_1 e = .consistent ↔
    e (.aim check_3287e27298cb_1.purpose) = .yes ∧ e (.localFacts check_3287e27298cb_1.locality) = .yes ∧
    (∀ s ∈ check_3287e27298cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3287e27298cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_3287e27298cb_1 e
example : tests check_3287e27298cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第一条（节选）　为了加强雨花台烈士陵园的保护和管理，宣传和弘扬雨花英烈事迹与精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3cadbf8f573a_1 : Rule :=
  ⟨"加强雨花台烈士陵园的保护和管理，宣传和弘扬雨花英烈事迹与精神，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_3cadbf8f573a_1 (e : Point → Fact) :
    review check_3cadbf8f573a_1 e = .consistent ↔
    e (.aim check_3cadbf8f573a_1.purpose) = .yes ∧ e (.localFacts check_3cadbf8f573a_1.locality) = .yes ∧
    (∀ s ∈ check_3cadbf8f573a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3cadbf8f573a_1.general, e (.general s) = .yes) :=
  consistent_iff check_3cadbf8f573a_1 e
example : tests check_3cadbf8f573a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
