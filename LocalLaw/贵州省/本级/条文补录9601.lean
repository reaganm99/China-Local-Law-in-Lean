import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三条（节选）　促进乡村振兴，应当坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，巩固和完善以家庭承包经营为基础、统分结合的双层经营体制，充分发挥乡村在保障农产品供给和粮食安全、保护生态环境、传承发展中华民族优秀传统文化等方面的特有功能。
核对同一事项的多项行动记录
-/
def check_3d4c7a530326_3 : Rule :=
  ⟨"促进乡村振兴，应当", ["坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持因地制宜、规划先行、循序渐进", "巩固和完善以家庭承包经营为基础、统分结合的双层经营体制", "充分发挥乡村在保障农产品供给和粮食安全、保护生态环境、传承发展中华民族优秀传统文化等方面的特有功能"]⟩
theorem rule_3d4c7a530326_3 (e : Evidence) :
    (review check_3d4c7a530326_3 e = .supported ↔
      check_3d4c7a530326_3.actions ≠ [] ∧ e.scope check_3d4c7a530326_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3d4c7a530326_3.actions, e.action s = .yes) ∧
    (review check_3d4c7a530326_3 e = .gap ↔
      check_3d4c7a530326_3.actions ≠ [] ∧ e.scope check_3d4c7a530326_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3d4c7a530326_3.actions, e.action s = .no) :=
  outcomes check_3d4c7a530326_3 e
example : tests check_3d4c7a530326_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第四条（节选）　大扶贫应当树立创新、协调、绿色、开放、共享的发展理念，坚持开发式扶贫的方针，贯彻精准扶贫、精准脱贫的基本方略，遵循政府主导、社会参与、多元投入、群众主体的原则。
核对同一事项的多项行动记录
-/
def check_fbfe4831ebdb_4 : Rule :=
  ⟨"大扶贫应当", ["树立创新、协调、绿色、开放、共享的发展理念", "坚持开发式扶贫的方针", "贯彻精准扶贫、精准脱贫的基本方略", "遵循政府主导、社会参与、多元投入、群众主体的原则"]⟩
theorem rule_fbfe4831ebdb_4 (e : Evidence) :
    (review check_fbfe4831ebdb_4 e = .supported ↔
      check_fbfe4831ebdb_4.actions ≠ [] ∧ e.scope check_fbfe4831ebdb_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbfe4831ebdb_4.actions, e.action s = .yes) ∧
    (review check_fbfe4831ebdb_4 e = .gap ↔
      check_fbfe4831ebdb_4.actions ≠ [] ∧ e.scope check_fbfe4831ebdb_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbfe4831ebdb_4.actions, e.action s = .no) :=
  outcomes check_fbfe4831ebdb_4 e
example : tests check_fbfe4831ebdb_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十条（节选）　到村到户扶贫项目的立项、设计、实施，应当公开征求受益贫困户的意见，尊重其意愿。
核对同一事项的多项行动记录
-/
def check_fbfe4831ebdb_50 : Rule :=
  ⟨"到村到户扶贫项目的立项、设计、实施，应当", ["公开征求受益贫困户的意见", "尊重其意愿"]⟩
theorem rule_fbfe4831ebdb_50 (e : Evidence) :
    (review check_fbfe4831ebdb_50 e = .supported ↔
      check_fbfe4831ebdb_50.actions ≠ [] ∧ e.scope check_fbfe4831ebdb_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbfe4831ebdb_50.actions, e.action s = .yes) ∧
    (review check_fbfe4831ebdb_50 e = .gap ↔
      check_fbfe4831ebdb_50.actions ≠ [] ∧ e.scope check_fbfe4831ebdb_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbfe4831ebdb_50.actions, e.action s = .no) :=
  outcomes check_fbfe4831ebdb_50 e
