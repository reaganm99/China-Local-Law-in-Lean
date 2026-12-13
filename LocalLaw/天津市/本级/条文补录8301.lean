import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第一条（节选）　为实现人口与经济、社会、资源、环境的协调发展，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，维护公民的合法权益，根据《中华人民共和国人口与计划生育法》和有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_a0fc0b3c2f55_1 : Rule :=
  ⟨"实现人口与经济、社会、资源、环境的协调发展，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口结构，促进人口长期均衡发展，维护公民的合法权益", ["中华人民共和国人口与计划生育法"], some "和有关法律、法规", "结合本市实际情况"⟩
theorem rule_a0fc0b3c2f55_1 (e : Point → Fact) :
    review check_a0fc0b3c2f55_1 e = .consistent ↔
    e (.aim check_a0fc0b3c2f55_1.purpose) = .yes ∧ e (.localFacts check_a0fc0b3c2f55_1.locality) = .yes ∧
    (∀ s ∈ check_a0fc0b3c2f55_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a0fc0b3c2f55_1.general, e (.general s) = .yes) :=
  consistent_iff check_a0fc0b3c2f55_1 e
example : tests check_a0fc0b3c2f55_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第一条（节选）　为了优化人才发展环境，加快集聚爱国奉献的各方面优秀人才，激发人才创新创业活力，推进实施人才强市战略，为全面建设社会主义现代化大都市提供人才智力保障，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_78f151ec4977_1 : Rule :=
  ⟨"优化人才发展环境，加快集聚爱国奉献的各方面优秀人才，激发人才创新创业活力，推进实施人才强市战略，为全面建设社会主义现代化大都市提供人才智力保障", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_78f151ec4977_1 (e : Point → Fact) :
    review check_78f151ec4977_1 e = .consistent ↔
    e (.aim check_78f151ec4977_1.purpose) = .yes ∧ e (.localFacts check_78f151ec4977_1.locality) = .yes ∧
    (∀ s ∈ check_78f151ec4977_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_78f151ec4977_1.general, e (.general s) = .yes) :=
  consistent_iff check_78f151ec4977_1 e
