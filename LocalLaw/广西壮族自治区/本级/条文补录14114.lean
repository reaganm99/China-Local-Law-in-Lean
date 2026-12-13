import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第三条（节选）　本自治区将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，保证各类企业依法平等使用生产要素、公平参与市场竞争、同等受到法律保护，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，弘扬企业家精神，加大政策扶持和精准服务力度，为中小企业创立和发展营造稳定、公平、透明、可预期的良好环境。
并列工作原则逐项记录
-/
def check_1d5c2d7c2c8b_3 : Rule :=
  ⟨"本自治区将促进中小企业发展作为长期发展战略，坚持各类企业权利平等、机会平等、规则平等，保证各类企业依法平等使用生产要素、公平参与市场竞争、同等受到法律保护，对中小企业特别是其中的小型微型企业实行积极扶持、加强引导、完善服务、依法规范、保障权益的方针，弘扬企业家精神，加大政策扶持和精准服务力度，为中小企业创立和发展营造稳定、公平、透明、可预期的良好环境。", ["积极扶持", "加强引导", "完善服务", "依法规范", "保障权益"], .plain⟩
theorem rule_1d5c2d7c2c8b_3 (e : Evidence) :
    review check_1d5c2d7c2c8b_3 e = .recorded ↔ e.scope check_1d5c2d7c2c8b_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_1d5c2d7c2c8b_3.items ≠ [] ∧ (∀ x ∈ check_1d5c2d7c2c8b_3.items, e.item x = .yes) ∧
      relationFact check_1d5c2d7c2c8b_3 e = .yes :=
  recorded_iff check_1d5c2d7c2c8b_3 e
example : tests check_1d5c2d7c2c8b_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第三条（节选）　实施企业投资项目承诺制，应当遵循意思自治、形式审查、全程公开透明、智慧便捷高效的原则，统一清单告知、统一平台办理、统一信息共享、统一收费管理，赋予企业更大的经营自主权，降低制度性交易成本。
并列工作原则逐项记录
-/
def check_971ee6c30b3c_3 : Rule :=
  ⟨"实施企业投资项目承诺制，应当遵循意思自治、形式审查、全程公开透明、智慧便捷高效的原则，统一清单告知、统一平台办理、统一信息共享、统一收费管理，赋予企业更大的经营自主权，降低制度性交易成本。", ["意思自治", "形式审查", "全程公开透明", "智慧便捷高效"], .plain⟩
theorem rule_971ee6c30b3c_3 (e : Evidence) :
    review check_971ee6c30b3c_3 e = .recorded ↔ e.scope check_971ee6c30b3c_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_971ee6c30b3c_3.items ≠ [] ∧ (∀ x ∈ check_971ee6c30b3c_3.items, e.item x = .yes) ∧
      relationFact check_971ee6c30b3c_3 e = .yes :=
  recorded_iff check_971ee6c30b3c_3 e
example : tests check_971ee6c30b3c_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第三条（节选）　农村供水用水坚持城乡供水一体化和规模化集中供水发展方向,实行开发水源与节约用水相结合、政府主导与市场化运行相结合、生活用水优先与兼顾生产用水相结合、确保水质与保障水量相结合的原则。
原则的逐项及关联记录
-/
def check_a762b80d8c52_3 : Rule :=
  ⟨"农村供水用水坚持城乡供水一体化和规模化集中供水发展方向,实行开发水源与节约用水相结合、政府主导与市场化运行相结合、生活用水优先与兼顾生产用水相结合、确保水质与保障水量相结合的原则。", ["开发水源与节约用水相结合", "政府主导与市场化运行相结合", "生活用水优先与兼顾生产用水相结合", "确保水质与保障水量相结合"], .link⟩
theorem rule_a762b80d8c52_3 (e : Evidence) :
    review check_a762b80d8c52_3 e = .recorded ↔ e.scope check_a762b80d8c52_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_a762b80d8c52_3.items ≠ [] ∧ (∀ x ∈ check_a762b80d8c52_3.items, e.item x = .yes) ∧
      relationFact check_a762b80d8c52_3 e = .yes :=
  recorded_iff check_a762b80d8c52_3 e