example : tests check_fbfe4831ebdb_50 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十一条（节选）　公民应当增强大气环境保护意识，采取有利于大气环境质量改善的低碳、节俭生活方式。
核对同一事项的多项行动记录
-/
def check_af8aece8f9ad_11 : Rule :=
  ⟨"公民应当", ["增强大气环境保护意识", "采取有利于大气环境质量改善的低碳、节俭生活方式"]⟩
theorem rule_af8aece8f9ad_11 (e : Evidence) :
    (review check_af8aece8f9ad_11 e = .supported ↔
      check_af8aece8f9ad_11.actions ≠ [] ∧ e.scope check_af8aece8f9ad_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af8aece8f9ad_11.actions, e.action s = .yes) ∧
    (review check_af8aece8f9ad_11 e = .gap ↔
      check_af8aece8f9ad_11.actions ≠ [] ∧ e.scope check_af8aece8f9ad_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af8aece8f9ad_11.actions, e.action s = .no) :=
  outcomes check_af8aece8f9ad_11 e
example : tests check_af8aece8f9ad_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门研究制定劳动就业、工资、劳动安全卫生、社会保险等涉及职工切身利益的政策、措施时，应当吸收同级工会参加研究，听取工会意见。
核对同一事项的多项行动记录
-/
def check_43176c0f8570_36 : Rule :=
  ⟨"县级以上人民政府及其有关部门研究制定劳动就业、工资、劳动安全卫生、社会保险等涉及职工切身利益的政策、措施时，应当", ["吸收同级工会参加研究", "听取工会意见"]⟩
theorem rule_43176c0f8570_36 (e : Evidence) :
    (review check_43176c0f8570_36 e = .supported ↔
      check_43176c0f8570_36.actions ≠ [] ∧ e.scope check_43176c0f8570_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_43176c0f8570_36.actions, e.action s = .yes) ∧
    (review check_43176c0f8570_36 e = .gap ↔
      check_43176c0f8570_36.actions ≠ [] ∧ e.scope check_43176c0f8570_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_43176c0f8570_36.actions, e.action s = .no) :=
  outcomes check_43176c0f8570_36 e
example : tests check_43176c0f8570_36 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十八条（节选）　省人民政府应当建立政府数据资源有效流动和开发利用机制，推进政府数据资源的开发利用。
核对同一事项的多项行动记录
-/
def check_edf5d9e01731_28 : Rule :=
  ⟨"省人民政府应当", ["建立政府数据资源有效流动和开发利用机制", "推进政府数据资源的开发利用"]⟩
theorem rule_edf5d9e01731_28 (e : Evidence) :
    (review check_edf5d9e01731_28 e = .supported ↔
      check_edf5d9e01731_28.actions ≠ [] ∧ e.scope check_edf5d9e01731_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_edf5d9e01731_28.actions, e.action s = .yes) ∧
    (review check_edf5d9e01731_28 e = .gap ↔
      check_edf5d9e01731_28.actions ≠ [] ∧ e.scope check_edf5d9e01731_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_edf5d9e01731_28.actions, e.action s = .no) :=
  outcomes check_edf5d9e01731_28 e
example : tests check_edf5d9e01731_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第六条（节选）　森林公园的建设、管理应当坚持保护优先和合理利用森林资源，统筹规划、科学管理的原则，发挥森林资源的生态效益、社会效益和经济效益。
核对同一事项的多项行动记录
-/
def check_3449659e2555_6 : Rule :=
  ⟨"森林公园的建设、管理应当", ["坚持保护优先和合理利用森林资源", "统筹规划、科学管理的原则", "发挥森林资源的生态效益、社会效益和经济效益"]⟩
theorem rule_3449659e2555_6 (e : Evidence) :
    (review check_3449659e2555_6 e = .supported ↔
      check_3449659e2555_6.actions ≠ [] ∧ e.scope check_3449659e2555_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3449659e2555_6.actions, e.action s = .yes) ∧
    (review check_3449659e2555_6 e = .gap ↔
      check_3449659e2555_6.actions ≠ [] ∧ e.scope check_3449659e2555_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3449659e2555_6.actions, e.action s = .no) :=
  outcomes check_3449659e2555_6 e
