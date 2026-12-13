import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第一条（节选）　为了打造国际商事争议解决和法律服务优选地，提升涉外法治保障和服务水平，营造市场化、法治化、国际化一流营商环境，根据《中华人民共和国仲裁法》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fa5052356a3c_1 : Rule :=
  ⟨"打造国际商事争议解决和法律服务优选地，提升涉外法治保障和服务水平，营造市场化、法治化、国际化一流营商环境", ["中华人民共和国仲裁法"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_fa5052356a3c_1 (e : Point → Fact) :
    review check_fa5052356a3c_1 e = .consistent ↔
    e (.aim check_fa5052356a3c_1.purpose) = .yes ∧ e (.localFacts check_fa5052356a3c_1.locality) = .yes ∧
    (∀ s ∈ check_fa5052356a3c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fa5052356a3c_1.general, e (.general s) = .yes) :=
  consistent_iff check_fa5052356a3c_1 e
example : tests check_fa5052356a3c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第一条（节选）　为了落实首都城市战略定位，推进北京国际科技创新中心建设，加快形成创新要素集聚、创新主体活跃、创新活动密集、创新生态优良、引领科技创新和产业变革的世界主要科学中心和创新高地，为实现高水平科技自立自强、建设科技强国提供战略支撑，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a06ed38236a5_1 : Rule :=
  ⟨"落实首都城市战略定位，推进北京国际科技创新中心建设，加快形成创新要素集聚、创新主体活跃、创新活动密集、创新生态优良、引领科技创新和产业变革的世界主要科学中心和创新高地，为实现高水平科技自立自强、建设科技强国提供战略支撑", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_a06ed38236a5_1 (e : Point → Fact) :
    review check_a06ed38236a5_1 e = .consistent ↔
    e (.aim check_a06ed38236a5_1.purpose) = .yes ∧ e (.localFacts check_a06ed38236a5_1.locality) = .yes ∧
    (∀ s ∈ check_a06ed38236a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a06ed38236a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_a06ed38236a5_1 e
example : tests check_a06ed38236a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第一条（节选）　为了规范住房租赁活动，保护租赁当事人合法权益，稳定住房租赁关系，促进住房租赁市场健康发展，推动实现住有所居，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_22d355d9b812_1 : Rule :=
  ⟨"规范住房租赁活动，保护租赁当事人合法权益，稳定住房租赁关系，促进住房租赁市场健康发展，推动实现住有所居", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_22d355d9b812_1 (e : Point → Fact) :
    review check_22d355d9b812_1 e = .consistent ↔
    e (.aim check_22d355d9b812_1.purpose) = .yes ∧ e (.localFacts check_22d355d9b812_1.locality) = .yes ∧
    (∀ s ∈ check_22d355d9b812_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_22d355d9b812_1.general, e (.general s) = .yes) :=
  consistent_iff check_22d355d9b812_1 e
example : tests check_22d355d9b812_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康、高质量发展，扩大城乡就业，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6c2c6488da41_1 : Rule :=
  ⟨"优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康、高质量发展，扩大城乡就业", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_6c2c6488da41_1 (e : Point → Fact) :
    review check_6c2c6488da41_1 e = .consistent ↔
    e (.aim check_6c2c6488da41_1.purpose) = .yes ∧ e (.localFacts check_6c2c6488da41_1.locality) = .yes ∧
    (∀ s ∈ check_6c2c6488da41_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c2c6488da41_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c2c6488da41_1 e
example : tests check_6c2c6488da41_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第一条（节选）　为了保守国家秘密，维护国家安全和利益，保障经济社会健康发展，根据《中华人民共和国保守国家秘密法》《中华人民共和国保守国家秘密法实施条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b82d056c48b1_1 : Rule :=
  ⟨"保守国家秘密，维护国家安全和利益，保障经济社会健康发展", ["中华人民共和国保守国家秘密法", "中华人民共和国保守国家秘密法实施条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_b82d056c48b1_1 (e : Point → Fact) :
    review check_b82d056c48b1_1 e = .consistent ↔
    e (.aim check_b82d056c48b1_1.purpose) = .yes ∧ e (.localFacts check_b82d056c48b1_1.locality) = .yes ∧
    (∀ s ∈ check_b82d056c48b1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b82d056c48b1_1.general, e (.general s) = .yes) :=
  consistent_iff check_b82d056c48b1_1 e
example : tests check_b82d056c48b1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第一条（节选）　为了积极应对人口老龄化，健全养老服务体系，满足养老服务需求，增进老年人福祉，推动养老服务高质量发展，根据《中华人民共和国老年人权益保障法》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a5d1e412c3da_1 : Rule :=
  ⟨"积极应对人口老龄化，健全养老服务体系，满足养老服务需求，增进老年人福祉，推动养老服务高质量发展", ["中华人民共和国老年人权益保障法"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_a5d1e412c3da_1 (e : Point → Fact) :
    review check_a5d1e412c3da_1 e = .consistent ↔
    e (.aim check_a5d1e412c3da_1.purpose) = .yes ∧ e (.localFacts check_a5d1e412c3da_1.locality) = .yes ∧
    (∀ s ∈ check_a5d1e412c3da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a5d1e412c3da_1.general, e (.general s) = .yes) :=
  consistent_iff check_a5d1e412c3da_1 e
example : tests check_a5d1e412c3da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第一条（节选）　为了规范农村股份合作企业的组织和行为，保护企业、合作股东和债权人的合法权益，促进农村经济发展，根据国家有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_60370634f57d_1 : Rule :=
  ⟨"规范农村股份合作企业的组织和行为，保护企业、合作股东和债权人的合法权益，促进农村经济发展", [], some "国家有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_60370634f57d_1 (e : Point → Fact) :
    review check_60370634f57d_1 e = .consistent ↔
    e (.aim check_60370634f57d_1.purpose) = .yes ∧ e (.localFacts check_60370634f57d_1.locality) = .yes ∧
    (∀ s ∈ check_60370634f57d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_60370634f57d_1.general, e (.general s) = .yes) :=
  consistent_iff check_60370634f57d_1 e
example : tests check_60370634f57d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《北京市国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_8019fab44716_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本市实际"⟩
theorem rule_8019fab44716_1 (e : Point → Fact) :
    review check_8019fab44716_1 e = .consistent ↔
    e (.aim check_8019fab44716_1.purpose) = .yes ∧ e (.localFacts check_8019fab44716_1.locality) = .yes ∧
    (∀ s ∈ check_8019fab44716_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8019fab44716_1.general, e (.general s) = .yes) :=
  consistent_iff check_8019fab44716_1 e
example : tests check_8019fab44716_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第一条（节选）　为了推进国际交往中心功能建设，促进本市高水平开放和高质量发展，提升城市国际化服务水平，创建有利于对外开放和交流交往的语言环境，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e7e0c051a5c6_1 : Rule :=
  ⟨"推进国际交往中心功能建设，促进本市高水平开放和高质量发展，提升城市国际化服务水平，创建有利于对外开放和交流交往的语言环境", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_e7e0c051a5c6_1 (e : Point → Fact) :
    review check_e7e0c051a5c6_1 e = .consistent ↔
    e (.aim check_e7e0c051a5c6_1.purpose) = .yes ∧ e (.localFacts check_e7e0c051a5c6_1.locality) = .yes ∧
    (∀ s ∈ check_e7e0c051a5c6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e7e0c051a5c6_1.general, e (.general s) = .yes) :=
  consistent_iff check_e7e0c051a5c6_1 e
example : tests check_e7e0c051a5c6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第一条（节选）　为切实保护耕地资源，对基本农田实行特殊保护，保障农业持续、稳定发展，根据《中华人民共和国土地管理法》和《中华人民共和国农业法》，结合本市实际情况，制定本条例。
制定目的与具名依据核对
-/
def check_afff081e271e_1 : Rule :=
  ⟨"切实保护耕地资源，对基本农田实行特殊保护，保障农业持续、稳定发展", ["中华人民共和国土地管理法", "中华人民共和国农业法"], none, "结合本市实际情况"⟩
theorem rule_afff081e271e_1 (e : Point → Fact) :
    review check_afff081e271e_1 e = .consistent ↔
    e (.aim check_afff081e271e_1.purpose) = .yes ∧ e (.localFacts check_afff081e271e_1.locality) = .yes ∧
    (∀ s ∈ check_afff081e271e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_afff081e271e_1.general, e (.general s) = .yes) :=
  consistent_iff check_afff081e271e_1 e
example : tests check_afff081e271e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本市实际情况，制定本办法。
制定目的与具名依据核对
-/
def check_5a30ec14cc75_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本市实际情况"⟩
theorem rule_5a30ec14cc75_1 (e : Point → Fact) :
    review check_5a30ec14cc75_1 e = .consistent ↔
    e (.aim check_5a30ec14cc75_1.purpose) = .yes ∧ e (.localFacts check_5a30ec14cc75_1.locality) = .yes ∧
    (∀ s ∈ check_5a30ec14cc75_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5a30ec14cc75_1.general, e (.general s) = .yes) :=
  consistent_iff check_5a30ec14cc75_1 e
example : tests check_5a30ec14cc75_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第一条（节选）　为了加强对文物的保护，根据《中华人民共和国文物保护法》等有关法律、法规，结合本市实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_d7fd767c9e16_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法"], some "等有关法律、法规", "结合本市实际情况"⟩
theorem rule_d7fd767c9e16_1 (e : Point → Fact) :
    review check_d7fd767c9e16_1 e = .consistent ↔
    e (.aim check_d7fd767c9e16_1.purpose) = .yes ∧ e (.localFacts check_d7fd767c9e16_1.locality) = .yes ∧
    (∀ s ∈ check_d7fd767c9e16_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d7fd767c9e16_1.general, e (.general s) = .yes) :=
  consistent_iff check_d7fd767c9e16_1 e
example : tests check_d7fd767c9e16_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，推动全域森林城市高质量发展，根据《中华人民共和国森林法》等法律、行政法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_663cc1b16af1_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，推动全域森林城市高质量发展", ["中华人民共和国森林法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_663cc1b16af1_1 (e : Point → Fact) :
    review check_663cc1b16af1_1 e = .consistent ↔
    e (.aim check_663cc1b16af1_1.purpose) = .yes ∧ e (.localFacts check_663cc1b16af1_1.locality) = .yes ∧
    (∀ s ∈ check_663cc1b16af1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_663cc1b16af1_1.general, e (.general s) = .yes) :=
  consistent_iff check_663cc1b16af1_1 e
example : tests check_663cc1b16af1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第一条（节选）　为了促进本市民办教育事业健康和可持续发展，根据《中华人民共和国民办教育促进法》以及有关法律、法规的规定，结合本市实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_637859406bb9_1 : Rule :=
  ⟨"促进本市民办教育事业健康和可持续发展", ["中华人民共和国民办教育促进法"], some "以及有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_637859406bb9_1 (e : Point → Fact) :
    review check_637859406bb9_1 e = .consistent ↔
    e (.aim check_637859406bb9_1.purpose) = .yes ∧ e (.localFacts check_637859406bb9_1.locality) = .yes ∧
    (∀ s ∈ check_637859406bb9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_637859406bb9_1.general, e (.general s) = .yes) :=
  consistent_iff check_637859406bb9_1 e
example : tests check_637859406bb9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第一条（节选）　为了加强审计监督，规范审计行为，维护财政经济秩序，提高财政资金使用效益，发挥审计的监督、风险防范和完善制度建设功能，促进廉政建设，保障经济和社会健康发展，根据《中华人民共和国审计法》《中华人民共和国审计法实施条例》及其他有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_acffbde165ae_1 : Rule :=
  ⟨"加强审计监督，规范审计行为，维护财政经济秩序，提高财政资金使用效益，发挥审计的监督、风险防范和完善制度建设功能，促进廉政建设，保障经济和社会健康发展", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "及其他有关法律、法规", "结合本市实际情况"⟩
theorem rule_acffbde165ae_1 (e : Point → Fact) :
    review check_acffbde165ae_1 e = .consistent ↔
    e (.aim check_acffbde165ae_1.purpose) = .yes ∧ e (.localFacts check_acffbde165ae_1.locality) = .yes ∧
    (∀ s ∈ check_acffbde165ae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_acffbde165ae_1.general, e (.general s) = .yes) :=
  consistent_iff check_acffbde165ae_1 e
example : tests check_acffbde165ae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1885527c062b_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_1885527c062b_1 (e : Point → Fact) :
    review check_1885527c062b_1 e = .consistent ↔
    e (.aim check_1885527c062b_1.purpose) = .yes ∧ e (.localFacts check_1885527c062b_1.locality) = .yes ∧
    (∀ s ∈ check_1885527c062b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1885527c062b_1.general, e (.general s) = .yes) :=
  consistent_iff check_1885527c062b_1 e
example : tests check_1885527c062b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第一条（节选）　为了贯彻习近平生态文明思想，践行绿水青山就是金山银山理念，落实北京城市总体规划，推动生态涵养区生态保护和绿色发展，实施绿色北京战略，保障首都生态安全，促进区域协调发展，建设国际一流的和谐宜居之都，根据有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_3c0366df0d92_1 : Rule :=
  ⟨"贯彻习近平生态文明思想，践行绿水青山就是金山银山理念，落实北京城市总体规划，推动生态涵养区生态保护和绿色发展，实施绿色北京战略，保障首都生态安全，促进区域协调发展，建设国际一流的和谐宜居之都", [], some "有关法律、行政法规", "结合本市实际情况"⟩
theorem rule_3c0366df0d92_1 (e : Point → Fact) :
    review check_3c0366df0d92_1 e = .consistent ↔
    e (.aim check_3c0366df0d92_1.purpose) = .yes ∧ e (.localFacts check_3c0366df0d92_1.locality) = .yes ∧
    (∀ s ∈ check_3c0366df0d92_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3c0366df0d92_1.general, e (.general s) = .yes) :=
  consistent_iff check_3c0366df0d92_1 e
example : tests check_3c0366df0d92_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，客观反映本市经济社会发展状况，发挥统计在服务经济社会发展和城市建设管理中的重要作用，根据《中华人民共和国统计法》，结合本市实际情况，制定本条例。
制定目的与具名依据核对
-/
def check_a87a2afb3323_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，客观反映本市经济社会发展状况，发挥统计在服务经济社会发展和城市建设管理中的重要作用", ["中华人民共和国统计法"], none, "结合本市实际情况"⟩
theorem rule_a87a2afb3323_1 (e : Point → Fact) :
    review check_a87a2afb3323_1 e = .consistent ↔
    e (.aim check_a87a2afb3323_1.purpose) = .yes ∧ e (.localFacts check_a87a2afb3323_1.locality) = .yes ∧
    (∀ s ∈ check_a87a2afb3323_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a87a2afb3323_1.general, e (.general s) = .yes) :=
  consistent_iff check_a87a2afb3323_1 e
example : tests check_a87a2afb3323_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第一条（节选）　为了奖励和保护见义勇为人员，弘扬社会正气，加强社会主义精神文明建设，根据有关法律、法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_3a47361a5cba_1 : Rule :=
  ⟨"奖励和保护见义勇为人员，弘扬社会正气，加强社会主义精神文明建设", [], some "有关法律、法规", "结合本市实际情况"⟩
theorem rule_3a47361a5cba_1 (e : Point → Fact) :
    review check_3a47361a5cba_1 e = .consistent ↔
    e (.aim check_3a47361a5cba_1.purpose) = .yes ∧ e (.localFacts check_3a47361a5cba_1.locality) = .yes ∧
    (∀ s ∈ check_3a47361a5cba_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a47361a5cba_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a47361a5cba_1 e
example : tests check_3a47361a5cba_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第一条（节选）　为了加强长城保护，规范长城利用行为，弘扬长城精神，传承长城文化，根据《中华人民共和国文物保护法》、《长城保护条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d89de885c8e2_1 : Rule :=
  ⟨"加强长城保护，规范长城利用行为，弘扬长城精神，传承长城文化", ["中华人民共和国文物保护法", "长城保护条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_d89de885c8e2_1 (e : Point → Fact) :
    review check_d89de885c8e2_1 e = .consistent ↔
    e (.aim check_d89de885c8e2_1.purpose) = .yes ∧ e (.localFacts check_d89de885c8e2_1.locality) = .yes ∧
    (∀ s ∈ check_d89de885c8e2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d89de885c8e2_1.general, e (.general s) = .yes) :=
  consistent_iff check_d89de885c8e2_1 e
example : tests check_d89de885c8e2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第一条（节选）　为了规范集体协商和签订、履行集体合同的行为，维护劳动者和用人单位的合法权益，建立和谐稳定的劳动关系，根据《中华人民共和国劳动法》和《中华人民共和国工会法》，结合本市实际情况，制定本条例。
制定目的与具名依据核对
-/
def check_6c4a53bd9021_1 : Rule :=
  ⟨"规范集体协商和签订、履行集体合同的行为，维护劳动者和用人单位的合法权益，建立和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国工会法"], none, "结合本市实际情况"⟩
theorem rule_6c4a53bd9021_1 (e : Point → Fact) :
    review check_6c4a53bd9021_1 e = .consistent ↔
    e (.aim check_6c4a53bd9021_1.purpose) = .yes ∧ e (.localFacts check_6c4a53bd9021_1.locality) = .yes ∧
    (∀ s ∈ check_6c4a53bd9021_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c4a53bd9021_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c4a53bd9021_1 e
example : tests check_6c4a53bd9021_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

end LocalLaw.Supplement