example : tests check_a762b80d8c52_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第四条（节选）　北海银滩保护坚持保护优先、科学规划、统一管理、合理利用的原则。
并列工作原则逐项记录
-/
def check_a758dd9a3a8e_4 : Rule :=
  ⟨"北海银滩保护坚持保护优先、科学规划、统一管理、合理利用的原则。", ["保护优先", "科学规划", "统一管理", "合理利用"], .plain⟩
theorem rule_a758dd9a3a8e_4 (e : Evidence) :
    review check_a758dd9a3a8e_4 e = .recorded ↔ e.scope check_a758dd9a3a8e_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_a758dd9a3a8e_4.items ≠ [] ∧ (∀ x ∈ check_a758dd9a3a8e_4.items, e.item x = .yes) ∧
      relationFact check_a758dd9a3a8e_4 e = .yes :=
  recorded_iff check_a758dd9a3a8e_4 e
example : tests check_a758dd9a3a8e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第四条（节选）　古树名木保护应当有利于传承自然与社会发展历史，有利于弘扬生态文明和乡土文化，有利于推进乡村建设，坚持保护第一、合理利用、分级管理的原则，构建政府主导、属地负责、社会参与的工作机制。
并列工作原则逐项记录
-/
def check_84cb87b14cc1_4 : Rule :=
  ⟨"古树名木保护应当有利于传承自然与社会发展历史，有利于弘扬生态文明和乡土文化，有利于推进乡村建设，坚持保护第一、合理利用、分级管理的原则，构建政府主导、属地负责、社会参与的工作机制。", ["保护第一", "合理利用", "分级管理"], .plain⟩
theorem rule_84cb87b14cc1_4 (e : Evidence) :
    review check_84cb87b14cc1_4 e = .recorded ↔ e.scope check_84cb87b14cc1_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_84cb87b14cc1_4.items ≠ [] ∧ (∀ x ∈ check_84cb87b14cc1_4.items, e.item x = .yes) ∧
      relationFact check_84cb87b14cc1_4 e = .yes :=
  recorded_iff check_84cb87b14cc1_4 e
example : tests check_84cb87b14cc1_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十二条（节选）　县级以上人民政府负责投资促进工作的机构应当坚持专业化、市场化、法治化方向，不断创新工作机制和模式，引导有关机构和各类市场主体、社会组织以及其他社会力量共同开展投资促进工作，推动投资促进主体多元化、方式多样化。
并列措施记录核对
-/
def check_589507efeda6_12 : Rule :=
  ⟨"县级以上人民政府负责投资促进工作的机构应当坚持专业化、市场化、法治化方向，不断创新工作机制和模式，引导有关机构和各类市场主体、社会组织以及其他社会力量共同开展投资促进工作，推动投资促进主体多元化、方式多样化。", ["专业化", "市场化", "法治化方向"], .series⟩
theorem rule_589507efeda6_12 (e : Evidence) :
    review check_589507efeda6_12 e = .recorded ↔ e.scope check_589507efeda6_12.passage = .yes ∧ e.sameCase = .yes ∧
      check_589507efeda6_12.items ≠ [] ∧ (∀ x ∈ check_589507efeda6_12.items, e.item x = .yes) ∧
      relationFact check_589507efeda6_12 e = .yes :=
  recorded_iff check_589507efeda6_12 e
example : tests check_589507efeda6_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十四条（节选）　文物利用坚持合理、适度的原则。
并列工作原则逐项记录
-/
def check_9a7551d8aa07_34 : Rule :=
  ⟨"文物利用坚持合理、适度的原则。", ["合理", "适度"], .plain⟩
theorem rule_9a7551d8aa07_34 (e : Evidence) :
    review check_9a7551d8aa07_34 e = .recorded ↔ e.scope check_9a7551d8aa07_34.passage = .yes ∧ e.sameCase = .yes ∧
      check_9a7551d8aa07_34.items ≠ [] ∧ (∀ x ∈ check_9a7551d8aa07_34.items, e.item x = .yes) ∧
      relationFact check_9a7551d8aa07_34 e = .yes :=
  recorded_iff check_9a7551d8aa07_34 e
