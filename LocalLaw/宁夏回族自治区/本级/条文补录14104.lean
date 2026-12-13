import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三条（节选）　供热坚持统一规划、优化配置、绿色低碳、保障安全、规范服务、强化监管的原则。
并列工作原则逐项记录
-/
def check_99fc5d1f9424_3 : Rule :=
  ⟨"供热坚持统一规划、优化配置、绿色低碳、保障安全、规范服务、强化监管的原则。", ["统一规划", "优化配置", "绿色低碳", "保障安全", "规范服务", "强化监管"], .plain⟩
theorem rule_99fc5d1f9424_3 (e : Evidence) :
    review check_99fc5d1f9424_3 e = .recorded ↔ e.scope check_99fc5d1f9424_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_99fc5d1f9424_3.items ≠ [] ∧ (∀ x ∈ check_99fc5d1f9424_3.items, e.item x = .yes) ∧
      relationFact check_99fc5d1f9424_3 e = .yes :=
  recorded_iff check_99fc5d1f9424_3 e
example : tests check_99fc5d1f9424_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第四条（节选）　公证机构办理公证，应当遵守法律法规，坚持客观、公正、便民的原则。
并列工作原则逐项记录
-/
def check_84a55c1379d8_4 : Rule :=
  ⟨"公证机构办理公证，应当遵守法律法规，坚持客观、公正、便民的原则。", ["客观", "公正", "便民"], .plain⟩
theorem rule_84a55c1379d8_4 (e : Evidence) :
    review check_84a55c1379d8_4 e = .recorded ↔ e.scope check_84a55c1379d8_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_84a55c1379d8_4.items ≠ [] ∧ (∀ x ∈ check_84a55c1379d8_4.items, e.item x = .yes) ∧
      relationFact check_84a55c1379d8_4 e = .yes :=
  recorded_iff check_84a55c1379d8_4 e
example : tests check_84a55c1379d8_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三条（节选）　地方储备粮（以下简称储备粮）以自治区级储备为主，设区的市和县（市、区）级储备为辅，实行分级储备、分级管理、分级负责。
并列措施记录核对
-/
def check_1fdda9137c3d_3 : Rule :=
  ⟨"地方储备粮（以下简称储备粮）以自治区级储备为主，设区的市和县（市、区）级储备为辅，实行分级储备、分级管理、分级负责。", ["分级储备", "分级管理", "分级负责"], .series⟩
theorem rule_1fdda9137c3d_3 (e : Evidence) :
    review check_1fdda9137c3d_3 e = .recorded ↔ e.scope check_1fdda9137c3d_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_1fdda9137c3d_3.items ≠ [] ∧ (∀ x ∈ check_1fdda9137c3d_3.items, e.item x = .yes) ∧
      relationFact check_1fdda9137c3d_3 e = .yes :=
  recorded_iff check_1fdda9137c3d_3 e
example : tests check_1fdda9137c3d_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三条（节选）　自治区奶产业发展应当完整、准确、全面贯彻新发展理念，统筹高质量发展和高水平保护，坚持市场主导、政府支持、规划引领、法治保障、科技创新、融合发展的原则，立足资源优势，因地制宜、分类施策，优化产业布局和结构，加快构建现代奶产业体系，推进奶产业现代化。
并列工作原则逐项记录
-/
def check_ebafe9aca48f_3 : Rule :=
  ⟨"自治区奶产业发展应当完整、准确、全面贯彻新发展理念，统筹高质量发展和高水平保护，坚持市场主导、政府支持、规划引领、法治保障、科技创新、融合发展的原则，立足资源优势，因地制宜、分类施策，优化产业布局和结构，加快构建现代奶产业体系，推进奶产业现代化。", ["市场主导", "政府支持", "规划引领", "法治保障", "科技创新", "融合发展"], .plain⟩
theorem rule_ebafe9aca48f_3 (e : Evidence) :
    review check_ebafe9aca48f_3 e = .recorded ↔ e.scope check_ebafe9aca48f_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_ebafe9aca48f_3.items ≠ [] ∧ (∀ x ∈ check_ebafe9aca48f_3.items, e.item x = .yes) ∧
      relationFact check_ebafe9aca48f_3 e = .yes :=
  recorded_iff check_ebafe9aca48f_3 e
example : tests check_ebafe9aca48f_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十五条（节选）　设立寺院、宫观、清真寺、教堂（以下称寺观教堂）和其他固定宗教活动处所应当坚持规划先行、安全实用、俭朴适度、绿色环保的原则，符合国家规定的条件，依法办理筹备设立、登记等手续。
并列工作原则逐项记录
-/
def check_cb084507879e_15 : Rule :=
  ⟨"设立寺院、宫观、清真寺、教堂（以下称寺观教堂）和其他固定宗教活动处所应当坚持规划先行、安全实用、俭朴适度、绿色环保的原则，符合国家规定的条件，依法办理筹备设立、登记等手续。", ["规划先行", "安全实用", "俭朴适度", "绿色环保"], .plain⟩
