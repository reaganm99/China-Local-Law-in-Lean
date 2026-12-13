import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五条（节选）　本市建立自贸试验区联动创新机制，强化自贸试验区改革与本市相关改革的联动，各项改革试点任务具备条件的在滨海新区范围内全面实施，或者在全市推广试验。
制度和政策行动的记录与成效分核
-/
def check_fa197034e485_5 : Rule :=
  ⟨"本市", ["建立"], "自贸试验区联动创新机制，强化自贸试验区改革与本市相关改革的联动，各项改革试点任务具备条件的在滨海新区范围内全面实施，或者在全市推广试验"⟩
theorem rule_fa197034e485_5 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_5 e).1 = .recorded ↔
      check_fa197034e485_5.verbs ≠ [] ∧ e.scope check_fa197034e485_5.context = .yes ∧
      e.sameSubject check_fa197034e485_5.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_5.verbs, e.measure v check_fa197034e485_5.subject = .yes) ∧
    review check_fa197034e485_5 {e with outcome := f} = ((review check_fa197034e485_5 e).1, f check_fa197034e485_5.subject) :=
  ⟨recorded_iff check_fa197034e485_5 e, outcome_independent check_fa197034e485_5 e f⟩
example : tests check_fa197034e485_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第十五条（节选）　海关、海事、边检、金融、税务、邮政等国家有关驻津机构，依法履行相关行政管理职责，落实有关自贸试验区的政策措施，支持自贸试验区改革创新工作。
制度和政策行动的记录与成效分核
-/
def check_fa197034e485_15 : Rule :=
  ⟨"海关、海事、边检、金融、税务、邮政等国家有关驻津机构，依法履行相关行政管理职责，", ["落实"], "有关自贸试验区的政策措施，支持自贸试验区改革创新工作"⟩
theorem rule_fa197034e485_15 (e : Evidence) (f : String → Fact) :
    ((review check_fa197034e485_15 e).1 = .recorded ↔
      check_fa197034e485_15.verbs ≠ [] ∧ e.scope check_fa197034e485_15.context = .yes ∧
      e.sameSubject check_fa197034e485_15.subject = .yes ∧
      ∀ v ∈ check_fa197034e485_15.verbs, e.measure v check_fa197034e485_15.subject = .yes) ∧
    review check_fa197034e485_15 {e with outcome := f} = ((review check_fa197034e485_15 e).1, f check_fa197034e485_15.subject) :=
  ⟨recorded_iff check_fa197034e485_15 e, outcome_independent check_fa197034e485_15 e f⟩
example : tests check_fa197034e485_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十五条（节选）　鼓励在示范区设立新型研发机构，支持其建立科学化的研发组织体系和内控制度，加强科研诚信和科研伦理建设，根据科学研究、技术创新和研发服务实际需求，自主确定研发选题，动态设立调整研发单元，灵活配置科研人员、组织研发团队、调配科研设备。
制度和政策行动的记录与成效分核
-/
def check_3a3560ea55e1_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "在示范区设立新型研发机构，支持其建立科学化的研发组织体系和内控制度，加强科研诚信和科研伦理建设，根据科学研究、技术创新和研发服务实际需求，自主确定研发选题，动态设立调整研发单元，灵活配置科研人员、组织研发团队、调配科研设备"⟩
theorem rule_3a3560ea55e1_25 (e : Evidence) (f : String → Fact) :
    ((review check_3a3560ea55e1_25 e).1 = .recorded ↔
      check_3a3560ea55e1_25.verbs ≠ [] ∧ e.scope check_3a3560ea55e1_25.context = .yes ∧
      e.sameSubject check_3a3560ea55e1_25.subject = .yes ∧
      ∀ v ∈ check_3a3560ea55e1_25.verbs, e.measure v check_3a3560ea55e1_25.subject = .yes) ∧
    review check_3a3560ea55e1_25 {e with outcome := f} = ((review check_3a3560ea55e1_25 e).1, f check_3a3560ea55e1_25.subject) :=
  ⟨recorded_iff check_3a3560ea55e1_25 e, outcome_independent check_3a3560ea55e1_25 e f⟩
example : tests check_3a3560ea55e1_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第三十五条（节选）　在示范区鼓励企业通过校企合作，前置人才招聘端口，引进发展主导产业所需人才。
制度和政策行动的记录与成效分核
-/
def check_3a3560ea55e1_35 : Rule :=
  ⟨"在示范区", ["鼓励"], "企业通过校企合作，前置人才招聘端口，引进发展主导产业所需人才"⟩
theorem rule_3a3560ea55e1_35 (e : Evidence) (f : String → Fact) :
    ((review check_3a3560ea55e1_35 e).1 = .recorded ↔
      check_3a3560ea55e1_35.verbs ≠ [] ∧ e.scope check_3a3560ea55e1_35.context = .yes ∧
      e.sameSubject check_3a3560ea55e1_35.subject = .yes ∧
      ∀ v ∈ check_3a3560ea55e1_35.verbs, e.measure v check_3a3560ea55e1_35.subject = .yes) ∧
    review check_3a3560ea55e1_35 {e with outcome := f} = ((review check_3a3560ea55e1_35 e).1, f check_3a3560ea55e1_35.subject) :=
  ⟨recorded_iff check_3a3560ea55e1_35 e, outcome_independent check_3a3560ea55e1_35 e f⟩
example : tests check_3a3560ea55e1_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十二条（节选）　本市依法保护中医药知识产权，鼓励组织和个人运用专利、注册商标、地理标志、商业秘密等方式，对中医药特色技术、方法、产品等进行保护。
制度和政策行动的记录与成效分核
-/
def check_fe8bfe3d2452_42 : Rule :=
  ⟨"本市依法保护中医药知识产权，", ["鼓励"], "组织和个人运用专利、注册商标、地理标志、商业秘密等方式，对中医药特色技术、方法、产品等进行保护"⟩
theorem rule_fe8bfe3d2452_42 (e : Evidence) (f : String → Fact) :
    ((review check_fe8bfe3d2452_42 e).1 = .recorded ↔
      check_fe8bfe3d2452_42.verbs ≠ [] ∧ e.scope check_fe8bfe3d2452_42.context = .yes ∧
      e.sameSubject check_fe8bfe3d2452_42.subject = .yes ∧
      ∀ v ∈ check_fe8bfe3d2452_42.verbs, e.measure v check_fe8bfe3d2452_42.subject = .yes) ∧
    review check_fe8bfe3d2452_42 {e with outcome := f} = ((review check_fe8bfe3d2452_42 e).1, f check_fe8bfe3d2452_42.subject) :=
  ⟨recorded_iff check_fe8bfe3d2452_42 e, outcome_independent check_fe8bfe3d2452_42 e f⟩
example : tests check_fe8bfe3d2452_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四条（节选）　本市构建具有天津特色的乡村振兴格局，打造现代都市型农业升级版，建立健全城乡融合发展体制机制和政策措施，推动形成新型工农城乡关系，深化农村改革，鼓励创新创造，推进美丽田园、美丽村庄、美丽庭院建设，打造兴业之乡、宜居之乡、文明之乡、幸福之乡，促进农业高质高效、乡村宜居宜业、农民富裕富足。
制度和政策行动的记录与成效分核
-/
def check_a8975c7c9aa4_4 : Rule :=
  ⟨"本市构建具有天津特色的乡村振兴格局，打造现代都市型农业升级版，", ["建立健全"], "城乡融合发展体制机制和政策措施，推动形成新型工农城乡关系，深化农村改革，鼓励创新创造，推进美丽田园、美丽村庄、美丽庭院建设，打造兴业之乡、宜居之乡、文明之乡、幸福之乡，促进农业高质高效、乡村宜居宜业、农民富裕富足"⟩
theorem rule_a8975c7c9aa4_4 (e : Evidence) (f : String → Fact) :
    ((review check_a8975c7c9aa4_4 e).1 = .recorded ↔
      check_a8975c7c9aa4_4.verbs ≠ [] ∧ e.scope check_a8975c7c9aa4_4.context = .yes ∧
      e.sameSubject check_a8975c7c9aa4_4.subject = .yes ∧
      ∀ v ∈ check_a8975c7c9aa4_4.verbs, e.measure v check_a8975c7c9aa4_4.subject = .yes) ∧
    review check_a8975c7c9aa4_4 {e with outcome := f} = ((review check_a8975c7c9aa4_4 e).1, f check_a8975c7c9aa4_4.subject) :=
  ⟨recorded_iff check_a8975c7c9aa4_4 e, outcome_independent check_a8975c7c9aa4_4 e f⟩
example : tests check_a8975c7c9aa4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三条（节选）　公民有生育的权利，也有依法实行计划生育的义务，夫妻双方在实行计划生育中负有共同的责任。
制度和政策行动的记录与成效分核
-/
def check_a0fc0b3c2f55_3 : Rule :=
  ⟨"公民有生育的权利，也有依法", ["实行"], "计划生育的义务，夫妻双方在实行计划生育中负有共同的责任"⟩
theorem rule_a0fc0b3c2f55_3 (e : Evidence) (f : String → Fact) :
    ((review check_a0fc0b3c2f55_3 e).1 = .recorded ↔
      check_a0fc0b3c2f55_3.verbs ≠ [] ∧ e.scope check_a0fc0b3c2f55_3.context = .yes ∧
      e.sameSubject check_a0fc0b3c2f55_3.subject = .yes ∧
      ∀ v ∈ check_a0fc0b3c2f55_3.verbs, e.measure v check_a0fc0b3c2f55_3.subject = .yes) ∧
    review check_a0fc0b3c2f55_3 {e with outcome := f} = ((review check_a0fc0b3c2f55_3 e).1, f check_a0fc0b3c2f55_3.subject) :=
  ⟨recorded_iff check_a0fc0b3c2f55_3 e, outcome_independent check_a0fc0b3c2f55_3 e f⟩
example : tests check_a0fc0b3c2f55_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十七条（节选）　各级人民政府对农村实行计划生育的家庭发展经济，给予资金、技术、培训等方面的支持、优惠；
制度和政策行动的记录与成效分核
-/
def check_a0fc0b3c2f55_27 : Rule :=
  ⟨"各级人民政府对农村", ["实行"], "计划生育的家庭发展经济，给予资金、技术、培训等方面的支持、优惠"⟩
theorem rule_a0fc0b3c2f55_27 (e : Evidence) (f : String → Fact) :
    ((review check_a0fc0b3c2f55_27 e).1 = .recorded ↔
      check_a0fc0b3c2f55_27.verbs ≠ [] ∧ e.scope check_a0fc0b3c2f55_27.context = .yes ∧
      e.sameSubject check_a0fc0b3c2f55_27.subject = .yes ∧
      ∀ v ∈ check_a0fc0b3c2f55_27.verbs, e.measure v check_a0fc0b3c2f55_27.subject = .yes) ∧
    review check_a0fc0b3c2f55_27 {e with outcome := f} = ((review check_a0fc0b3c2f55_27 e).1, f check_a0fc0b3c2f55_27.subject) :=
  ⟨recorded_iff check_a0fc0b3c2f55_27 e, outcome_independent check_a0fc0b3c2f55_27 e f⟩
example : tests check_a0fc0b3c2f55_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十二条（节选）　实行计划生育的夫妻免费享受国家规定的基本项目的计划生育技术服务。
制度和政策行动的记录与成效分核
-/
def check_a0fc0b3c2f55_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "计划生育的夫妻免费享受国家规定的基本项目的计划生育技术服务"⟩
theorem rule_a0fc0b3c2f55_32 (e : Evidence) (f : String → Fact) :
    ((review check_a0fc0b3c2f55_32 e).1 = .recorded ↔
      check_a0fc0b3c2f55_32.verbs ≠ [] ∧ e.scope check_a0fc0b3c2f55_32.context = .yes ∧
      e.sameSubject check_a0fc0b3c2f55_32.subject = .yes ∧
      ∀ v ∈ check_a0fc0b3c2f55_32.verbs, e.measure v check_a0fc0b3c2f55_32.subject = .yes) ∧
    review check_a0fc0b3c2f55_32 {e with outcome := f} = ((review check_a0fc0b3c2f55_32 e).1, f check_a0fc0b3c2f55_32.subject) :=
  ⟨recorded_iff check_a0fc0b3c2f55_32 e, outcome_independent check_a0fc0b3c2f55_32 e f⟩