example : tests check_3449659e2555_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第四条（节选）　民族乡保护和发展，应当坚持统一领导、协同推进，保护优先、促进发展，引导与扶持、传承与创新相结合的原则。
核对同一事项的多项行动记录
-/
def check_ed8ac5f24ffd_4 : Rule :=
  ⟨"民族乡保护和发展，应当", ["坚持统一领导、协同推进", "保护优先、促进发展", "引导与扶持、传承与创新相结合的原则"]⟩
theorem rule_ed8ac5f24ffd_4 (e : Evidence) :
    (review check_ed8ac5f24ffd_4 e = .supported ↔
      check_ed8ac5f24ffd_4.actions ≠ [] ∧ e.scope check_ed8ac5f24ffd_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ed8ac5f24ffd_4.actions, e.action s = .yes) ∧
    (review check_ed8ac5f24ffd_4 e = .gap ↔
      check_ed8ac5f24ffd_4.actions ≠ [] ∧ e.scope check_ed8ac5f24ffd_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ed8ac5f24ffd_4.actions, e.action s = .no) :=
  outcomes check_ed8ac5f24ffd_4 e
example : tests check_ed8ac5f24ffd_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十八条（节选）　机关、团体、企业事业单位、城镇居民住宅、院落和公共场所，应当建立并落实卫生责任制，保持和维护环境清洁卫生。
核对同一事项的多项行动记录
-/
def check_75633743746a_18 : Rule :=
  ⟨"机关、团体、企业事业单位、城镇居民住宅、院落和公共场所，应当", ["建立并落实卫生责任制", "保持和维护环境清洁卫生"]⟩
theorem rule_75633743746a_18 (e : Evidence) :
    (review check_75633743746a_18 e = .supported ↔
      check_75633743746a_18.actions ≠ [] ∧ e.scope check_75633743746a_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_75633743746a_18.actions, e.action s = .yes) ∧
    (review check_75633743746a_18 e = .gap ↔
      check_75633743746a_18.actions ≠ [] ∧ e.scope check_75633743746a_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_75633743746a_18.actions, e.action s = .no) :=
  outcomes check_75633743746a_18 e
example : tests check_75633743746a_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第七条（节选）　管道企业应当遵守法律、法规，执行国家技术规范的强制性要求，建立健全本企业管道建设和保护的规章制度，依法履行管道保护义务，确保管道安全运行。
核对同一事项的多项行动记录
-/
def check_6e85c9b5517a_7 : Rule :=
  ⟨"管道企业应当", ["遵守法律、法规", "执行国家技术规范的强制性要求", "建立健全本企业管道建设和保护的规章制度", "依法履行管道保护义务", "确保管道安全运行"]⟩
theorem rule_6e85c9b5517a_7 (e : Evidence) :
    (review check_6e85c9b5517a_7 e = .supported ↔
      check_6e85c9b5517a_7.actions ≠ [] ∧ e.scope check_6e85c9b5517a_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e85c9b5517a_7.actions, e.action s = .yes) ∧
    (review check_6e85c9b5517a_7 e = .gap ↔
      check_6e85c9b5517a_7.actions ≠ [] ∧ e.scope check_6e85c9b5517a_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e85c9b5517a_7.actions, e.action s = .no) :=
  outcomes check_6e85c9b5517a_7 e
example : tests check_6e85c9b5517a_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第三条（节选）　社会科学普及事业应当坚持以习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导，坚持政府主导、全民参与、统筹协调、资源共享、鼓励创新的原则。
核对同一事项的多项行动记录
-/
def check_fe6b11dfd193_3 : Rule :=
  ⟨"社会科学普及事业应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "坚持中国共产党的领导", "坚持政府主导、全民参与、统筹协调、资源共享、鼓励创新的原则"]⟩