theorem rule_cb084507879e_15 (e : Evidence) :
    review check_cb084507879e_15 e = .recorded ↔ e.scope check_cb084507879e_15.passage = .yes ∧ e.sameCase = .yes ∧
      check_cb084507879e_15.items ≠ [] ∧ (∀ x ∈ check_cb084507879e_15.items, e.item x = .yes) ∧
      relationFact check_cb084507879e_15 e = .yes :=
  recorded_iff check_cb084507879e_15 e
example : tests check_cb084507879e_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第十八条（节选）　开发、利用水资源，应当统筹安排地表水和地下水，遵循总量控制、节约用水、合理开发、可持续利用的原则，充分考虑生态环境用水需要。
并列工作原则逐项记录
-/
def check_0422c44dafe8_18 : Rule :=
  ⟨"开发、利用水资源，应当统筹安排地表水和地下水，遵循总量控制、节约用水、合理开发、可持续利用的原则，充分考虑生态环境用水需要。", ["总量控制", "节约用水", "合理开发", "可持续利用"], .plain⟩
theorem rule_0422c44dafe8_18 (e : Evidence) :
    review check_0422c44dafe8_18 e = .recorded ↔ e.scope check_0422c44dafe8_18.passage = .yes ∧ e.sameCase = .yes ∧
      check_0422c44dafe8_18.items ≠ [] ∧ (∀ x ∈ check_0422c44dafe8_18.items, e.item x = .yes) ∧
      relationFact check_0422c44dafe8_18 e = .yes :=
  recorded_iff check_0422c44dafe8_18 e
example : tests check_0422c44dafe8_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第十一条（节选）　岩画点被确立为文物保护单位的，由岩画所在地县级以上人民政府按照保护岩画整体风貌、保留岩画完整体系的原则，依法划定保护范围和建设控制地带，并设置保护标志和界桩。
并列工作原则逐项记录
-/
def check_67b64eb1b442_11 : Rule :=
  ⟨"岩画点被确立为文物保护单位的，由岩画所在地县级以上人民政府按照保护岩画整体风貌、保留岩画完整体系的原则，依法划定保护范围和建设控制地带，并设置保护标志和界桩。", ["保护岩画整体风貌", "保留岩画完整体系"], .plain⟩
theorem rule_67b64eb1b442_11 (e : Evidence) :
    review check_67b64eb1b442_11 e = .recorded ↔ e.scope check_67b64eb1b442_11.passage = .yes ∧ e.sameCase = .yes ∧
      check_67b64eb1b442_11.items ≠ [] ∧ (∀ x ∈ check_67b64eb1b442_11.items, e.item x = .yes) ∧
      relationFact check_67b64eb1b442_11 e = .yes :=
  recorded_iff check_67b64eb1b442_11 e
example : tests check_67b64eb1b442_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第三条（节选）　开发区的建设和发展坚持中国共产党的领导，贯彻新发展理念，以铸牢中华民族共同体意识为主线，以黄河流域生态保护和高质量发展先行区建设为牵引，遵循改革创新、规划引领、集聚集约、特色发展、绿色低碳的原则，将开发区建设成为实体经济高质量发展的示范区和引领区。
并列工作原则逐项记录
-/
def check_85dc92405fb4_3 : Rule :=
  ⟨"开发区的建设和发展坚持中国共产党的领导，贯彻新发展理念，以铸牢中华民族共同体意识为主线，以黄河流域生态保护和高质量发展先行区建设为牵引，遵循改革创新、规划引领、集聚集约、特色发展、绿色低碳的原则，将开发区建设成为实体经济高质量发展的示范区和引领区。", ["改革创新", "规划引领", "集聚集约", "特色发展", "绿色低碳"], .plain⟩
theorem rule_85dc92405fb4_3 (e : Evidence) :
    review check_85dc92405fb4_3 e = .recorded ↔ e.scope check_85dc92405fb4_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_85dc92405fb4_3.items ≠ [] ∧ (∀ x ∈ check_85dc92405fb4_3.items, e.item x = .yes) ∧
      relationFact check_85dc92405fb4_3 e = .yes :=
  recorded_iff check_85dc92405fb4_3 e
example : tests check_85dc92405fb4_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四条（节选）　数据工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，遵循科学规划、创新引领、共享共用、保障安全的原则。
并列工作原则逐项记录
-/
def check_a517d136b85e_4 : Rule :=
  ⟨"数据工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，遵循科学规划、创新引领、共享共用、保障安全的原则。", ["科学规划", "创新引领", "共享共用", "保障安全"], .plain⟩