example : tests check_a0fc0b3c2f55_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第一条（节选）　根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本市人民代表大会的实践经验，制定本规则。
制度和政策行动的记录与成效分核
-/
def check_afc2181346ad_1 : Rule :=
  ⟨"根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，结合本市人民代表大会的实践经验，", ["制定"], "本规则"⟩
theorem rule_afc2181346ad_1 (e : Evidence) (f : String → Fact) :
    ((review check_afc2181346ad_1 e).1 = .recorded ↔
      check_afc2181346ad_1.verbs ≠ [] ∧ e.scope check_afc2181346ad_1.context = .yes ∧
      e.sameSubject check_afc2181346ad_1.subject = .yes ∧
      ∀ v ∈ check_afc2181346ad_1.verbs, e.measure v check_afc2181346ad_1.subject = .yes) ∧
    review check_afc2181346ad_1 {e with outcome := f} = ((review check_afc2181346ad_1 e).1, f check_afc2181346ad_1.subject) :=
  ⟨recorded_iff check_afc2181346ad_1 e, outcome_independent check_afc2181346ad_1 e f⟩
example : tests check_afc2181346ad_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十七条（节选）　市人民代表大会会议运用现代信息技术，推进会议文件资料电子化，为代表履职提供便利和服务。
制度和政策行动的记录与成效分核
-/
def check_afc2181346ad_27 : Rule :=
  ⟨"市人民代表大会会议运用现代信息技术，", ["推进"], "会议文件资料电子化，为代表履职提供便利和服务"⟩
theorem rule_afc2181346ad_27 (e : Evidence) (f : String → Fact) :
    ((review check_afc2181346ad_27 e).1 = .recorded ↔
      check_afc2181346ad_27.verbs ≠ [] ∧ e.scope check_afc2181346ad_27.context = .yes ∧
      e.sameSubject check_afc2181346ad_27.subject = .yes ∧
      ∀ v ∈ check_afc2181346ad_27.verbs, e.measure v check_afc2181346ad_27.subject = .yes) ∧
    review check_afc2181346ad_27 {e with outcome := f} = ((review check_afc2181346ad_27 e).1, f check_afc2181346ad_27.subject) :=
  ⟨recorded_iff check_afc2181346ad_27 e, outcome_independent check_afc2181346ad_27 e f⟩
example : tests check_afc2181346ad_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十五条（节选）　本市畅通民商事纠纷解决渠道，完善调解、仲裁、行政裁决和诉讼等多元化纠纷解决机制，降低纠纷解决成本，依法有效化解各类纠纷。
制度和政策行动的记录与成效分核
-/
def check_f1fa9058ea0b_45 : Rule :=
  ⟨"本市畅通民商事纠纷解决渠道，", ["完善"], "调解、仲裁、行政裁决和诉讼等多元化纠纷解决机制，降低纠纷解决成本，依法有效化解各类纠纷"⟩