example : tests check_78f151ec4977_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护劳动关系双方合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》等法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_47fa301e08d2_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护劳动关系双方合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法"], some "等法律、法规", "结合本市实际情况"⟩
theorem rule_47fa301e08d2_1 (e : Point → Fact) :
    review check_47fa301e08d2_1 e = .consistent ↔
    e (.aim check_47fa301e08d2_1.purpose) = .yes ∧ e (.localFacts check_47fa301e08d2_1.locality) = .yes ∧
    (∀ s ∈ check_47fa301e08d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_47fa301e08d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_47fa301e08d2_1 e
example : tests check_47fa301e08d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第一条（节选）　为了优化营商环境，提高政务服务水平，平等保护各类市场主体合法权益，激发市场活力，推进经济社会高质量发展，根据有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_f1fa9058ea0b_1 : Rule :=
  ⟨"优化营商环境，提高政务服务水平，平等保护各类市场主体合法权益，激发市场活力，推进经济社会高质量发展", [], some "有关法律、行政法规", "结合本市实际情况"⟩
theorem rule_f1fa9058ea0b_1 (e : Point → Fact) :
    review check_f1fa9058ea0b_1 e = .consistent ↔
    e (.aim check_f1fa9058ea0b_1.purpose) = .yes ∧ e (.localFacts check_f1fa9058ea0b_1.locality) = .yes ∧
    (∀ s ∈ check_f1fa9058ea0b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f1fa9058ea0b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f1fa9058ea0b_1 e
example : tests check_f1fa9058ea0b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第一条（节选）　为了发展本市供热事业，规范供热用热行为，维护用热户和供热单位的合法权益，根据国家有关法律、法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_0ce0f903c0b2_1 : Rule :=
  ⟨"发展本市供热事业，规范供热用热行为，维护用热户和供热单位的合法权益", [], some "国家有关法律、法规", "结合本市实际情况"⟩
theorem rule_0ce0f903c0b2_1 (e : Point → Fact) :
    review check_0ce0f903c0b2_1 e = .consistent ↔
    e (.aim check_0ce0f903c0b2_1.purpose) = .yes ∧ e (.localFacts check_0ce0f903c0b2_1.locality) = .yes ∧
    (∀ s ∈ check_0ce0f903c0b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0ce0f903c0b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_0ce0f903c0b2_1 e
example : tests check_0ce0f903c0b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第一条（节选）　为了改善中小企业发展环境，促进中小企业健康、快速发展，扩大城乡就业，依据《中华人民共和国中小企业促进法》等法律、行政法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_fd08311c2ccb_1 : Rule :=
  ⟨"改善中小企业发展环境，促进中小企业健康、快速发展，扩大城乡就业", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合本市实际情况"⟩
theorem rule_fd08311c2ccb_1 (e : Point → Fact) :
    review check_fd08311c2ccb_1 e = .consistent ↔
    e (.aim check_fd08311c2ccb_1.purpose) = .yes ∧ e (.localFacts check_fd08311c2ccb_1.locality) = .yes ∧
    (∀ s ∈ check_fd08311c2ccb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fd08311c2ccb_1.general, e (.general s) = .yes) :=
  consistent_iff check_fd08311c2ccb_1 e
example : tests check_fd08311c2ccb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192797037a11097
原文节选
第一条（节选）　为了促进会展业高质量发展，优化会展业发展环境，打造北方会展之都，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cadd6af4b158_1 : Rule :=
  ⟨"促进会展业高质量发展，优化会展业发展环境，打造北方会展之都", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_cadd6af4b158_1 (e : Point → Fact) :
    review check_cadd6af4b158_1 e = .consistent ↔
    e (.aim check_cadd6af4b158_1.purpose) = .yes ∧ e (.localFacts check_cadd6af4b158_1.locality) = .yes ∧
    (∀ s ∈ check_cadd6af4b158_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cadd6af4b158_1.general, e (.general s) = .yes) :=
  consistent_iff check_cadd6af4b158_1 e
example : tests check_cadd6af4b158_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第一条（节选）　为了促进天开高教科创园高质量发展，打造具有全球影响力的新知识、新技术、新业态重要发源地，加快发展新质生产力，全面建设社会主义现代化大都市，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_02801c824f6b_1 : Rule :=
  ⟨"促进天开高教科创园高质量发展，打造具有全球影响力的新知识、新技术、新业态重要发源地，加快发展新质生产力，全面建设社会主义现代化大都市", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_02801c824f6b_1 (e : Point → Fact) :
    review check_02801c824f6b_1 e = .consistent ↔
    e (.aim check_02801c824f6b_1.purpose) = .yes ∧ e (.localFacts check_02801c824f6b_1.locality) = .yes ∧
    (∀ s ∈ check_02801c824f6b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_02801c824f6b_1.general, e (.general s) = .yes) :=
  consistent_iff check_02801c824f6b_1 e
example : tests check_02801c824f6b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第一条（节选）　为了促进智能网联汽车产业高质量发展，推动创新应用，强化安全保障，加快发展新质生产力，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2deb94a4c7e5_1 : Rule :=
  ⟨"促进智能网联汽车产业高质量发展，推动创新应用，强化安全保障，加快发展新质生产力", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_2deb94a4c7e5_1 (e : Point → Fact) :
    review check_2deb94a4c7e5_1 e = .consistent ↔
    e (.aim check_2deb94a4c7e5_1.purpose) = .yes ∧ e (.localFacts check_2deb94a4c7e5_1.locality) = .yes ∧
    (∀ s ∈ check_2deb94a4c7e5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2deb94a4c7e5_1.general, e (.general s) = .yes) :=
  consistent_iff check_2deb94a4c7e5_1 e
example : tests check_2deb94a4c7e5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第一条（节选）　为了贯彻实施劳动和社会保障法律、法规，维护劳动者和用人单位的合法权益，规范劳动和社会保障监察行为，根据《中华人民共和国劳动法》和有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_fdd56c4e47df_1 : Rule :=
  ⟨"贯彻实施劳动和社会保障法律、法规，维护劳动者和用人单位的合法权益，规范劳动和社会保障监察行为", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合本市实际情况"⟩
theorem rule_fdd56c4e47df_1 (e : Point → Fact) :
    review check_fdd56c4e47df_1 e = .consistent ↔
    e (.aim check_fdd56c4e47df_1.purpose) = .yes ∧ e (.localFacts check_fdd56c4e47df_1.locality) = .yes ∧
    (∀ s ∈ check_fdd56c4e47df_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fdd56c4e47df_1.general, e (.general s) = .yes) :=
  consistent_iff check_fdd56c4e47df_1 e
example : tests check_fdd56c4e47df_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第一条（节选）　为了规范本市区人民代表大会常务委员会街道工作委员会的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_ce5d489fbbe3_1 : Rule :=
  ⟨"规范本市区人民代表大会常务委员会街道工作委员会的工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等法律规定", "结合本市实际情况"⟩
theorem rule_ce5d489fbbe3_1 (e : Point → Fact) :
    review check_ce5d489fbbe3_1 e = .consistent ↔
    e (.aim check_ce5d489fbbe3_1.purpose) = .yes ∧ e (.localFacts check_ce5d489fbbe3_1.locality) = .yes ∧
    (∀ s ∈ check_ce5d489fbbe3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce5d489fbbe3_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce5d489fbbe3_1 e
example : tests check_ce5d489fbbe3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第一条（节选）　为了加强对历史文化名城的保护，传承和弘扬中华优秀传统文化，创新发展津派文化，推动以文化人、以文惠民、以文润城、以文兴业，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cb0a147a2168_1 : Rule :=
  ⟨"加强对历史文化名城的保护，传承和弘扬中华优秀传统文化，创新发展津派文化，推动以文化人、以文惠民、以文润城、以文兴业", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_cb0a147a2168_1 (e : Point → Fact) :
    review check_cb0a147a2168_1 e = .consistent ↔
    e (.aim check_cb0a147a2168_1.purpose) = .yes ∧ e (.localFacts check_cb0a147a2168_1.locality) = .yes ∧
    (∀ s ∈ check_cb0a147a2168_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cb0a147a2168_1.general, e (.general s) = .yes) :=
  consistent_iff check_cb0a147a2168_1 e
example : tests check_cb0a147a2168_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第一条（节选）　为了防止食品浪费，在全社会营造浪费可耻、节约为荣的氛围，弘扬中华民族传统美德，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》和有关法律、行政法规的规定，结合本市实际情况，制定本规定。
制定目的与混合依据核对
-/
def check_6a6e1f1f0643_1 : Rule :=
  ⟨"防止食品浪费，在全社会营造浪费可耻、节约为荣的氛围，弘扬中华民族传统美德，践行社会主义核心价值观", ["中华人民共和国反食品浪费法"], some "和有关法律、行政法规的规定", "结合本市实际情况"⟩
theorem rule_6a6e1f1f0643_1 (e : Point → Fact) :
    review check_6a6e1f1f0643_1 e = .consistent ↔
    e (.aim check_6a6e1f1f0643_1.purpose) = .yes ∧ e (.localFacts check_6a6e1f1f0643_1.locality) = .yes ∧
    (∀ s ∈ check_6a6e1f1f0643_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a6e1f1f0643_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a6e1f1f0643_1 e
example : tests check_6a6e1f1f0643_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第一条（节选）　为了践行人民城市理念，推进城市更新行动，促进城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b8083ba54a43_1 : Rule :=
  ⟨"践行人民城市理念，推进城市更新行动，促进城市高质量发展，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_b8083ba54a43_1 (e : Point → Fact) :
    review check_b8083ba54a43_1 e = .consistent ↔
    e (.aim check_b8083ba54a43_1.purpose) = .yes ∧ e (.localFacts check_b8083ba54a43_1.locality) = .yes ∧
    (∀ s ∈ check_b8083ba54a43_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8083ba54a43_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8083ba54a43_1 e
example : tests check_b8083ba54a43_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第一条（节选）　为保障城镇企业职工退休后的基本生活，根据《中华人民共和国劳动法》和有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_8f06f2d45a09_1 : Rule :=
  ⟨"保障城镇企业职工退休后的基本生活", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合本市实际情况"⟩
theorem rule_8f06f2d45a09_1 (e : Point → Fact) :
    review check_8f06f2d45a09_1 e = .consistent ↔
    e (.aim check_8f06f2d45a09_1.purpose) = .yes ∧ e (.localFacts check_8f06f2d45a09_1.locality) = .yes ∧
    (∀ s ∈ check_8f06f2d45a09_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8f06f2d45a09_1.general, e (.general s) = .yes) :=
  consistent_iff check_8f06f2d45a09_1 e
example : tests check_8f06f2d45a09_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第一条（节选）　为了保证本市各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和有关法律的规定，结合本市实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_05ecc0f8c64e_1 : Rule :=
  ⟨"保证本市各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和有关法律的规定", "结合本市实际情况"⟩
theorem rule_05ecc0f8c64e_1 (e : Point → Fact) :
    review check_05ecc0f8c64e_1 e = .consistent ↔
    e (.aim check_05ecc0f8c64e_1.purpose) = .yes ∧ e (.localFacts check_05ecc0f8c64e_1.locality) = .yes ∧
    (∀ s ∈ check_05ecc0f8c64e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_05ecc0f8c64e_1.general, e (.general s) = .yes) :=
  consistent_iff check_05ecc0f8c64e_1 e
example : tests check_05ecc0f8c64e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和有关法律、法规，结合本市实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_c74f1b2cd4e7_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法"], some "和有关法律、法规", "结合本市实际情况"⟩
theorem rule_c74f1b2cd4e7_1 (e : Point → Fact) :
    review check_c74f1b2cd4e7_1 e = .consistent ↔
    e (.aim check_c74f1b2cd4e7_1.purpose) = .yes ∧ e (.localFacts check_c74f1b2cd4e7_1.locality) = .yes ∧
    (∀ s ∈ check_c74f1b2cd4e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c74f1b2cd4e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_c74f1b2cd4e7_1 e
example : tests check_c74f1b2cd4e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第一条（节选）　为了彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_f8f99820d071_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本市实际"⟩
theorem rule_f8f99820d071_1 (e : Point → Fact) :
    review check_f8f99820d071_1 e = .consistent ↔
    e (.aim check_f8f99820d071_1.purpose) = .yes ∧ e (.localFacts check_f8f99820d071_1.locality) = .yes ∧
    (∀ s ∈ check_f8f99820d071_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f8f99820d071_1.general, e (.general s) = .yes) :=
  consistent_iff check_f8f99820d071_1 e
example : tests check_f8f99820d071_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第一条（节选）　为了加强审计监督，规范审计行为，维护财政经济秩序，提高财政资金使用效益，保障国民经济和社会健康发展，根据《中华人民共和国审计法》，结合本市实际情况，制定本条例。
制定目的与具名依据核对
-/
def check_6a4c89ac941f_1 : Rule :=
  ⟨"加强审计监督，规范审计行为，维护财政经济秩序，提高财政资金使用效益，保障国民经济和社会健康发展", ["中华人民共和国审计法"], none, "结合本市实际情况"⟩
theorem rule_6a4c89ac941f_1 (e : Point → Fact) :
    review check_6a4c89ac941f_1 e = .consistent ↔
    e (.aim check_6a4c89ac941f_1.purpose) = .yes ∧ e (.localFacts check_6a4c89ac941f_1.locality) = .yes ∧
    (∀ s ∈ check_6a4c89ac941f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a4c89ac941f_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a4c89ac941f_1 e
example : tests check_6a4c89ac941f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》和有关法律、行政法规规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c3fd5a83cc88_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法"], some "和有关法律、行政法规规定", "结合本市实际"⟩
theorem rule_c3fd5a83cc88_1 (e : Point → Fact) :
    review check_c3fd5a83cc88_1 e = .consistent ↔
    e (.aim check_c3fd5a83cc88_1.purpose) = .yes ∧ e (.localFacts check_c3fd5a83cc88_1.locality) = .yes ∧
    (∀ s ∈ check_c3fd5a83cc88_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c3fd5a83cc88_1.general, e (.general s) = .yes) :=
  consistent_iff check_c3fd5a83cc88_1 e
example : tests check_c3fd5a83cc88_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第一条（节选）　为了规范市场主体登记管理行为，推进法治化市场建设，维护良好市场秩序和市场主体合法权益，优化营商环境，根据有关法律、行政法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_7ca75783b055_1 : Rule :=
  ⟨"规范市场主体登记管理行为，推进法治化市场建设，维护良好市场秩序和市场主体合法权益，优化营商环境", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_7ca75783b055_1 (e : Point → Fact) :
    review check_7ca75783b055_1 e = .consistent ↔
    e (.aim check_7ca75783b055_1.purpose) = .yes ∧ e (.localFacts check_7ca75783b055_1.locality) = .yes ∧
    (∀ s ∈ check_7ca75783b055_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7ca75783b055_1.general, e (.general s) = .yes) :=
  consistent_iff check_7ca75783b055_1 e
example : tests check_7ca75783b055_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第一条（节选）　为了规范房地产交易行为，维护房地产交易秩序，保护房地产交易当事人的合法权益，促进经济和社会协调发展，根据有关法律、法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_fd2c5a07b0f7_1 : Rule :=
  ⟨"规范房地产交易行为，维护房地产交易秩序，保护房地产交易当事人的合法权益，促进经济和社会协调发展", [], some "有关法律、法规", "结合本市实际情况"⟩
theorem rule_fd2c5a07b0f7_1 (e : Point → Fact) :
    review check_fd2c5a07b0f7_1 e = .consistent ↔
    e (.aim check_fd2c5a07b0f7_1.purpose) = .yes ∧ e (.localFacts check_fd2c5a07b0f7_1.locality) = .yes ∧
    (∀ s ∈ check_fd2c5a07b0f7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fd2c5a07b0f7_1.general, e (.general s) = .yes) :=
  consistent_iff check_fd2c5a07b0f7_1 e
example : tests check_fd2c5a07b0f7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第一条（节选）　为了加强对文物的保护，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_1168d93fa383_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "等法律、法规规定", "结合本市实际情况"⟩
theorem rule_1168d93fa383_1 (e : Point → Fact) :
    review check_1168d93fa383_1 e = .consistent ↔
    e (.aim check_1168d93fa383_1.purpose) = .yes ∧ e (.localFacts check_1168d93fa383_1.locality) = .yes ∧
    (∀ s ∈ check_1168d93fa383_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1168d93fa383_1.general, e (.general s) = .yes) :=
  consistent_iff check_1168d93fa383_1 e
example : tests check_1168d93fa383_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》和有关法律、行政法规规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_e3984df81cb9_1 : Rule :=
  ⟨"保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "和有关法律、行政法规规定", "结合本市实际情况"⟩
theorem rule_e3984df81cb9_1 (e : Point → Fact) :
    review check_e3984df81cb9_1 e = .consistent ↔
    e (.aim check_e3984df81cb9_1.purpose) = .yes ∧ e (.localFacts check_e3984df81cb9_1.locality) = .yes ∧
    (∀ s ∈ check_e3984df81cb9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e3984df81cb9_1.general, e (.general s) = .yes) :=
  consistent_iff check_e3984df81cb9_1 e
example : tests check_e3984df81cb9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第一条（节选）　为了发展本市气象事业，规范气象工作，准确、及时地发布气象预报，防御气象灾害，合理开发利用和保护气候资源，发挥气象工作为经济建设、社会发展和人民生活服务的功能，根据《中华人民共和国气象法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_791c271d9640_1 : Rule :=
  ⟨"发展本市气象事业，规范气象工作，准确、及时地发布气象预报，防御气象灾害，合理开发利用和保护气候资源，发挥气象工作为经济建设、社会发展和人民生活服务的功能", ["中华人民共和国气象法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_791c271d9640_1 (e : Point → Fact) :
    review check_791c271d9640_1 e = .consistent ↔
    e (.aim check_791c271d9640_1.purpose) = .yes ∧ e (.localFacts check_791c271d9640_1.locality) = .yes ∧
    (∀ s ∈ check_791c271d9640_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_791c271d9640_1.general, e (.general s) = .yes) :=
  consistent_iff check_791c271d9640_1 e
example : tests check_791c271d9640_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第一条（节选）　为了规范畜牧业生产经营行为，保障畜禽和畜禽产品质量安全，促进畜牧业持续健康发展，根据《中华人民共和国畜牧法》和《中华人民共和国农产品质量安全法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_51f6bbf57ecc_1 : Rule :=
  ⟨"规范畜牧业生产经营行为，保障畜禽和畜禽产品质量安全，促进畜牧业持续健康发展", ["中华人民共和国畜牧法", "中华人民共和国农产品质量安全法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_51f6bbf57ecc_1 (e : Point → Fact) :
    review check_51f6bbf57ecc_1 e = .consistent ↔
    e (.aim check_51f6bbf57ecc_1.purpose) = .yes ∧ e (.localFacts check_51f6bbf57ecc_1.locality) = .yes ∧
    (∀ s ∈ check_51f6bbf57ecc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_51f6bbf57ecc_1.general, e (.general s) = .yes) :=
  consistent_iff check_51f6bbf57ecc_1 e
example : tests check_51f6bbf57ecc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，加强绿色生态屏障管控地区管理，促进生态文明建设，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_61ba3e15cbbf_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，加强绿色生态屏障管控地区管理，促进生态文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_61ba3e15cbbf_1 (e : Point → Fact) :
    review check_61ba3e15cbbf_1 e = .consistent ↔
    e (.aim check_61ba3e15cbbf_1.purpose) = .yes ∧ e (.localFacts check_61ba3e15cbbf_1.locality) = .yes ∧
    (∀ s ∈ check_61ba3e15cbbf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61ba3e15cbbf_1.general, e (.general s) = .yes) :=
  consistent_iff check_61ba3e15cbbf_1 e
example : tests check_61ba3e15cbbf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，服务科教兴国、人才强国、创新驱动发展战略，支撑中国式现代化先行区、示范区建设，根据《中华人民共和国职业教育法》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8b2b9d4ca953_1 : Rule :=
  ⟨"推动职业教育高质量发展，提高劳动者素质和技术技能水平，促进就业创业，服务科教兴国、人才强国、创新驱动发展战略，支撑中国式现代化先行区、示范区建设", ["中华人民共和国职业教育法"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_8b2b9d4ca953_1 (e : Point → Fact) :
    review check_8b2b9d4ca953_1 e = .consistent ↔
    e (.aim check_8b2b9d4ca953_1.purpose) = .yes ∧ e (.localFacts check_8b2b9d4ca953_1.locality) = .yes ∧
    (∀ s ∈ check_8b2b9d4ca953_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8b2b9d4ca953_1.general, e (.general s) = .yes) :=
  consistent_iff check_8b2b9d4ca953_1 e
example : tests check_8b2b9d4ca953_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第一条（节选）　为了加强对预算的审查监督，规范预算行为，强化预算约束，健全预算制度，提高预算管理水平，保障经济社会健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律的规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_83d7a4b95db2_1 : Rule :=
  ⟨"加强对预算的审查监督，规范预算行为，强化预算约束，健全预算制度，提高预算管理水平，保障经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律的规定", "结合本市实际情况"⟩
theorem rule_83d7a4b95db2_1 (e : Point → Fact) :
    review check_83d7a4b95db2_1 e = .consistent ↔
    e (.aim check_83d7a4b95db2_1.purpose) = .yes ∧ e (.localFacts check_83d7a4b95db2_1.locality) = .yes ∧
    (∀ s ∈ check_83d7a4b95db2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_83d7a4b95db2_1.general, e (.general s) = .yes) :=
  consistent_iff check_83d7a4b95db2_1 e
example : tests check_83d7a4b95db2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