theorem rule_fe6b11dfd193_3 (e : Evidence) :
    (review check_fe6b11dfd193_3 e = .supported ↔
      check_fe6b11dfd193_3.actions ≠ [] ∧ e.scope check_fe6b11dfd193_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fe6b11dfd193_3.actions, e.action s = .yes) ∧
    (review check_fe6b11dfd193_3 e = .gap ↔
      check_fe6b11dfd193_3.actions ≠ [] ∧ e.scope check_fe6b11dfd193_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fe6b11dfd193_3.actions, e.action s = .no) :=
  outcomes check_fe6b11dfd193_3 e
example : tests check_fe6b11dfd193_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第二十四条（节选）　新闻单位及其工作者应当坚持科普宣传的科学性、准确性，做好科普宣传工作。
核对同一事项的多项行动记录
-/
def check_6256590e2fc5_24 : Rule :=
  ⟨"新闻单位及其工作者应当", ["坚持科普宣传的科学性、准确性", "做好科普宣传工作"]⟩
theorem rule_6256590e2fc5_24 (e : Evidence) :
    (review check_6256590e2fc5_24 e = .supported ↔
      check_6256590e2fc5_24.actions ≠ [] ∧ e.scope check_6256590e2fc5_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6256590e2fc5_24.actions, e.action s = .yes) ∧
    (review check_6256590e2fc5_24 e = .gap ↔
      check_6256590e2fc5_24.actions ≠ [] ∧ e.scope check_6256590e2fc5_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6256590e2fc5_24.actions, e.action s = .no) :=
  outcomes check_6256590e2fc5_24 e
example : tests check_6256590e2fc5_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二十三条（节选）　科技资金的投入和管理应当注重效益，完善管理、监督制度。
核对同一事项的多项行动记录
-/
def check_4f9d5559754f_23 : Rule :=
  ⟨"科技资金的投入和管理应当", ["注重效益", "完善管理、监督制度"]⟩
theorem rule_4f9d5559754f_23 (e : Evidence) :
    (review check_4f9d5559754f_23 e = .supported ↔
      check_4f9d5559754f_23.actions ≠ [] ∧ e.scope check_4f9d5559754f_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4f9d5559754f_23.actions, e.action s = .yes) ∧
    (review check_4f9d5559754f_23 e = .gap ↔
      check_4f9d5559754f_23.actions ≠ [] ∧ e.scope check_4f9d5559754f_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4f9d5559754f_23.actions, e.action s = .no) :=
  outcomes check_4f9d5559754f_23 e
example : tests check_4f9d5559754f_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第十六条（节选）　科学技术研究、开发与应用工作应当制定并实施知识产权战略和技术标准战略，加强知识产权信息利用，开展知识产权检索与分析，指导主导产品和核心技术研究，加强知识产权保护。
核对同一事项的多项行动记录
-/
def check_48c96caf5639_16 : Rule :=
  ⟨"科学技术研究、开发与应用工作应当", ["制定并实施知识产权战略和技术标准战略", "加强知识产权信息利用", "开展知识产权检索与分析", "指导主导产品和核心技术研究", "加强知识产权保护"]⟩
theorem rule_48c96caf5639_16 (e : Evidence) :
    (review check_48c96caf5639_16 e = .supported ↔
      check_48c96caf5639_16.actions ≠ [] ∧ e.scope check_48c96caf5639_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48c96caf5639_16.actions, e.action s = .yes) ∧
    (review check_48c96caf5639_16 e = .gap ↔
      check_48c96caf5639_16.actions ≠ [] ∧ e.scope check_48c96caf5639_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48c96caf5639_16.actions, e.action s = .no) :=
  outcomes check_48c96caf5639_16 e
example : tests check_48c96caf5639_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