theorem rule_f1fa9058ea0b_45 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_45 e).1 = .recorded ↔
      check_f1fa9058ea0b_45.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_45.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_45.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_45.verbs, e.measure v check_f1fa9058ea0b_45.subject = .yes) ∧
    review check_f1fa9058ea0b_45 {e with outcome := f} = ((review check_f1fa9058ea0b_45 e).1, f check_f1fa9058ea0b_45.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_45 e, outcome_independent check_f1fa9058ea0b_45 e f⟩
example : tests check_f1fa9058ea0b_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十一条（节选）　本市创新人才工作机制，制定人才培养、引进和激励保障措施，健全人才供求信息网络，推动国内外人才智力交流与合作，为吸引、留住、用好人才提供政策支持。
制度和政策行动的记录与成效分核
-/
def check_f1fa9058ea0b_51 : Rule :=
  ⟨"本市创新人才工作机制，", ["制定"], "人才培养、引进和激励保障措施，健全人才供求信息网络，推动国内外人才智力交流与合作，为吸引、留住、用好人才提供政策支持"⟩
theorem rule_f1fa9058ea0b_51 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_51 e).1 = .recorded ↔
      check_f1fa9058ea0b_51.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_51.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_51.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_51.verbs, e.measure v check_f1fa9058ea0b_51.subject = .yes) ∧
    review check_f1fa9058ea0b_51 {e with outcome := f} = ((review check_f1fa9058ea0b_51 e).1, f check_f1fa9058ea0b_51.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_51 e, outcome_independent check_f1fa9058ea0b_51 e f⟩
example : tests check_f1fa9058ea0b_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第五十二条（节选）　本市培育和践行社会主义核心价值观，倡导文明行为，依法治理不文明行为，提高全民文明素质和社会文明程度。
制度和政策行动的记录与成效分核
-/
def check_f1fa9058ea0b_52 : Rule :=
  ⟨"本市培育和践行社会主义核心价值观，", ["倡导"], "文明行为，依法治理不文明行为，提高全民文明素质和社会文明程度"⟩
theorem rule_f1fa9058ea0b_52 (e : Evidence) (f : String → Fact) :
    ((review check_f1fa9058ea0b_52 e).1 = .recorded ↔
      check_f1fa9058ea0b_52.verbs ≠ [] ∧ e.scope check_f1fa9058ea0b_52.context = .yes ∧
      e.sameSubject check_f1fa9058ea0b_52.subject = .yes ∧
      ∀ v ∈ check_f1fa9058ea0b_52.verbs, e.measure v check_f1fa9058ea0b_52.subject = .yes) ∧
    review check_f1fa9058ea0b_52 {e with outcome := f} = ((review check_f1fa9058ea0b_52 e).1, f check_f1fa9058ea0b_52.subject) :=
  ⟨recorded_iff check_f1fa9058ea0b_52 e, outcome_independent check_f1fa9058ea0b_52 e f⟩
example : tests check_f1fa9058ea0b_52 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第三条（节选）　本市大数据发展应用坚持统筹规划、创新引领，依法管理、促进发展，共享开放、深化应用，繁荣业态、保障安全的原则，发挥大数据在商用、民用、政用方面的价值和作用，构建大数据发展应用新格局，培育数据驱动、人机协同、跨界融合、共创分享的智能经济形态。
制度和政策行动的记录与成效分核
-/
def check_2523c83fab3b_3 : Rule :=
  ⟨"本市大数据发展应用", ["坚持"], "统筹规划、创新引领，依法管理、促进发展，共享开放、深化应用，繁荣业态、保障安全的原则，发挥大数据在商用、民用、政用方面的价值和作用，构建大数据发展应用新格局，培育数据驱动、人机协同、跨界融合、共创分享的智能经济形态"⟩
theorem rule_2523c83fab3b_3 (e : Evidence) (f : String → Fact) :
    ((review check_2523c83fab3b_3 e).1 = .recorded ↔
      check_2523c83fab3b_3.verbs ≠ [] ∧ e.scope check_2523c83fab3b_3.context = .yes ∧
      e.sameSubject check_2523c83fab3b_3.subject = .yes ∧
      ∀ v ∈ check_2523c83fab3b_3.verbs, e.measure v check_2523c83fab3b_3.subject = .yes) ∧
    review check_2523c83fab3b_3 {e with outcome := f} = ((review check_2523c83fab3b_3 e).1, f check_2523c83fab3b_3.subject) :=
  ⟨recorded_iff check_2523c83fab3b_3 e, outcome_independent check_2523c83fab3b_3 e f⟩
example : tests check_2523c83fab3b_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第三十条（节选）　本市大数据开发应用坚持市场和服务导向，引进和培育优势企业、优质资源、优秀人才，促进大数据产业全业态协调发展，发挥大数据商用、民用、政用价值，实现产业转型升级、服务改善民生、完善社会治理。
制度和政策行动的记录与成效分核
-/
def check_2523c83fab3b_30 : Rule :=
  ⟨"本市大数据开发应用", ["坚持"], "市场和服务导向，引进和培育优势企业、优质资源、优秀人才，促进大数据产业全业态协调发展，发挥大数据商用、民用、政用价值，实现产业转型升级、服务改善民生、完善社会治理"⟩
theorem rule_2523c83fab3b_30 (e : Evidence) (f : String → Fact) :
    ((review check_2523c83fab3b_30 e).1 = .recorded ↔
      check_2523c83fab3b_30.verbs ≠ [] ∧ e.scope check_2523c83fab3b_30.context = .yes ∧
      e.sameSubject check_2523c83fab3b_30.subject = .yes ∧
      ∀ v ∈ check_2523c83fab3b_30.verbs, e.measure v check_2523c83fab3b_30.subject = .yes) ∧
    review check_2523c83fab3b_30 {e with outcome := f} = ((review check_2523c83fab3b_30 e).1, f check_2523c83fab3b_30.subject) :=
  ⟨recorded_iff check_2523c83fab3b_30 e, outcome_independent check_2523c83fab3b_30 e f⟩
example : tests check_2523c83fab3b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第四条（节选）　天开高教科创园建设以京津冀协同发展为战略牵引，加强科技创新协同和产业体系融合，为京津冀协同发展注入新动能，推动京津冀地区成为我国自主创新的重要源头和原始创新的主要策源地、建设世界级先进制造业集群。
制度和政策行动的记录与成效分核
-/
def check_02801c824f6b_4 : Rule :=
  ⟨"天开高教科创园建设以京津冀协同发展为战略牵引，", ["加强"], "科技创新协同和产业体系融合，为京津冀协同发展注入新动能，推动京津冀地区成为我国自主创新的重要源头和原始创新的主要策源地、建设世界级先进制造业集群"⟩
theorem rule_02801c824f6b_4 (e : Evidence) (f : String → Fact) :
    ((review check_02801c824f6b_4 e).1 = .recorded ↔
      check_02801c824f6b_4.verbs ≠ [] ∧ e.scope check_02801c824f6b_4.context = .yes ∧
      e.sameSubject check_02801c824f6b_4.subject = .yes ∧
      ∀ v ∈ check_02801c824f6b_4.verbs, e.measure v check_02801c824f6b_4.subject = .yes) ∧
    review check_02801c824f6b_4 {e with outcome := f} = ((review check_02801c824f6b_4 e).1, f check_02801c824f6b_4.subject) :=
  ⟨recorded_iff check_02801c824f6b_4 e, outcome_independent check_02801c824f6b_4 e f⟩
example : tests check_02801c824f6b_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第三十条（节选）　本市依托相关产业基金，支持实施智能制造项目，促进智能制造企业及相关产业发展。
制度和政策行动的记录与成效分核
-/
def check_e318fffd971c_30 : Rule :=
  ⟨"本市依托相关产业基金，", ["支持"], "实施智能制造项目，促进智能制造企业及相关产业发展"⟩
theorem rule_e318fffd971c_30 (e : Evidence) (f : String → Fact) :
    ((review check_e318fffd971c_30 e).1 = .recorded ↔
      check_e318fffd971c_30.verbs ≠ [] ∧ e.scope check_e318fffd971c_30.context = .yes ∧
      e.sameSubject check_e318fffd971c_30.subject = .yes ∧
      ∀ v ∈ check_e318fffd971c_30.verbs, e.measure v check_e318fffd971c_30.subject = .yes) ∧
    review check_e318fffd971c_30 {e with outcome := f} = ((review check_e318fffd971c_30 e).1, f check_e318fffd971c_30.subject) :=
  ⟨recorded_iff check_e318fffd971c_30 e, outcome_independent check_e318fffd971c_30 e f⟩
example : tests check_e318fffd971c_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十五条（节选）　本市鼓励农业科研机构、农业企业、农业试验示范单位独立或者与其他单位合作实施农业科技成果转化，为农业生产提供产前、产中、产后综合配套技术服务。
制度和政策行动的记录与成效分核
-/
def check_6fa23c517bf7_15 : Rule :=
  ⟨"本市", ["鼓励"], "农业科研机构、农业企业、农业试验示范单位独立或者与其他单位合作实施农业科技成果转化，为农业生产提供产前、产中、产后综合配套技术服务"⟩
theorem rule_6fa23c517bf7_15 (e : Evidence) (f : String → Fact) :
    ((review check_6fa23c517bf7_15 e).1 = .recorded ↔
      check_6fa23c517bf7_15.verbs ≠ [] ∧ e.scope check_6fa23c517bf7_15.context = .yes ∧
      e.sameSubject check_6fa23c517bf7_15.subject = .yes ∧
      ∀ v ∈ check_6fa23c517bf7_15.verbs, e.measure v check_6fa23c517bf7_15.subject = .yes) ∧
    review check_6fa23c517bf7_15 {e with outcome := f} = ((review check_6fa23c517bf7_15 e).1, f check_6fa23c517bf7_15.subject) :=
  ⟨recorded_iff check_6fa23c517bf7_15 e, outcome_independent check_6fa23c517bf7_15 e f⟩
example : tests check_6fa23c517bf7_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十三条（节选）　本市依托排球、网球、游泳、自行车等优势体育项目和足球、篮球、乒乓球、羽毛球、马拉松等群众参与度高的体育项目，加强全民健身活动的推广普及，提升公众参加体育运动的积极性。
制度和政策行动的记录与成效分核
-/
def check_ccea61a72eec_13 : Rule :=
  ⟨"本市依托排球、网球、游泳、自行车等优势体育项目和足球、篮球、乒乓球、羽毛球、马拉松等群众参与度高的体育项目，", ["加强"], "全民健身活动的推广普及，提升公众参加体育运动的积极性"⟩
theorem rule_ccea61a72eec_13 (e : Evidence) (f : String → Fact) :
    ((review check_ccea61a72eec_13 e).1 = .recorded ↔
      check_ccea61a72eec_13.verbs ≠ [] ∧ e.scope check_ccea61a72eec_13.context = .yes ∧
      e.sameSubject check_ccea61a72eec_13.subject = .yes ∧
      ∀ v ∈ check_ccea61a72eec_13.verbs, e.measure v check_ccea61a72eec_13.subject = .yes) ∧
    review check_ccea61a72eec_13 {e with outcome := f} = ((review check_ccea61a72eec_13 e).1, f check_ccea61a72eec_13.subject) :=
  ⟨recorded_iff check_ccea61a72eec_13 e, outcome_independent check_ccea61a72eec_13 e f⟩
example : tests check_ccea61a72eec_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第二条（节选）　区人民代表大会常务委员会（以下简称区人大常委会）在街道设立街道工作委员会（以下简称人大街道工委）。
制度和政策行动的记录与成效分核
-/
def check_ce5d489fbbe3_2 : Rule :=
  ⟨"区人民代表大会常务委员会（以下简称区人大常委会）在街道", ["设立"], "街道工作委员会（以下简称人大街道工委）"⟩
theorem rule_ce5d489fbbe3_2 (e : Evidence) (f : String → Fact) :
    ((review check_ce5d489fbbe3_2 e).1 = .recorded ↔
      check_ce5d489fbbe3_2.verbs ≠ [] ∧ e.scope check_ce5d489fbbe3_2.context = .yes ∧
      e.sameSubject check_ce5d489fbbe3_2.subject = .yes ∧
      ∀ v ∈ check_ce5d489fbbe3_2.verbs, e.measure v check_ce5d489fbbe3_2.subject = .yes) ∧
    review check_ce5d489fbbe3_2 {e with outcome := f} = ((review check_ce5d489fbbe3_2 e).1, f check_ce5d489fbbe3_2.subject) :=
  ⟨recorded_iff check_ce5d489fbbe3_2 e, outcome_independent check_ce5d489fbbe3_2 e f⟩
example : tests check_ce5d489fbbe3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十六条（节选）　补选区人民代表大会代表，区设立补选领导小组，主持补选工作，受区人民代表大会常务委员会领导；
制度和政策行动的记录与成效分核
-/
def check_6c08b68ed8d9_56 : Rule :=
  ⟨"补选区人民代表大会代表，区", ["设立"], "补选领导小组，主持补选工作，受区人民代表大会常务委员会领导"⟩
theorem rule_6c08b68ed8d9_56 (e : Evidence) (f : String → Fact) :
    ((review check_6c08b68ed8d9_56 e).1 = .recorded ↔
      check_6c08b68ed8d9_56.verbs ≠ [] ∧ e.scope check_6c08b68ed8d9_56.context = .yes ∧
      e.sameSubject check_6c08b68ed8d9_56.subject = .yes ∧
      ∀ v ∈ check_6c08b68ed8d9_56.verbs, e.measure v check_6c08b68ed8d9_56.subject = .yes) ∧
    review check_6c08b68ed8d9_56 {e with outcome := f} = ((review check_6c08b68ed8d9_56 e).1, f check_6c08b68ed8d9_56.subject) :=
  ⟨recorded_iff check_6c08b68ed8d9_56 e, outcome_independent check_6c08b68ed8d9_56 e f⟩
example : tests check_6c08b68ed8d9_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第三条（节选）　本市历史文化名城保护工作坚持中国共产党的领导，遵循科学规划、严格保护、合理利用、传承发展、多方参与、共治共享的原则，推动历史文化遗产的系统性保护和历史文化名城的整体保护，保持和延续历史文化名城传统格局和历史风貌，维护历史文化遗产的真实性和完整性，促进历史文化保护传承与城乡建设融合发展，彰显河海相映、中西合璧、古今交融、开放包容的天津历史文化特色。
制度和政策行动的记录与成效分核
-/
def check_cb0a147a2168_3 : Rule :=
  ⟨"本市历史文化名城保护工作", ["坚持"], "中国共产党的领导，遵循科学规划、严格保护、合理利用、传承发展、多方参与、共治共享的原则，推动历史文化遗产的系统性保护和历史文化名城的整体保护，保持和延续历史文化名城传统格局和历史风貌，维护历史文化遗产的真实性和完整性，促进历史文化保护传承与城乡建设融合发展，彰显河海相映、中西合璧、古今交融、开放包容的天津历史文化特色"⟩
theorem rule_cb0a147a2168_3 (e : Evidence) (f : String → Fact) :
    ((review check_cb0a147a2168_3 e).1 = .recorded ↔
      check_cb0a147a2168_3.verbs ≠ [] ∧ e.scope check_cb0a147a2168_3.context = .yes ∧
      e.sameSubject check_cb0a147a2168_3.subject = .yes ∧
      ∀ v ∈ check_cb0a147a2168_3.verbs, e.measure v check_cb0a147a2168_3.subject = .yes) ∧
    review check_cb0a147a2168_3 {e with outcome := f} = ((review check_cb0a147a2168_3 e).1, f check_cb0a147a2168_3.subject) :=
  ⟨recorded_iff check_cb0a147a2168_3 e, outcome_independent check_cb0a147a2168_3 e f⟩
example : tests check_cb0a147a2168_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十三条（节选）　本市整合各类历史文化资源，加强重点区域的保护利用，促进大运河文化带、长城文化带、海河文化带、海洋文化带沿线生态景观、历史遗存、传统文化、城乡传统风貌等独特资源的传承与发展；
制度和政策行动的记录与成效分核
-/
def check_cb0a147a2168_13 : Rule :=
  ⟨"本市整合各类历史文化资源，", ["加强"], "重点区域的保护利用，促进大运河文化带、长城文化带、海河文化带、海洋文化带沿线生态景观、历史遗存、传统文化、城乡传统风貌等独特资源的传承与发展"⟩
theorem rule_cb0a147a2168_13 (e : Evidence) (f : String → Fact) :
    ((review check_cb0a147a2168_13 e).1 = .recorded ↔
      check_cb0a147a2168_13.verbs ≠ [] ∧ e.scope check_cb0a147a2168_13.context = .yes ∧
      e.sameSubject check_cb0a147a2168_13.subject = .yes ∧
      ∀ v ∈ check_cb0a147a2168_13.verbs, e.measure v check_cb0a147a2168_13.subject = .yes) ∧
    review check_cb0a147a2168_13 {e with outcome := f} = ((review check_cb0a147a2168_13 e).1, f check_cb0a147a2168_13.subject) :=
  ⟨recorded_iff check_cb0a147a2168_13 e, outcome_independent check_cb0a147a2168_13 e f⟩
example : tests check_cb0a147a2168_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第十八条（节选）　本市对耕地实行特殊保护，严守耕地保护红线，严格控制耕地转为非耕地。
制度和政策行动的记录与成效分核
-/
def check_a4b35057b5bb_18 : Rule :=
  ⟨"本市对耕地", ["实行"], "特殊保护，严守耕地保护红线，严格控制耕地转为非耕地"⟩
theorem rule_a4b35057b5bb_18 (e : Evidence) (f : String → Fact) :
    ((review check_a4b35057b5bb_18 e).1 = .recorded ↔
      check_a4b35057b5bb_18.verbs ≠ [] ∧ e.scope check_a4b35057b5bb_18.context = .yes ∧
      e.sameSubject check_a4b35057b5bb_18.subject = .yes ∧
      ∀ v ∈ check_a4b35057b5bb_18.verbs, e.measure v check_a4b35057b5bb_18.subject = .yes) ∧
    review check_a4b35057b5bb_18 {e with outcome := f} = ((review check_a4b35057b5bb_18 e).1, f check_a4b35057b5bb_18.subject) :=
  ⟨recorded_iff check_a4b35057b5bb_18 e, outcome_independent check_a4b35057b5bb_18 e f⟩
example : tests check_a4b35057b5bb_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第七条（节选）　本市推进金融创新运营示范区建设，实施金融发展相关扶持政策，支持引进金融机构和金融人才，鼓励金融创新，增强金融服务实体经济能力，促进中国（天津）自由贸易试验区金融改革创新和京津冀协同发展。
制度和政策行动的记录与成效分核
-/
def check_c6df7d35eabf_7 : Rule :=
  ⟨"本市", ["推进"], "金融创新运营示范区建设，实施金融发展相关扶持政策，支持引进金融机构和金融人才，鼓励金融创新，增强金融服务实体经济能力，促进中国（天津）自由贸易试验区金融改革创新和京津冀协同发展"⟩
theorem rule_c6df7d35eabf_7 (e : Evidence) (f : String → Fact) :
    ((review check_c6df7d35eabf_7 e).1 = .recorded ↔
      check_c6df7d35eabf_7.verbs ≠ [] ∧ e.scope check_c6df7d35eabf_7.context = .yes ∧
      e.sameSubject check_c6df7d35eabf_7.subject = .yes ∧
      ∀ v ∈ check_c6df7d35eabf_7.verbs, e.measure v check_c6df7d35eabf_7.subject = .yes) ∧
    review check_c6df7d35eabf_7 {e with outcome := f} = ((review check_c6df7d35eabf_7 e).1, f check_c6df7d35eabf_7.subject) :=
  ⟨recorded_iff check_c6df7d35eabf_7 e, outcome_independent check_c6df7d35eabf_7 e f⟩
example : tests check_c6df7d35eabf_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三条（节选）　本市城市更新工作坚持中国共产党的领导，坚持以人民为中心，坚持系统观念、规划引领、统筹发展和安全，坚持保护第一、应保尽保、以用促保，坚持实事求是、因地制宜，尽力而为、量力而行，促进城市结构优化、功能完善、文脉赓续、品质提升。
制度和政策行动的记录与成效分核
-/
def check_b8083ba54a43_3 : Rule :=
  ⟨"本市城市更新工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持系统观念、规划引领、统筹发展和安全，坚持保护第一、应保尽保、以用促保，坚持实事求是、因地制宜，尽力而为、量力而行，促进城市结构优化、功能完善、文脉赓续、品质提升"⟩
theorem rule_b8083ba54a43_3 (e : Evidence) (f : String → Fact) :
    ((review check_b8083ba54a43_3 e).1 = .recorded ↔
      check_b8083ba54a43_3.verbs ≠ [] ∧ e.scope check_b8083ba54a43_3.context = .yes ∧
      e.sameSubject check_b8083ba54a43_3.subject = .yes ∧
      ∀ v ∈ check_b8083ba54a43_3.verbs, e.measure v check_b8083ba54a43_3.subject = .yes) ∧
    review check_b8083ba54a43_3 {e with outcome := f} = ((review check_b8083ba54a43_3 e).1, f check_b8083ba54a43_3.subject) :=
  ⟨recorded_iff check_b8083ba54a43_3 e, outcome_independent check_b8083ba54a43_3 e f⟩
example : tests check_b8083ba54a43_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三条（节选）　本市基本医疗保险坚持全覆盖、保基本、多层次、可持续的方针，遵循保障水平与经济社会发展水平相适应、权利与义务相对应、公平与效率相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_83ad3ddb4c04_3 : Rule :=
  ⟨"本市基本医疗保险", ["坚持"], "全覆盖、保基本、多层次、可持续的方针，遵循保障水平与经济社会发展水平相适应、权利与义务相对应、公平与效率相结合的原则"⟩
theorem rule_83ad3ddb4c04_3 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_3 e).1 = .recorded ↔
      check_83ad3ddb4c04_3.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_3.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_3.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_3.verbs, e.measure v check_83ad3ddb4c04_3.subject = .yes) ∧
    review check_83ad3ddb4c04_3 {e with outcome := f} = ((review check_83ad3ddb4c04_3 e).1, f check_83ad3ddb4c04_3.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_3 e, outcome_independent check_83ad3ddb4c04_3 e f⟩
example : tests check_83ad3ddb4c04_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第二十条（节选）　门诊特定疾病实行定点就医和特定的医药服务范围管理。
制度和政策行动的记录与成效分核
-/
def check_83ad3ddb4c04_20 : Rule :=
  ⟨"门诊特定疾病", ["实行"], "定点就医和特定的医药服务范围管理"⟩
theorem rule_83ad3ddb4c04_20 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_20 e).1 = .recorded ↔
      check_83ad3ddb4c04_20.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_20.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_20.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_20.verbs, e.measure v check_83ad3ddb4c04_20.subject = .yes) ∧
    review check_83ad3ddb4c04_20 {e with outcome := f} = ((review check_83ad3ddb4c04_20 e).1, f check_83ad3ddb4c04_20.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_20 e, outcome_independent check_83ad3ddb4c04_20 e f⟩
example : tests check_83ad3ddb4c04_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十六条（节选）　参保人员在本市定点医药机构发生的医疗费用，优先实行联网直接结算。
制度和政策行动的记录与成效分核
-/
def check_83ad3ddb4c04_36 : Rule :=
  ⟨"参保人员在本市定点医药机构发生的医疗费用，优先", ["实行"], "联网直接结算"⟩
theorem rule_83ad3ddb4c04_36 (e : Evidence) (f : String → Fact) :
    ((review check_83ad3ddb4c04_36 e).1 = .recorded ↔
      check_83ad3ddb4c04_36.verbs ≠ [] ∧ e.scope check_83ad3ddb4c04_36.context = .yes ∧
      e.sameSubject check_83ad3ddb4c04_36.subject = .yes ∧
      ∀ v ∈ check_83ad3ddb4c04_36.verbs, e.measure v check_83ad3ddb4c04_36.subject = .yes) ∧
    review check_83ad3ddb4c04_36 {e with outcome := f} = ((review check_83ad3ddb4c04_36 e).1, f check_83ad3ddb4c04_36.subject) :=
  ⟨recorded_iff check_83ad3ddb4c04_36 e, outcome_independent check_83ad3ddb4c04_36 e f⟩
example : tests check_83ad3ddb4c04_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文节选
第二十五条（节选）　本市构建市、区、乡镇（街道）、村（社区）四级大运河文化遗产展示体系，加强大运河沿线重要遗迹遗址的展示利用，完善遗产展示配套设施，提升大运河文化遗产展示利用的综合水平。
制度和政策行动的记录与成效分核
-/
def check_3456a7933764_25 : Rule :=
  ⟨"本市构建市、区、乡镇（街道）、村（社区）四级大运河文化遗产展示体系，", ["加强"], "大运河沿线重要遗迹遗址的展示利用，完善遗产展示配套设施，提升大运河文化遗产展示利用的综合水平"⟩
theorem rule_3456a7933764_25 (e : Evidence) (f : String → Fact) :
    ((review check_3456a7933764_25 e).1 = .recorded ↔
      check_3456a7933764_25.verbs ≠ [] ∧ e.scope check_3456a7933764_25.context = .yes ∧
      e.sameSubject check_3456a7933764_25.subject = .yes ∧
      ∀ v ∈ check_3456a7933764_25.verbs, e.measure v check_3456a7933764_25.subject = .yes) ∧
    review check_3456a7933764_25 {e with outcome := f} = ((review check_3456a7933764_25 e).1, f check_3456a7933764_25.subject) :=
  ⟨recorded_iff check_3456a7933764_25 e, outcome_independent check_3456a7933764_25 e f⟩
example : tests check_3456a7933764_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十五条（节选）　乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，开展调研等活动；
制度和政策行动的记录与成效分核
-/
def check_05ecc0f8c64e_35 : Rule :=
  ⟨"乡、民族乡、镇的人民代表大会代表在本级人民代表大会闭会期间，根据统一安排，", ["开展"], "调研等活动"⟩
theorem rule_05ecc0f8c64e_35 (e : Evidence) (f : String → Fact) :
    ((review check_05ecc0f8c64e_35 e).1 = .recorded ↔
      check_05ecc0f8c64e_35.verbs ≠ [] ∧ e.scope check_05ecc0f8c64e_35.context = .yes ∧
      e.sameSubject check_05ecc0f8c64e_35.subject = .yes ∧
      ∀ v ∈ check_05ecc0f8c64e_35.verbs, e.measure v check_05ecc0f8c64e_35.subject = .yes) ∧
    review check_05ecc0f8c64e_35 {e with outcome := f} = ((review check_05ecc0f8c64e_35 e).1, f check_05ecc0f8c64e_35.subject) :=
  ⟨recorded_iff check_05ecc0f8c64e_35 e, outcome_independent check_05ecc0f8c64e_35 e f⟩
example : tests check_05ecc0f8c64e_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十八条（节选）　在本市举办重大活动期间，鼓励引导经营性户外广告设施所有人或者使用人，结合自身实际，配合发布公益广告。
制度和政策行动的记录与成效分核
-/
def check_d33e5e249ba3_28 : Rule :=
  ⟨"在本市举办重大活动期间，", ["鼓励"], "引导经营性户外广告设施所有人或者使用人，结合自身实际，配合发布公益广告"⟩
theorem rule_d33e5e249ba3_28 (e : Evidence) (f : String → Fact) :
    ((review check_d33e5e249ba3_28 e).1 = .recorded ↔
      check_d33e5e249ba3_28.verbs ≠ [] ∧ e.scope check_d33e5e249ba3_28.context = .yes ∧
      e.sameSubject check_d33e5e249ba3_28.subject = .yes ∧
      ∀ v ∈ check_d33e5e249ba3_28.verbs, e.measure v check_d33e5e249ba3_28.subject = .yes) ∧
    review check_d33e5e249ba3_28 {e with outcome := f} = ((review check_d33e5e249ba3_28 e).1, f check_d33e5e249ba3_28.subject) :=
  ⟨recorded_iff check_d33e5e249ba3_28 e, outcome_independent check_d33e5e249ba3_28 e f⟩
example : tests check_d33e5e249ba3_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十二条（节选）　本市全面贯彻落实马克思主义在意识形态领域指导地位的根本制度，坚持社会主义先进文化前进方向，继承和弘扬中华民族优秀传统文化，加强爱国主义、集体主义和中国特色社会主义教育，培育和践行社会主义核心价值观，防范和抵制不良文化的影响，坚定维护意识形态安全。
制度和政策行动的记录与成效分核
-/
def check_28bde0b0a6f8_22 : Rule :=
  ⟨"本市全面", ["贯彻"], "落实马克思主义在意识形态领域指导地位的根本制度，坚持社会主义先进文化前进方向，继承和弘扬中华民族优秀传统文化，加强爱国主义、集体主义和中国特色社会主义教育，培育和践行社会主义核心价值观，防范和抵制不良文化的影响，坚定维护意识形态安全"⟩
theorem rule_28bde0b0a6f8_22 (e : Evidence) (f : String → Fact) :
    ((review check_28bde0b0a6f8_22 e).1 = .recorded ↔
      check_28bde0b0a6f8_22.verbs ≠ [] ∧ e.scope check_28bde0b0a6f8_22.context = .yes ∧
      e.sameSubject check_28bde0b0a6f8_22.subject = .yes ∧
      ∀ v ∈ check_28bde0b0a6f8_22.verbs, e.measure v check_28bde0b0a6f8_22.subject = .yes) ∧
    review check_28bde0b0a6f8_22 {e with outcome := f} = ((review check_28bde0b0a6f8_22 e).1, f check_28bde0b0a6f8_22.subject) :=
  ⟨recorded_iff check_28bde0b0a6f8_22 e, outcome_independent check_28bde0b0a6f8_22 e f⟩
example : tests check_28bde0b0a6f8_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第四条（节选）　本市与北京市、河北省依托京津冀协同发展工作机制，制定京津冀一卡通发展规划、年度计划，共同研究相关重大事项和配套措施，汇集民生服务事项，推进跨区域业务协同，统一应用场景，拓展应用领域和范围。
制度和政策行动的记录与成效分核
-/
def check_40bc20663135_4 : Rule :=
  ⟨"本市与北京市、河北省依托京津冀协同发展工作机制，", ["制定"], "京津冀一卡通发展规划、年度计划，共同研究相关重大事项和配套措施，汇集民生服务事项，推进跨区域业务协同，统一应用场景，拓展应用领域和范围"⟩
theorem rule_40bc20663135_4 (e : Evidence) (f : String → Fact) :
    ((review check_40bc20663135_4 e).1 = .recorded ↔
      check_40bc20663135_4.verbs ≠ [] ∧ e.scope check_40bc20663135_4.context = .yes ∧
      e.sameSubject check_40bc20663135_4.subject = .yes ∧
      ∀ v ∈ check_40bc20663135_4.verbs, e.measure v check_40bc20663135_4.subject = .yes) ∧
    review check_40bc20663135_4 {e with outcome := f} = ((review check_40bc20663135_4 e).1, f check_40bc20663135_4.subject) :=
  ⟨recorded_iff check_40bc20663135_4 e, outcome_independent check_40bc20663135_4 e f⟩
example : tests check_40bc20663135_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十九条（节选）　本市与北京市、河北省共同推进京津冀一卡通和京津冀一网通办融合发展，推动电子社会保障卡二维码与政务服务码、其他行业码互通互认。
制度和政策行动的记录与成效分核
-/
def check_40bc20663135_19 : Rule :=
  ⟨"本市与北京市、河北省共同", ["推进"], "京津冀一卡通和京津冀一网通办融合发展，推动电子社会保障卡二维码与政务服务码、其他行业码互通互认"⟩
theorem rule_40bc20663135_19 (e : Evidence) (f : String → Fact) :
    ((review check_40bc20663135_19 e).1 = .recorded ↔
      check_40bc20663135_19.verbs ≠ [] ∧ e.scope check_40bc20663135_19.context = .yes ∧
      e.sameSubject check_40bc20663135_19.subject = .yes ∧
      ∀ v ∈ check_40bc20663135_19.verbs, e.measure v check_40bc20663135_19.subject = .yes) ∧
    review check_40bc20663135_19 {e with outcome := f} = ((review check_40bc20663135_19 e).1, f check_40bc20663135_19.subject) :=
  ⟨recorded_iff check_40bc20663135_19 e, outcome_independent check_40bc20663135_19 e f⟩
example : tests check_40bc20663135_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十五条（节选）　天津北方国际航运枢纽建设坚持智慧创新引领，推动港航领域科技创新和高新技术引进应用，建立技术、市场和资本共同推动的智能港航产业发展模式。
制度和政策行动的记录与成效分核
-/
def check_72f30b0c0fa3_15 : Rule :=
  ⟨"天津北方国际航运枢纽建设", ["坚持"], "智慧创新引领，推动港航领域科技创新和高新技术引进应用，建立技术、市场和资本共同推动的智能港航产业发展模式"⟩
theorem rule_72f30b0c0fa3_15 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_15 e).1 = .recorded ↔
      check_72f30b0c0fa3_15.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_15.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_15.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_15.verbs, e.measure v check_72f30b0c0fa3_15.subject = .yes) ∧
    review check_72f30b0c0fa3_15 {e with outcome := f} = ((review check_72f30b0c0fa3_15 e).1, f check_72f30b0c0fa3_15.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_15 e, outcome_independent check_72f30b0c0fa3_15 e f⟩
example : tests check_72f30b0c0fa3_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十八条（节选）　本市培育和发展港航领域数字经济新业态、新模式，依托天津港云数据中心，建设港口数据信息枢纽，加强港航物流信息资源集成，促进数据信息开放共享，推进信息化与生产、服务、管理各环节的融合。
制度和政策行动的记录与成效分核
-/
def check_72f30b0c0fa3_18 : Rule :=
  ⟨"本市培育和发展港航领域数字经济新业态、新模式，依托天津港云数据中心，建设港口数据信息枢纽，", ["加强"], "港航物流信息资源集成，促进数据信息开放共享，推进信息化与生产、服务、管理各环节的融合"⟩
theorem rule_72f30b0c0fa3_18 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_18 e).1 = .recorded ↔
      check_72f30b0c0fa3_18.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_18.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_18.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_18.verbs, e.measure v check_72f30b0c0fa3_18.subject = .yes) ∧
    review check_72f30b0c0fa3_18 {e with outcome := f} = ((review check_72f30b0c0fa3_18 e).1, f check_72f30b0c0fa3_18.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_18 e, outcome_independent check_72f30b0c0fa3_18 e f⟩
example : tests check_72f30b0c0fa3_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十一条（节选）　天津北方国际航运枢纽建设坚持绿色发展理念，加强生态环境保护，强化安全监管，推进安全绿色发展。
制度和政策行动的记录与成效分核
-/
def check_72f30b0c0fa3_21 : Rule :=
  ⟨"天津北方国际航运枢纽建设", ["坚持"], "绿色发展理念，加强生态环境保护，强化安全监管，推进安全绿色发展"⟩
theorem rule_72f30b0c0fa3_21 (e : Evidence) (f : String → Fact) :
    ((review check_72f30b0c0fa3_21 e).1 = .recorded ↔
      check_72f30b0c0fa3_21.verbs ≠ [] ∧ e.scope check_72f30b0c0fa3_21.context = .yes ∧
      e.sameSubject check_72f30b0c0fa3_21.subject = .yes ∧
      ∀ v ∈ check_72f30b0c0fa3_21.verbs, e.measure v check_72f30b0c0fa3_21.subject = .yes) ∧
    review check_72f30b0c0fa3_21 {e with outcome := f} = ((review check_72f30b0c0fa3_21 e).1, f check_72f30b0c0fa3_21.subject) :=
  ⟨recorded_iff check_72f30b0c0fa3_21 e, outcome_independent check_72f30b0c0fa3_21 e f⟩
example : tests check_72f30b0c0fa3_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第九条（节选）　发挥京津冀旅游资源优势，统筹跨区域旅游资源，实现优势互补、协同管理、互惠共赢，推动区域旅游协同发展。
制度和政策行动的记录与成效分核
-/
def check_5945dc7423fb_9 : Rule :=
  ⟨"发挥京津冀旅游资源优势，统筹跨区域旅游资源，实现优势互补、协同管理、互惠共赢，", ["推动"], "区域旅游协同发展"⟩
theorem rule_5945dc7423fb_9 (e : Evidence) (f : String → Fact) :
    ((review check_5945dc7423fb_9 e).1 = .recorded ↔
      check_5945dc7423fb_9.verbs ≠ [] ∧ e.scope check_5945dc7423fb_9.context = .yes ∧
      e.sameSubject check_5945dc7423fb_9.subject = .yes ∧
      ∀ v ∈ check_5945dc7423fb_9.verbs, e.measure v check_5945dc7423fb_9.subject = .yes) ∧
    review check_5945dc7423fb_9 {e with outcome := f} = ((review check_5945dc7423fb_9 e).1, f check_5945dc7423fb_9.subject) :=
  ⟨recorded_iff check_5945dc7423fb_9 e, outcome_independent check_5945dc7423fb_9 e f⟩
example : tests check_5945dc7423fb_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十八条（节选）　在发生重大自然灾害等紧急情况时，鼓励业余无线电爱好者组织动员和组织业余无线电爱好者利用业余无线电台提供应急通信服务，并接受市无线电管理部门的指导。
制度和政策行动的记录与成效分核
-/
def check_a9f4e770646b_18 : Rule :=
  ⟨"在发生重大自然灾害等紧急情况时，", ["鼓励"], "业余无线电爱好者组织动员和组织业余无线电爱好者利用业余无线电台提供应急通信服务，并接受市无线电管理部门的指导"⟩
theorem rule_a9f4e770646b_18 (e : Evidence) (f : String → Fact) :
    ((review check_a9f4e770646b_18 e).1 = .recorded ↔
      check_a9f4e770646b_18.verbs ≠ [] ∧ e.scope check_a9f4e770646b_18.context = .yes ∧
      e.sameSubject check_a9f4e770646b_18.subject = .yes ∧
      ∀ v ∈ check_a9f4e770646b_18.verbs, e.measure v check_a9f4e770646b_18.subject = .yes) ∧
    review check_a9f4e770646b_18 {e with outcome := f} = ((review check_a9f4e770646b_18 e).1, f check_a9f4e770646b_18.subject) :=
  ⟨recorded_iff check_a9f4e770646b_18 e, outcome_independent check_a9f4e770646b_18 e f⟩
example : tests check_a9f4e770646b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十三条（节选）　加强并改善城市交通管理，保障人行道和非机动车道的连续、畅通。
制度和政策行动的记录与成效分核
-/
def check_2f951d25b636_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "并改善城市交通管理，保障人行道和非机动车道的连续、畅通"⟩
theorem rule_2f951d25b636_13 (e : Evidence) (f : String → Fact) :
    ((review check_2f951d25b636_13 e).1 = .recorded ↔
      check_2f951d25b636_13.verbs ≠ [] ∧ e.scope check_2f951d25b636_13.context = .yes ∧
      e.sameSubject check_2f951d25b636_13.subject = .yes ∧
      ∀ v ∈ check_2f951d25b636_13.verbs, e.measure v check_2f951d25b636_13.subject = .yes) ∧
    review check_2f951d25b636_13 {e with outcome := f} = ((review check_2f951d25b636_13 e).1, f check_2f951d25b636_13.subject) :=
  ⟨recorded_iff check_2f951d25b636_13 e, outcome_independent check_2f951d25b636_13 e f⟩
example : tests check_2f951d25b636_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十六条（节选）　生态环境主管部门指导监督排放检验机构开展柴油车注册登记前的环保信息公开情况核实、排放污染物检测、环保信息随车清单核查、污染控制装置和车载排放诊断系统检查等。
制度和政策行动的记录与成效分核
-/
def check_2f951d25b636_16 : Rule :=
  ⟨"生态环境主管部门指导监督排放检验机构", ["开展"], "柴油车注册登记前的环保信息公开情况核实、排放污染物检测、环保信息随车清单核查、污染控制装置和车载排放诊断系统检查等"⟩
theorem rule_2f951d25b636_16 (e : Evidence) (f : String → Fact) :
    ((review check_2f951d25b636_16 e).1 = .recorded ↔
      check_2f951d25b636_16.verbs ≠ [] ∧ e.scope check_2f951d25b636_16.context = .yes ∧
      e.sameSubject check_2f951d25b636_16.subject = .yes ∧
      ∀ v ∈ check_2f951d25b636_16.verbs, e.measure v check_2f951d25b636_16.subject = .yes) ∧
    review check_2f951d25b636_16 {e with outcome := f} = ((review check_2f951d25b636_16 e).1, f check_2f951d25b636_16.subject) :=
  ⟨recorded_iff check_2f951d25b636_16 e, outcome_independent check_2f951d25b636_16 e f⟩
example : tests check_2f951d25b636_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三条（节选）　本市标准化工作坚持市场驱动、政府引导、企业为主、社会参与、开放融合，深化改革创新，提升对外开放水平，增强标准供给和保障能力，助推产业升级、绿色发展、城乡建设和社会建设，发挥标准化在推进治理体系和治理能力现代化中的基础性、引领性作用。
制度和政策行动的记录与成效分核
-/
def check_59b6e4cc1dc8_3 : Rule :=
  ⟨"本市标准化工作", ["坚持"], "市场驱动、政府引导、企业为主、社会参与、开放融合，深化改革创新，提升对外开放水平，增强标准供给和保障能力，助推产业升级、绿色发展、城乡建设和社会建设，发挥标准化在推进治理体系和治理能力现代化中的基础性、引领性作用"⟩
theorem rule_59b6e4cc1dc8_3 (e : Evidence) (f : String → Fact) :
    ((review check_59b6e4cc1dc8_3 e).1 = .recorded ↔
      check_59b6e4cc1dc8_3.verbs ≠ [] ∧ e.scope check_59b6e4cc1dc8_3.context = .yes ∧
      e.sameSubject check_59b6e4cc1dc8_3.subject = .yes ∧
      ∀ v ∈ check_59b6e4cc1dc8_3.verbs, e.measure v check_59b6e4cc1dc8_3.subject = .yes) ∧
    review check_59b6e4cc1dc8_3 {e with outcome := f} = ((review check_59b6e4cc1dc8_3 e).1, f check_59b6e4cc1dc8_3.subject) :=
  ⟨recorded_iff check_59b6e4cc1dc8_3 e, outcome_independent check_59b6e4cc1dc8_3 e f⟩
example : tests check_59b6e4cc1dc8_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二条（节选）　本市殡葬管理工作，坚持实行火葬，改革土葬，革除丧葬陋俗，提倡文明、节俭办丧事的方针。
制度和政策行动的记录与成效分核
-/
def check_64835e543afa_2 : Rule :=
  ⟨"本市殡葬管理工作，", ["坚持"], "实行火葬，改革土葬，革除丧葬陋俗，提倡文明、节俭办丧事的方针"⟩
theorem rule_64835e543afa_2 (e : Evidence) (f : String → Fact) :
    ((review check_64835e543afa_2 e).1 = .recorded ↔
      check_64835e543afa_2.verbs ≠ [] ∧ e.scope check_64835e543afa_2.context = .yes ∧
      e.sameSubject check_64835e543afa_2.subject = .yes ∧
      ∀ v ∈ check_64835e543afa_2.verbs, e.measure v check_64835e543afa_2.subject = .yes) ∧
    review check_64835e543afa_2 {e with outcome := f} = ((review check_64835e543afa_2 e).1, f check_64835e543afa_2.subject) :=
  ⟨recorded_iff check_64835e543afa_2 e, outcome_independent check_64835e543afa_2 e f⟩
example : tests check_64835e543afa_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三条（节选）　促进民营经济发展工作坚持中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向。
制度和政策行动的记录与成效分核
-/
def check_faf73ea8e947_3 : Rule :=
  ⟨"促进民营经济发展工作", ["坚持"], "中国共产党的领导，坚持以人民为中心，坚持中国特色社会主义制度，确保民营经济发展的正确政治方向"⟩
theorem rule_faf73ea8e947_3 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_3 e).1 = .recorded ↔
      check_faf73ea8e947_3.verbs ≠ [] ∧ e.scope check_faf73ea8e947_3.context = .yes ∧
      e.sameSubject check_faf73ea8e947_3.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_3.verbs, e.measure v check_faf73ea8e947_3.subject = .yes) ∧
    review check_faf73ea8e947_3 {e with outcome := f} = ((review check_faf73ea8e947_3 e).1, f check_faf73ea8e947_3.subject) :=
  ⟨recorded_iff check_faf73ea8e947_3 e, outcome_independent check_faf73ea8e947_3 e f⟩