example : tests check_9a7551d8aa07_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第三条（节选）　骑楼街区的保护，应当遵循科学规划、保护优先、合理开发利用的原则。
并列工作原则逐项记录
-/
def check_224adb9e9170_3 : Rule :=
  ⟨"骑楼街区的保护，应当遵循科学规划、保护优先、合理开发利用的原则。", ["科学规划", "保护优先", "合理开发利用"], .plain⟩
theorem rule_224adb9e9170_3 (e : Evidence) :
    review check_224adb9e9170_3 e = .recorded ↔ e.scope check_224adb9e9170_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_224adb9e9170_3.items ≠ [] ∧ (∀ x ∈ check_224adb9e9170_3.items, e.item x = .yes) ∧
      relationFact check_224adb9e9170_3 e = .yes :=
  recorded_iff check_224adb9e9170_3 e
example : tests check_224adb9e9170_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三条（节选）　开发利用河道水资源和防治水害，应当服从流域综合规划和防洪总体安排，实行统一规划、统筹兼顾、综合整治、合理利用和积极保护的原则。
并列工作原则逐项记录
-/
def check_43bbf5a33ccd_3 : Rule :=
  ⟨"开发利用河道水资源和防治水害，应当服从流域综合规划和防洪总体安排，实行统一规划、统筹兼顾、综合整治、合理利用和积极保护的原则。", ["统一规划", "统筹兼顾", "综合整治", "合理利用和积极保护"], .plain⟩
theorem rule_43bbf5a33ccd_3 (e : Evidence) :
    review check_43bbf5a33ccd_3 e = .recorded ↔ e.scope check_43bbf5a33ccd_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_43bbf5a33ccd_3.items ≠ [] ∧ (∀ x ∈ check_43bbf5a33ccd_3.items, e.item x = .yes) ∧
      relationFact check_43bbf5a33ccd_3 e = .yes :=
  recorded_iff check_43bbf5a33ccd_3 e
example : tests check_43bbf5a33ccd_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，实行国家保障与社会参与相结合。
并列工作原则逐项记录
-/
def check_0418f6275e43_2 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，遵循公开、公平、公正的原则，实行国家保障与社会参与相结合。", ["公开", "公平", "公正"], .plain⟩
theorem rule_0418f6275e43_2 (e : Evidence) :
    review check_0418f6275e43_2 e = .recorded ↔ e.scope check_0418f6275e43_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_0418f6275e43_2.items ≠ [] ∧ (∀ x ∈ check_0418f6275e43_2.items, e.item x = .yes) ∧
      relationFact check_0418f6275e43_2 e = .yes :=
  recorded_iff check_0418f6275e43_2 e
example : tests check_0418f6275e43_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第四条（节选）　红色资源的保护传承，必须坚持中国共产党的领导，坚持辩证唯物主义和历史唯物主义世界观和方法论，坚持尊重史实、科学认定、规范管理、合理运用、强化教育、永续传承的原则，准确把握党的历史发展主题主线、主流本质，旗帜鲜明反对和抵制历史虚无主义，确保历史真实性、风貌完整性和文化延续性。
并列工作原则逐项记录
-/
def check_0e52eec342f2_4 : Rule :=
  ⟨"红色资源的保护传承，必须坚持中国共产党的领导，坚持辩证唯物主义和历史唯物主义世界观和方法论，坚持尊重史实、科学认定、规范管理、合理运用、强化教育、永续传承的原则，准确把握党的历史发展主题主线、主流本质，旗帜鲜明反对和抵制历史虚无主义，确保历史真实性、风貌完整性和文化延续性。", ["尊重史实", "科学认定", "规范管理", "合理运用", "强化教育", "永续传承"], .plain⟩
theorem rule_0e52eec342f2_4 (e : Evidence) :
    review check_0e52eec342f2_4 e = .recorded ↔ e.scope check_0e52eec342f2_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_0e52eec342f2_4.items ≠ [] ∧ (∀ x ∈ check_0e52eec342f2_4.items, e.item x = .yes) ∧
      relationFact check_0e52eec342f2_4 e = .yes :=
  recorded_iff check_0e52eec342f2_4 e
example : tests check_0e52eec342f2_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