theorem rule_a517d136b85e_4 (e : Evidence) :
    review check_a517d136b85e_4 e = .recorded ↔ e.scope check_a517d136b85e_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_a517d136b85e_4.items ≠ [] ∧ (∀ x ∈ check_a517d136b85e_4.items, e.item x = .yes) ∧
      relationFact check_a517d136b85e_4 e = .yes :=
  recorded_iff check_a517d136b85e_4 e
example : tests check_a517d136b85e_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第三十四条（节选）　自治区坚持智能化、绿色化、融合化方向，发展壮大重点产业，推动传统产业转型与发展新兴产业、未来产业并重，促进服务业优质高效发展，加快建设现代化产业体系。
并列措施记录核对
-/
def check_486237c3273b_34 : Rule :=
  ⟨"自治区坚持智能化、绿色化、融合化方向，发展壮大重点产业，推动传统产业转型与发展新兴产业、未来产业并重，促进服务业优质高效发展，加快建设现代化产业体系。", ["智能化", "绿色化", "融合化方向"], .series⟩
theorem rule_486237c3273b_34 (e : Evidence) :
    review check_486237c3273b_34 e = .recorded ↔ e.scope check_486237c3273b_34.passage = .yes ∧ e.sameCase = .yes ∧
      check_486237c3273b_34.items ≠ [] ∧ (∀ x ∈ check_486237c3273b_34.items, e.item x = .yes) ∧
      relationFact check_486237c3273b_34 e = .yes :=
  recorded_iff check_486237c3273b_34 e
example : tests check_486237c3273b_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，以铸牢中华民族共同体意识为主线，遵循平等对待、公平竞争、同等保护、共同发展的原则，保障民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利，为民营经济营造稳定、公平、透明、可预期的发展环境。
并列工作原则逐项记录
-/
def check_dd13725a4479_3 : Rule :=
  ⟨"促进民营经济发展工作坚持中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，以铸牢中华民族共同体意识为主线，遵循平等对待、公平竞争、同等保护、共同发展的原则，保障民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利，为民营经济营造稳定、公平、透明、可预期的发展环境。", ["平等对待", "公平竞争", "同等保护", "共同发展"], .plain⟩
theorem rule_dd13725a4479_3 (e : Evidence) :
    review check_dd13725a4479_3 e = .recorded ↔ e.scope check_dd13725a4479_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_dd13725a4479_3.items ≠ [] ∧ (∀ x ∈ check_dd13725a4479_3.items, e.item x = .yes) ∧
      relationFact check_dd13725a4479_3 e = .yes :=
  recorded_iff check_dd13725a4479_3 e
example : tests check_dd13725a4479_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第三条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，坚持以铸牢中华民族共同体意识为主线，尊重和保障人权，遵循公开、公平、公正的原则，实行政府主导、部门协同和社会参与的工作机制。
并列工作原则逐项记录
-/
def check_35eb53f3edd1_3 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，坚持以铸牢中华民族共同体意识为主线，尊重和保障人权，遵循公开、公平、公正的原则，实行政府主导、部门协同和社会参与的工作机制。", ["公开", "公平", "公正"], .plain⟩
theorem rule_35eb53f3edd1_3 (e : Evidence) :
    review check_35eb53f3edd1_3 e = .recorded ↔ e.scope check_35eb53f3edd1_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_35eb53f3edd1_3.items ≠ [] ∧ (∀ x ∈ check_35eb53f3edd1_3.items, e.item x = .yes) ∧
      relationFact check_35eb53f3edd1_3 e = .yes :=
  recorded_iff check_35eb53f3edd1_3 e
example : tests check_35eb53f3edd1_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三条（节选）　节水工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，遵循统筹规划、综合施策、因地制宜、分类指导的原则，坚持总量控制、科学配置、高效利用，坚持约束和激励相结合，建立政府主导、各方协同、市场调配、公众参与的节水机制。
并列工作原则逐项记录
-/
def check_fb7cbc8ec7c5_3 : Rule :=
  ⟨"节水工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全，遵循统筹规划、综合施策、因地制宜、分类指导的原则，坚持总量控制、科学配置、高效利用，坚持约束和激励相结合，建立政府主导、各方协同、市场调配、公众参与的节水机制。", ["统筹规划", "综合施策", "因地制宜", "分类指导"], .plain⟩
theorem rule_fb7cbc8ec7c5_3 (e : Evidence) :
    review check_fb7cbc8ec7c5_3 e = .recorded ↔ e.scope check_fb7cbc8ec7c5_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_fb7cbc8ec7c5_3.items ≠ [] ∧ (∀ x ∈ check_fb7cbc8ec7c5_3.items, e.item x = .yes) ∧
      relationFact check_fb7cbc8ec7c5_3 e = .yes :=
  recorded_iff check_fb7cbc8ec7c5_3 e
example : tests check_fb7cbc8ec7c5_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