example : tests check_faf73ea8e947_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第九条（节选）　工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，加强对民营经济的服务，引导民营经济组织依法经营，维护民营经济组织和民营经济人士的合法权益。
制度和政策行动的记录与成效分核
-/
def check_faf73ea8e947_9 : Rule :=
  ⟨"工商业联合会发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，", ["加强"], "民营经济组织经营者思想政治建设，加强对民营经济的服务，引导民营经济组织依法经营，维护民营经济组织和民营经济人士的合法权益"⟩
theorem rule_faf73ea8e947_9 (e : Evidence) (f : String → Fact) :
    ((review check_faf73ea8e947_9 e).1 = .recorded ↔
      check_faf73ea8e947_9.verbs ≠ [] ∧ e.scope check_faf73ea8e947_9.context = .yes ∧
      e.sameSubject check_faf73ea8e947_9.subject = .yes ∧
      ∀ v ∈ check_faf73ea8e947_9.verbs, e.measure v check_faf73ea8e947_9.subject = .yes) ∧
    review check_faf73ea8e947_9 {e with outcome := f} = ((review check_faf73ea8e947_9 e).1, f check_faf73ea8e947_9.subject) :=
  ⟨recorded_iff check_faf73ea8e947_9 e, outcome_independent check_faf73ea8e947_9 e f⟩
example : tests check_faf73ea8e947_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十七条（节选）　发现跨区域重大隐患和问题的，开展联合会商，协同采取相应措施；
制度和政策行动的记录与成效分核
-/
def check_1565e1b7abde_57 : Rule :=
  ⟨"发现跨区域重大隐患和问题的，", ["开展"], "联合会商，协同采取相应措施"⟩
theorem rule_1565e1b7abde_57 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_57 e).1 = .recorded ↔
      check_1565e1b7abde_57.verbs ≠ [] ∧ e.scope check_1565e1b7abde_57.context = .yes ∧
      e.sameSubject check_1565e1b7abde_57.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_57.verbs, e.measure v check_1565e1b7abde_57.subject = .yes) ∧
    review check_1565e1b7abde_57 {e with outcome := f} = ((review check_1565e1b7abde_57 e).1, f check_1565e1b7abde_57.subject) :=
  ⟨recorded_iff check_1565e1b7abde_57 e, outcome_independent check_1565e1b7abde_57 e f⟩
example : tests check_1565e1b7abde_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十八条（节选）　本市在国家有关部门的统筹指导下，与永定河流域上游地区加强生态环境、自然资源、水文水资源、水土保持、气象、自然灾害等的联合监测和信息共享。
制度和政策行动的记录与成效分核
-/
def check_1565e1b7abde_58 : Rule :=
  ⟨"本市在国家有关部门的统筹指导下，与永定河流域上游地区", ["加强"], "生态环境、自然资源、水文水资源、水土保持、气象、自然灾害等的联合监测和信息共享"⟩
theorem rule_1565e1b7abde_58 (e : Evidence) (f : String → Fact) :
    ((review check_1565e1b7abde_58 e).1 = .recorded ↔
      check_1565e1b7abde_58.verbs ≠ [] ∧ e.scope check_1565e1b7abde_58.context = .yes ∧
      e.sameSubject check_1565e1b7abde_58.subject = .yes ∧
      ∀ v ∈ check_1565e1b7abde_58.verbs, e.measure v check_1565e1b7abde_58.subject = .yes) ∧
    review check_1565e1b7abde_58 {e with outcome := f} = ((review check_1565e1b7abde_58 e).1, f check_1565e1b7abde_58.subject) :=
  ⟨recorded_iff check_1565e1b7abde_58 e, outcome_independent check_1565e1b7abde_58 e f⟩
example : tests check_1565e1b7abde_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第十一条（节选）　本市对湿地实行分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。
制度和政策行动的记录与成效分核
-/
def check_39ebd596ca3b_11 : Rule :=
  ⟨"本市对湿地", ["实行"], "分级管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地"⟩
theorem rule_39ebd596ca3b_11 (e : Evidence) (f : String → Fact) :
    ((review check_39ebd596ca3b_11 e).1 = .recorded ↔
      check_39ebd596ca3b_11.verbs ≠ [] ∧ e.scope check_39ebd596ca3b_11.context = .yes ∧
      e.sameSubject check_39ebd596ca3b_11.subject = .yes ∧
      ∀ v ∈ check_39ebd596ca3b_11.verbs, e.measure v check_39ebd596ca3b_11.subject = .yes) ∧
    review check_39ebd596ca3b_11 {e with outcome := f} = ((review check_39ebd596ca3b_11 e).1, f check_39ebd596ca3b_11.subject) :=
  ⟨recorded_iff check_39ebd596ca3b_11 e, outcome_independent check_39ebd596ca3b_11 e f⟩
example : tests check_39ebd596ca3b_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三条（节选）　本市生态环境保护坚持人与自然和谐共生，践行绿水青山就是金山银山的理念，贯彻节约优先、保护优先、自然恢复为主的方针，坚持预防为主、综合治理、公众参与、损害担责的原则，统筹山水林田湖草系统治理，实行最严格的生态环境保护制度，建设绿色发展示范城市，开展区域污染协同防治，不断满足人民日益增长的优美生态环境需要。
制度和政策行动的记录与成效分核
-/
def check_bff3b40f8659_3 : Rule :=
  ⟨"本市生态环境保护", ["坚持"], "人与自然和谐共生，践行绿水青山就是金山银山的理念，贯彻节约优先、保护优先、自然恢复为主的方针，坚持预防为主、综合治理、公众参与、损害担责的原则，统筹山水林田湖草系统治理，实行最严格的生态环境保护制度，建设绿色发展示范城市，开展区域污染协同防治，不断满足人民日益增长的优美生态环境需要"⟩
theorem rule_bff3b40f8659_3 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_3 e).1 = .recorded ↔
      check_bff3b40f8659_3.verbs ≠ [] ∧ e.scope check_bff3b40f8659_3.context = .yes ∧
      e.sameSubject check_bff3b40f8659_3.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_3.verbs, e.measure v check_bff3b40f8659_3.subject = .yes) ∧
    review check_bff3b40f8659_3 {e with outcome := f} = ((review check_bff3b40f8659_3 e).1, f check_bff3b40f8659_3.subject) :=
  ⟨recorded_iff check_bff3b40f8659_3 e, outcome_independent check_bff3b40f8659_3 e f⟩
example : tests check_bff3b40f8659_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十九条（节选）　在重点海洋生态功能区、生态环境敏感区和脆弱区等海域划定生态保护红线，加强海洋生态环境保护。
制度和政策行动的记录与成效分核
-/
def check_bff3b40f8659_29 : Rule :=
  ⟨"在重点海洋生态功能区、生态环境敏感区和脆弱区等海域划定生态保护红线，", ["加强"], "海洋生态环境保护"⟩
theorem rule_bff3b40f8659_29 (e : Evidence) (f : String → Fact) :
    ((review check_bff3b40f8659_29 e).1 = .recorded ↔
      check_bff3b40f8659_29.verbs ≠ [] ∧ e.scope check_bff3b40f8659_29.context = .yes ∧
      e.sameSubject check_bff3b40f8659_29.subject = .yes ∧
      ∀ v ∈ check_bff3b40f8659_29.verbs, e.measure v check_bff3b40f8659_29.subject = .yes) ∧
    review check_bff3b40f8659_29 {e with outcome := f} = ((review check_bff3b40f8659_29 e).1, f check_bff3b40f8659_29.subject) :=
  ⟨recorded_iff check_bff3b40f8659_29 e, outcome_independent check_bff3b40f8659_29 e f⟩
example : tests check_bff3b40f8659_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第八条（节选）　本市充分发挥科技创新在碳达峰、碳中和工作中的支撑引领作用，促进绿色低碳技术创新与进步，推动低碳零碳负碳前沿技术研究开发，支持绿色低碳技术成果转化应用。
制度和政策行动的记录与成效分核
-/
def check_c4127df071bb_8 : Rule :=
  ⟨"本市充分发挥科技创新在碳达峰、碳中和工作中的支撑引领作用，促进绿色低碳技术创新与进步，", ["推动"], "低碳零碳负碳前沿技术研究开发，支持绿色低碳技术成果转化应用"⟩
theorem rule_c4127df071bb_8 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_8 e).1 = .recorded ↔
      check_c4127df071bb_8.verbs ≠ [] ∧ e.scope check_c4127df071bb_8.context = .yes ∧
      e.sameSubject check_c4127df071bb_8.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_8.verbs, e.measure v check_c4127df071bb_8.subject = .yes) ∧
    review check_c4127df071bb_8 {e with outcome := f} = ((review check_c4127df071bb_8 e).1, f check_c4127df071bb_8.subject) :=
  ⟨recorded_iff check_c4127df071bb_8 e, outcome_independent check_c4127df071bb_8 e f⟩
example : tests check_c4127df071bb_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十条（节选）　本市构建碳达峰、碳中和科技支撑体系，完善科技奖励、科技人才评价机制，推动碳达峰、碳中和重大科技创新和工程示范，建立完善绿色低碳技术评估、交易体系和科技创新服务平台，激发碳达峰、碳中和科技创新活力。
制度和政策行动的记录与成效分核
-/
def check_c4127df071bb_60 : Rule :=
  ⟨"本市构建碳达峰、碳中和科技支撑体系，", ["完善"], "科技奖励、科技人才评价机制，推动碳达峰、碳中和重大科技创新和工程示范，建立完善绿色低碳技术评估、交易体系和科技创新服务平台，激发碳达峰、碳中和科技创新活力"⟩
theorem rule_c4127df071bb_60 (e : Evidence) (f : String → Fact) :
    ((review check_c4127df071bb_60 e).1 = .recorded ↔
      check_c4127df071bb_60.verbs ≠ [] ∧ e.scope check_c4127df071bb_60.context = .yes ∧
      e.sameSubject check_c4127df071bb_60.subject = .yes ∧
      ∀ v ∈ check_c4127df071bb_60.verbs, e.measure v check_c4127df071bb_60.subject = .yes) ∧
    review check_c4127df071bb_60 {e with outcome := f} = ((review check_c4127df071bb_60 e).1, f check_c4127df071bb_60.subject) :=
  ⟨recorded_iff check_c4127df071bb_60 e, outcome_independent check_c4127df071bb_60 e f⟩
example : tests check_c4127df071bb_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第八条（节选）　建立区域信用合作机制，推动与北京市、河北省以及其他省、自治区、直辖市的信用信息共享和信用评价结果互认，加强重点领域跨区域联合激励和惩戒。
制度和政策行动的记录与成效分核
-/
def check_3f085cebdfae_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "区域信用合作机制，推动与北京市、河北省以及其他省、自治区、直辖市的信用信息共享和信用评价结果互认，加强重点领域跨区域联合激励和惩戒"⟩
theorem rule_3f085cebdfae_8 (e : Evidence) (f : String → Fact) :
    ((review check_3f085cebdfae_8 e).1 = .recorded ↔
      check_3f085cebdfae_8.verbs ≠ [] ∧ e.scope check_3f085cebdfae_8.context = .yes ∧
      e.sameSubject check_3f085cebdfae_8.subject = .yes ∧
      ∀ v ∈ check_3f085cebdfae_8.verbs, e.measure v check_3f085cebdfae_8.subject = .yes) ∧
    review check_3f085cebdfae_8 {e with outcome := f} = ((review check_3f085cebdfae_8 e).1, f check_3f085cebdfae_8.subject) :=
  ⟨recorded_iff check_3f085cebdfae_8 e, outcome_independent check_3f085cebdfae_8 e f⟩
example : tests check_3f085cebdfae_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第五条（节选）　本市实行禁毒工作责任制，将禁毒工作纳入社会治安综合治理工作考评体系和城市平安建设、精神文明建设内容。
制度和政策行动的记录与成效分核
-/
def check_059695ed251c_5 : Rule :=
  ⟨"本市", ["实行"], "禁毒工作责任制，将禁毒工作纳入社会治安综合治理工作考评体系和城市平安建设、精神文明建设内容"⟩
theorem rule_059695ed251c_5 (e : Evidence) (f : String → Fact) :
    ((review check_059695ed251c_5 e).1 = .recorded ↔
      check_059695ed251c_5.verbs ≠ [] ∧ e.scope check_059695ed251c_5.context = .yes ∧
      e.sameSubject check_059695ed251c_5.subject = .yes ∧
      ∀ v ∈ check_059695ed251c_5.verbs, e.measure v check_059695ed251c_5.subject = .yes) ∧
    review check_059695ed251c_5 {e with outcome := f} = ((review check_059695ed251c_5 e).1, f check_059695ed251c_5.subject) :=
  ⟨recorded_iff check_059695ed251c_5 e, outcome_independent check_059695ed251c_5 e f⟩
example : tests check_059695ed251c_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十二条（节选）　本市戒毒工作采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，开展戒毒治疗、康复指导、救助服务等工作，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。
制度和政策行动的记录与成效分核
-/
def check_059695ed251c_32 : Rule :=
  ⟨"本市戒毒工作采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施，", ["开展"], "戒毒治疗、康复指导、救助服务等工作，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员"⟩
theorem rule_059695ed251c_32 (e : Evidence) (f : String → Fact) :
    ((review check_059695ed251c_32 e).1 = .recorded ↔
      check_059695ed251c_32.verbs ≠ [] ∧ e.scope check_059695ed251c_32.context = .yes ∧
      e.sameSubject check_059695ed251c_32.subject = .yes ∧
      ∀ v ∈ check_059695ed251c_32.verbs, e.measure v check_059695ed251c_32.subject = .yes) ∧
    review check_059695ed251c_32 {e with outcome := f} = ((review check_059695ed251c_32 e).1, f check_059695ed251c_32.subject) :=
  ⟨recorded_iff check_059695ed251c_32 e, outcome_independent check_059695ed251c_32 e f⟩
example : tests check_059695ed251c_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十五条（节选）　区人民政府根据本区实际情况，建立社区戒毒、社区康复服务管理中心，或者在乡镇人民政府、街道办事处设立社区戒毒、社区康复工作站，开展社区戒毒、社区康复工作。
制度和政策行动的记录与成效分核
-/
def check_059695ed251c_35 : Rule :=
  ⟨"区人民政府根据本区实际情况，", ["建立"], "社区戒毒、社区康复服务管理中心，或者在乡镇人民政府、街道办事处设立社区戒毒、社区康复工作站，开展社区戒毒、社区康复工作"⟩
theorem rule_059695ed251c_35 (e : Evidence) (f : String → Fact) :
    ((review check_059695ed251c_35 e).1 = .recorded ↔
      check_059695ed251c_35.verbs ≠ [] ∧ e.scope check_059695ed251c_35.context = .yes ∧
      e.sameSubject check_059695ed251c_35.subject = .yes ∧
      ∀ v ∈ check_059695ed251c_35.verbs, e.measure v check_059695ed251c_35.subject = .yes) ∧
    review check_059695ed251c_35 {e with outcome := f} = ((review check_059695ed251c_35 e).1, f check_059695ed251c_35.subject) :=
  ⟨recorded_iff check_059695ed251c_35 e, outcome_independent check_059695ed251c_35 e f⟩
example : tests check_059695ed251c_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五条（节选）　本市科学技术工作，服务制造业立市战略，做强优势产业，加快培育战略性新兴产业和未来产业，积极部署基础研究和应用研究，着力推动关键核心技术攻关，促进创新链产业链深度融合，保障产业链供应链安全稳定。
制度和政策行动的记录与成效分核
-/
def check_31d3ab42cd18_5 : Rule :=
  ⟨"本市科学技术工作，服务制造业立市战略，做强优势产业，", ["加快"], "培育战略性新兴产业和未来产业，积极部署基础研究和应用研究，着力推动关键核心技术攻关，促进创新链产业链深度融合，保障产业链供应链安全稳定"⟩
theorem rule_31d3ab42cd18_5 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_5 e).1 = .recorded ↔
      check_31d3ab42cd18_5.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_5.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_5.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_5.verbs, e.measure v check_31d3ab42cd18_5.subject = .yes) ∧
    review check_31d3ab42cd18_5 {e with outcome := f} = ((review check_31d3ab42cd18_5 e).1, f check_31d3ab42cd18_5.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_5 e, outcome_independent check_31d3ab42cd18_5 e f⟩
example : tests check_31d3ab42cd18_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十四条（节选）　本市推动实施开放包容、互惠共享的国际科技合作，探索国际合作新模式和新路径，深化“一带一路”国际科技合作。
制度和政策行动的记录与成效分核
-/
def check_31d3ab42cd18_54 : Rule :=
  ⟨"本市", ["推动"], "实施开放包容、互惠共享的国际科技合作，探索国际合作新模式和新路径，深化“一带一路”国际科技合作"⟩
theorem rule_31d3ab42cd18_54 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_54 e).1 = .recorded ↔
      check_31d3ab42cd18_54.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_54.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_54.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_54.verbs, e.measure v check_31d3ab42cd18_54.subject = .yes) ∧
    review check_31d3ab42cd18_54 {e with outcome := f} = ((review check_31d3ab42cd18_54 e).1, f check_31d3ab42cd18_54.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_54 e, outcome_independent check_31d3ab42cd18_54 e f⟩
example : tests check_31d3ab42cd18_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十五条（节选）　本市坚持优化科技创新空间布局，打造科技创新聚集区和标志区，高质量推动国家自主创新示范区建设，高标准推动国家新一代人工智能创新发展试验区建设。
制度和政策行动的记录与成效分核
-/
def check_31d3ab42cd18_55 : Rule :=
  ⟨"本市", ["坚持"], "优化科技创新空间布局，打造科技创新聚集区和标志区，高质量推动国家自主创新示范区建设，高标准推动国家新一代人工智能创新发展试验区建设"⟩
theorem rule_31d3ab42cd18_55 (e : Evidence) (f : String → Fact) :
    ((review check_31d3ab42cd18_55 e).1 = .recorded ↔
      check_31d3ab42cd18_55.verbs ≠ [] ∧ e.scope check_31d3ab42cd18_55.context = .yes ∧
      e.sameSubject check_31d3ab42cd18_55.subject = .yes ∧
      ∀ v ∈ check_31d3ab42cd18_55.verbs, e.measure v check_31d3ab42cd18_55.subject = .yes) ∧
    review check_31d3ab42cd18_55 {e with outcome := f} = ((review check_31d3ab42cd18_55 e).1, f check_31d3ab42cd18_55.subject) :=
  ⟨recorded_iff check_31d3ab42cd18_55 e, outcome_independent check_31d3ab42cd18_55 e f⟩
example : tests check_31d3ab42cd18_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十条（节选）　根据实际需要，设立相关类别突发事件应急指挥机构，组织、协调、指挥突发事件应对工作。
制度和政策行动的记录与成效分核
-/
def check_17aebc376d83_10 : Rule :=
  ⟨"根据实际需要，", ["设立"], "相关类别突发事件应急指挥机构，组织、协调、指挥突发事件应对工作"⟩
theorem rule_17aebc376d83_10 (e : Evidence) (f : String → Fact) :
    ((review check_17aebc376d83_10 e).1 = .recorded ↔
      check_17aebc376d83_10.verbs ≠ [] ∧ e.scope check_17aebc376d83_10.context = .yes ∧
      e.sameSubject check_17aebc376d83_10.subject = .yes ∧
      ∀ v ∈ check_17aebc376d83_10.verbs, e.measure v check_17aebc376d83_10.subject = .yes) ∧
    review check_17aebc376d83_10 {e with outcome := f} = ((review check_17aebc376d83_10 e).1, f check_17aebc376d83_10.subject) :=
  ⟨recorded_iff check_17aebc376d83_10 e, outcome_independent check_17aebc376d83_10 e f⟩
example : tests check_17aebc376d83_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第五条（节选）　会同有关部门健全监测网络，根据需要设立监测点，充分运用大数据、云计算、区块链、人工智能等技术，综合评价监测数据，及时发现潜在隐患和可能发生的突发公共卫生事件。
制度和政策行动的记录与成效分核
-/
def check_65f63c8970f6_5 : Rule :=
  ⟨"会同有关部门", ["健全"], "监测网络，根据需要设立监测点，充分运用大数据、云计算、区块链、人工智能等技术，综合评价监测数据，及时发现潜在隐患和可能发生的突发公共卫生事件"⟩
theorem rule_65f63c8970f6_5 (e : Evidence) (f : String → Fact) :
    ((review check_65f63c8970f6_5 e).1 = .recorded ↔
      check_65f63c8970f6_5.verbs ≠ [] ∧ e.scope check_65f63c8970f6_5.context = .yes ∧
      e.sameSubject check_65f63c8970f6_5.subject = .yes ∧
      ∀ v ∈ check_65f63c8970f6_5.verbs, e.measure v check_65f63c8970f6_5.subject = .yes) ∧
    review check_65f63c8970f6_5 {e with outcome := f} = ((review check_65f63c8970f6_5 e).1, f check_65f63c8970f6_5.subject) :=
  ⟨recorded_iff check_65f63c8970f6_5 e, outcome_independent check_65f63c8970f6_5 e f⟩
example : tests check_65f63c8970f6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第三十五条（节选）　鼓励红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施的保护责任人与机关、团体、企业事业单位、学校、社区、部队等建立共建共享机制，依托红色资源按照相关规定创建爱国主义教育、党性教育、党史教育、廉政教育、法治教育、国防教育等基地，通过参观学习、主题教育、社会实践等形式，开展革命传统教育和爱国主义教育，发挥红色资源社会教育功能。
制度和政策行动的记录与成效分核
-/
def check_73ae437a02ae_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施的保护责任人与机关、团体、企业事业单位、学校、社区、部队等建立共建共享机制，依托红色资源按照相关规定创建爱国主义教育、党性教育、党史教育、廉政教育、法治教育、国防教育等基地，通过参观学习、主题教育、社会实践等形式，开展革命传统教育和爱国主义教育，发挥红色资源社会教育功能"⟩
theorem rule_73ae437a02ae_35 (e : Evidence) (f : String → Fact) :
    ((review check_73ae437a02ae_35 e).1 = .recorded ↔
      check_73ae437a02ae_35.verbs ≠ [] ∧ e.scope check_73ae437a02ae_35.context = .yes ∧
      e.sameSubject check_73ae437a02ae_35.subject = .yes ∧
      ∀ v ∈ check_73ae437a02ae_35.verbs, e.measure v check_73ae437a02ae_35.subject = .yes) ∧
    review check_73ae437a02ae_35 {e with outcome := f} = ((review check_73ae437a02ae_35 e).1, f check_73ae437a02ae_35.subject) :=
  ⟨recorded_iff check_73ae437a02ae_35 e, outcome_independent check_73ae437a02ae_35 e f⟩
example : tests check_73ae437a02ae_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三条（节选）　本市绿化工作坚持以人为本、生态优先、城乡统筹、因地制宜、科学规划、政府组织、全民参与、共建共享的原则，促进自然生态与人居环境可持续发展。
制度和政策行动的记录与成效分核
-/
def check_99faa2112e8c_3 : Rule :=
  ⟨"本市绿化工作", ["坚持"], "以人为本、生态优先、城乡统筹、因地制宜、科学规划、政府组织、全民参与、共建共享的原则，促进自然生态与人居环境可持续发展"⟩
theorem rule_99faa2112e8c_3 (e : Evidence) (f : String → Fact) :
    ((review check_99faa2112e8c_3 e).1 = .recorded ↔
      check_99faa2112e8c_3.verbs ≠ [] ∧ e.scope check_99faa2112e8c_3.context = .yes ∧
      e.sameSubject check_99faa2112e8c_3.subject = .yes ∧
      ∀ v ∈ check_99faa2112e8c_3.verbs, e.measure v check_99faa2112e8c_3.subject = .yes) ∧
    review check_99faa2112e8c_3 {e with outcome := f} = ((review check_99faa2112e8c_3 e).1, f check_99faa2112e8c_3.subject) :=
  ⟨recorded_iff check_99faa2112e8c_3 e, outcome_independent check_99faa2112e8c_3 e f⟩
example : tests check_99faa2112e8c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第五条（节选）　绿色生态屏障管控地区按照一级管控区、二级管控区、三级管控区实行分级管理。
制度和政策行动的记录与成效分核
-/
def check_61ba3e15cbbf_5 : Rule :=
  ⟨"绿色生态屏障管控地区按照一级管控区、二级管控区、三级管控区", ["实行"], "分级管理"⟩
theorem rule_61ba3e15cbbf_5 (e : Evidence) (f : String → Fact) :
    ((review check_61ba3e15cbbf_5 e).1 = .recorded ↔
      check_61ba3e15cbbf_5.verbs ≠ [] ∧ e.scope check_61ba3e15cbbf_5.context = .yes ∧
      e.sameSubject check_61ba3e15cbbf_5.subject = .yes ∧
      ∀ v ∈ check_61ba3e15cbbf_5.verbs, e.measure v check_61ba3e15cbbf_5.subject = .yes) ∧
    review check_61ba3e15cbbf_5 {e with outcome := f} = ((review check_61ba3e15cbbf_5 e).1, f check_61ba3e15cbbf_5.subject) :=
  ⟨recorded_iff check_61ba3e15cbbf_5 e, outcome_independent check_61ba3e15cbbf_5 e f⟩
example : tests check_61ba3e15cbbf_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三十九条（节选）　市有关部门对产教融合型企业开展行业信用评价，并结合评价结果对产教融合型企业开展分级分类监管，依法实施守信激励和失信惩戒。
制度和政策行动的记录与成效分核
-/
def check_d81165adba48_39 : Rule :=
  ⟨"市有关部门对产教融合型企业", ["开展"], "行业信用评价，并结合评价结果对产教融合型企业开展分级分类监管，依法实施守信激励和失信惩戒"⟩
theorem rule_d81165adba48_39 (e : Evidence) (f : String → Fact) :
    ((review check_d81165adba48_39 e).1 = .recorded ↔
      check_d81165adba48_39.verbs ≠ [] ∧ e.scope check_d81165adba48_39.context = .yes ∧
      e.sameSubject check_d81165adba48_39.subject = .yes ∧
      ∀ v ∈ check_d81165adba48_39.verbs, e.measure v check_d81165adba48_39.subject = .yes) ∧
    review check_d81165adba48_39 {e with outcome := f} = ((review check_d81165adba48_39 e).1, f check_d81165adba48_39.subject) :=
  ⟨recorded_iff check_d81165adba48_39 e, outcome_independent check_d81165adba48_39 e f⟩
example : tests check_d81165adba48_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第三条（节选）　本市节能工作坚持统筹规划、节约优先、政府引导、市场调节、社会参与的原则；
制度和政策行动的记录与成效分核
-/
def check_bd5974a5473a_3 : Rule :=
  ⟨"本市节能工作", ["坚持"], "统筹规划、节约优先、政府引导、市场调节、社会参与的原则"⟩
theorem rule_bd5974a5473a_3 (e : Evidence) (f : String → Fact) :
    ((review check_bd5974a5473a_3 e).1 = .recorded ↔
      check_bd5974a5473a_3.verbs ≠ [] ∧ e.scope check_bd5974a5473a_3.context = .yes ∧
      e.sameSubject check_bd5974a5473a_3.subject = .yes ∧
      ∀ v ∈ check_bd5974a5473a_3.verbs, e.measure v check_bd5974a5473a_3.subject = .yes) ∧
    review check_bd5974a5473a_3 {e with outcome := f} = ((review check_bd5974a5473a_3 e).1, f check_bd5974a5473a_3.subject) :=
  ⟨recorded_iff check_bd5974a5473a_3 e, outcome_independent check_bd5974a5473a_3 e f⟩
example : tests check_bd5974a5473a_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第三十一条（节选）　计量监督实行重点监督和经常监督相结合的制度。
制度和政策行动的记录与成效分核
-/
def check_7a93d9ae69e7_31 : Rule :=
  ⟨"计量监督", ["实行"], "重点监督和经常监督相结合的制度"⟩
theorem rule_7a93d9ae69e7_31 (e : Evidence) (f : String → Fact) :
    ((review check_7a93d9ae69e7_31 e).1 = .recorded ↔
      check_7a93d9ae69e7_31.verbs ≠ [] ∧ e.scope check_7a93d9ae69e7_31.context = .yes ∧
      e.sameSubject check_7a93d9ae69e7_31.subject = .yes ∧
      ∀ v ∈ check_7a93d9ae69e7_31.verbs, e.measure v check_7a93d9ae69e7_31.subject = .yes) ∧
    review check_7a93d9ae69e7_31 {e with outcome := f} = ((review check_7a93d9ae69e7_31 e).1, f check_7a93d9ae69e7_31.subject) :=
  ⟨recorded_iff check_7a93d9ae69e7_31 e, outcome_independent check_7a93d9ae69e7_31 e f⟩
example : tests check_7a93d9ae69e7_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第二十五条（节选）　共青团、妇联、残联等组织，配合教育行政部门开展预防校园欺凌的宣传教育，通过社会工作者、志愿者和帮扶联系机制，对学生开展思想道德教育、法治宣传、心理辅导和特殊帮扶。
制度和政策行动的记录与成效分核
-/
def check_7c815777aa26_25 : Rule :=
  ⟨"共青团、妇联、残联等组织，配合教育行政部门", ["开展"], "预防校园欺凌的宣传教育，通过社会工作者、志愿者和帮扶联系机制，对学生开展思想道德教育、法治宣传、心理辅导和特殊帮扶"⟩
theorem rule_7c815777aa26_25 (e : Evidence) (f : String → Fact) :
    ((review check_7c815777aa26_25 e).1 = .recorded ↔
      check_7c815777aa26_25.verbs ≠ [] ∧ e.scope check_7c815777aa26_25.context = .yes ∧
      e.sameSubject check_7c815777aa26_25.subject = .yes ∧
      ∀ v ∈ check_7c815777aa26_25.verbs, e.measure v check_7c815777aa26_25.subject = .yes) ∧
    review check_7c815777aa26_25 {e with outcome := f} = ((review check_7c815777aa26_25 e).1, f check_7c815777aa26_25.subject) :=
  ⟨recorded_iff check_7c815777aa26_25 e, outcome_independent check_7c815777aa26_25 e f⟩
example : tests check_7c815777aa26_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第三条（节选）　本市食品安全工作坚持中国共产党的领导，把保障人民群众食品安全放在首位，以维护和促进公众健康为目标，坚持最严谨的标准、最严格的监管、最严厉的处罚、最严肃的问责，实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度，落实食品安全工作责任制，提升食品全链条质量安全保障水平。
制度和政策行动的记录与成效分核
-/
def check_19272fb95564_3 : Rule :=
  ⟨"本市食品安全工作", ["坚持"], "中国共产党的领导，把保障人民群众食品安全放在首位，以维护和促进公众健康为目标，坚持最严谨的标准、最严格的监管、最严厉的处罚、最严肃的问责，实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度，落实食品安全工作责任制，提升食品全链条质量安全保障水平"⟩
theorem rule_19272fb95564_3 (e : Evidence) (f : String → Fact) :
    ((review check_19272fb95564_3 e).1 = .recorded ↔
      check_19272fb95564_3.verbs ≠ [] ∧ e.scope check_19272fb95564_3.context = .yes ∧
      e.sameSubject check_19272fb95564_3.subject = .yes ∧
      ∀ v ∈ check_19272fb95564_3.verbs, e.measure v check_19272fb95564_3.subject = .yes) ∧
    review check_19272fb95564_3 {e with outcome := f} = ((review check_19272fb95564_3 e).1, f check_19272fb95564_3.subject) :=
  ⟨recorded_iff check_19272fb95564_3 e, outcome_independent check_19272fb95564_3 e f⟩
example : tests check_19272fb95564_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十一条（节选）　天津市人民政府（以下简称市人民政府）设天津新技术产业园区管理委员会（以下简称园区管委会），代表市人民政府对园区实行统一管理。
制度和政策行动的记录与成效分核
-/
def check_680d457bf860_11 : Rule :=
  ⟨"天津市人民政府（以下简称市人民政府）设天津新技术产业园区管理委员会（以下简称园区管委会），代表市人民政府对园区", ["实行"], "统一管理"⟩
theorem rule_680d457bf860_11 (e : Evidence) (f : String → Fact) :
    ((review check_680d457bf860_11 e).1 = .recorded ↔
      check_680d457bf860_11.verbs ≠ [] ∧ e.scope check_680d457bf860_11.context = .yes ∧
      e.sameSubject check_680d457bf860_11.subject = .yes ∧
      ∀ v ∈ check_680d457bf860_11.verbs, e.measure v check_680d457bf860_11.subject = .yes) ∧
    review check_680d457bf860_11 {e with outcome := f} = ((review check_680d457bf860_11 e).1, f check_680d457bf860_11.subject) :=
  ⟨recorded_iff check_680d457bf860_11 e, outcome_independent check_680d457bf860_11 e f⟩
example : tests check_680d457bf860_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第三条（节选）　本市推进世界一流智慧绿色枢纽港口建设，按照统筹规划、智慧绿色、安全规范、市场运作、集约高效的原则，科学配置港口资源，统筹港产城空间布局，强化港口支撑和服务辐射能力，更好服务京津冀协同发展，深度融入高质量共建“一带一路”，充分发挥天津港作为国际枢纽港的优势和作用，打造我国北方地区联通国内国际双循环的重要战略支点。
制度和政策行动的记录与成效分核
-/
def check_82fe368a224f_3 : Rule :=
  ⟨"本市", ["推进"], "世界一流智慧绿色枢纽港口建设，按照统筹规划、智慧绿色、安全规范、市场运作、集约高效的原则，科学配置港口资源，统筹港产城空间布局，强化港口支撑和服务辐射能力，更好服务京津冀协同发展，深度融入高质量共建“一带一路”，充分发挥天津港作为国际枢纽港的优势和作用，打造我国北方地区联通国内国际双循环的重要战略支点"⟩
theorem rule_82fe368a224f_3 (e : Evidence) (f : String → Fact) :
    ((review check_82fe368a224f_3 e).1 = .recorded ↔
      check_82fe368a224f_3.verbs ≠ [] ∧ e.scope check_82fe368a224f_3.context = .yes ∧
      e.sameSubject check_82fe368a224f_3.subject = .yes ∧
      ∀ v ∈ check_82fe368a224f_3.verbs, e.measure v check_82fe368a224f_3.subject = .yes) ∧
    review check_82fe368a224f_3 {e with outcome := f} = ((review check_82fe368a224f_3 e).1, f check_82fe368a224f_3.subject) :=
  ⟨recorded_iff check_82fe368a224f_3 e, outcome_independent check_82fe368a224f_3 e f⟩
example : tests check_82fe368a224f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
