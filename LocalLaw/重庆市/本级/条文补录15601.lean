import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第二十五条（节选）　鼓励发展直接或者间接依托口岸的经济业态，完善口岸配套服务和提升便利水平，促进铁海联运、江海联运发展，强化与周边地区间的有机衔接，增强口岸辐射带动作用。
地方行动与政策成效分开记录
-/
def check_13bb0ee18277_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "发展直接或者间接依托口岸的经济业态，完善口岸配套服务和提升便利水平，促进铁海联运、江海联运发展，强化与周边地区间的有机衔接，增强口岸辐射带动作用"⟩
theorem rule_13bb0ee18277_25 (e : Evidence) (f : String → Fact) :
    ((review check_13bb0ee18277_25 e).1 = .recorded ↔
      check_13bb0ee18277_25.verbs ≠ [] ∧ e.scope check_13bb0ee18277_25.context = .yes ∧
      e.sameSubject check_13bb0ee18277_25.subject = .yes ∧
      ∀ v ∈ check_13bb0ee18277_25.verbs, e.measure v check_13bb0ee18277_25.subject = .yes) ∧
    review check_13bb0ee18277_25 {e with outcome := f} = ((review check_13bb0ee18277_25 e).1, f check_13bb0ee18277_25.subject) :=
  ⟨recorded_iff check_13bb0ee18277_25 e, outcome_independent check_13bb0ee18277_25 e f⟩
example : tests check_13bb0ee18277_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第七条（节选）　本市弘扬中医药文化，普及中医药知识，营造关心、支持中医药事业发展的社会氛围。
地方行动与政策成效分开记录
-/
def check_d630eb2dfddc_7 : Rule :=
  ⟨"本市", ["弘扬"], "中医药文化，普及中医药知识，营造关心、支持中医药事业发展的社会氛围"⟩
theorem rule_d630eb2dfddc_7 (e : Evidence) (f : String → Fact) :
    ((review check_d630eb2dfddc_7 e).1 = .recorded ↔
      check_d630eb2dfddc_7.verbs ≠ [] ∧ e.scope check_d630eb2dfddc_7.context = .yes ∧
      e.sameSubject check_d630eb2dfddc_7.subject = .yes ∧
      ∀ v ∈ check_d630eb2dfddc_7.verbs, e.measure v check_d630eb2dfddc_7.subject = .yes) ∧
    review check_d630eb2dfddc_7 {e with outcome := f} = ((review check_d630eb2dfddc_7 e).1, f check_d630eb2dfddc_7.subject) :=
  ⟨recorded_iff check_d630eb2dfddc_7 e, outcome_independent check_d630eb2dfddc_7 e f⟩
example : tests check_d630eb2dfddc_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十八条（节选）　建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，推进乡村自治、法治、德治融合发展，提升乡镇人民政府社会管理和服务能力，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心。
地方行动与政策成效分开记录
-/
def check_50f12768379e_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的现代乡村社会治理体制，推进乡村自治、法治、德治融合发展，提升乡镇人民政府社会管理和服务能力，把乡镇建成乡村治理中心、农村服务中心、乡村经济中心"⟩
theorem rule_50f12768379e_38 (e : Evidence) (f : String → Fact) :
    ((review check_50f12768379e_38 e).1 = .recorded ↔
      check_50f12768379e_38.verbs ≠ [] ∧ e.scope check_50f12768379e_38.context = .yes ∧
      e.sameSubject check_50f12768379e_38.subject = .yes ∧
      ∀ v ∈ check_50f12768379e_38.verbs, e.measure v check_50f12768379e_38.subject = .yes) ∧
    review check_50f12768379e_38 {e with outcome := f} = ((review check_50f12768379e_38 e).1, f check_50f12768379e_38.subject) :=
  ⟨recorded_iff check_50f12768379e_38 e, outcome_independent check_50f12768379e_38 e f⟩
example : tests check_50f12768379e_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十四条（节选）　建立健全乡村振兴促进工作目标责任制和考核评价制度，落实乡村振兴考核、督查、评估、约谈等制度。
地方行动与政策成效分开记录
-/
def check_50f12768379e_64 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "乡村振兴促进工作目标责任制和考核评价制度，落实乡村振兴考核、督查、评估、约谈等制度"⟩
theorem rule_50f12768379e_64 (e : Evidence) (f : String → Fact) :
    ((review check_50f12768379e_64 e).1 = .recorded ↔
      check_50f12768379e_64.verbs ≠ [] ∧ e.scope check_50f12768379e_64.context = .yes ∧
      e.sameSubject check_50f12768379e_64.subject = .yes ∧
      ∀ v ∈ check_50f12768379e_64.verbs, e.measure v check_50f12768379e_64.subject = .yes) ∧
    review check_50f12768379e_64 {e with outcome := f} = ((review check_50f12768379e_64 e).1, f check_50f12768379e_64.subject) :=
  ⟨recorded_iff check_50f12768379e_64 e, outcome_independent check_50f12768379e_64 e f⟩
example : tests check_50f12768379e_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十四条（节选）　实行围产期保健和出生缺陷筛查监测制度，防止或者减少出生缺陷发生，提高出生婴儿健康水平。
地方行动与政策成效分开记录
-/
def check_300e74380f35_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "围产期保健和出生缺陷筛查监测制度，防止或者减少出生缺陷发生，提高出生婴儿健康水平"⟩
theorem rule_300e74380f35_34 (e : Evidence) (f : String → Fact) :
    ((review check_300e74380f35_34 e).1 = .recorded ↔
      check_300e74380f35_34.verbs ≠ [] ∧ e.scope check_300e74380f35_34.context = .yes ∧
      e.sameSubject check_300e74380f35_34.subject = .yes ∧
      ∀ v ∈ check_300e74380f35_34.verbs, e.measure v check_300e74380f35_34.subject = .yes) ∧
    review check_300e74380f35_34 {e with outcome := f} = ((review check_300e74380f35_34 e).1, f check_300e74380f35_34.subject) :=
  ⟨recorded_iff check_300e74380f35_34 e, outcome_independent check_300e74380f35_34 e f⟩
example : tests check_300e74380f35_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十七条（节选）　完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，支持在中小投资者维权、知识产权保护、国际商事争端解决等专业领域建立多元化纠纷解决机构，为市场主体提供高效、便捷的纠纷解决途径。
地方行动与政策成效分开记录
-/
def check_f5a18c8da102_67 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，支持在中小投资者维权、知识产权保护、国际商事争端解决等专业领域建立多元化纠纷解决机构，为市场主体提供高效、便捷的纠纷解决途径"⟩
theorem rule_f5a18c8da102_67 (e : Evidence) (f : String → Fact) :
    ((review check_f5a18c8da102_67 e).1 = .recorded ↔
      check_f5a18c8da102_67.verbs ≠ [] ∧ e.scope check_f5a18c8da102_67.context = .yes ∧
      e.sameSubject check_f5a18c8da102_67.subject = .yes ∧
      ∀ v ∈ check_f5a18c8da102_67.verbs, e.measure v check_f5a18c8da102_67.subject = .yes) ∧
    review check_f5a18c8da102_67 {e with outcome := f} = ((review check_f5a18c8da102_67 e).1, f check_f5a18c8da102_67.subject) :=
  ⟨recorded_iff check_f5a18c8da102_67 e, outcome_independent check_f5a18c8da102_67 e f⟩
example : tests check_f5a18c8da102_67 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第十九条（节选）　加强金融监管，防范和化解金融风险，维护金融稳定和安全。
地方行动与政策成效分开记录
-/
def check_6021afe05ab6_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "金融监管，防范和化解金融风险，维护金融稳定和安全"⟩
theorem rule_6021afe05ab6_19 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_19 e).1 = .recorded ↔
      check_6021afe05ab6_19.verbs ≠ [] ∧ e.scope check_6021afe05ab6_19.context = .yes ∧
      e.sameSubject check_6021afe05ab6_19.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_19.verbs, e.measure v check_6021afe05ab6_19.subject = .yes) ∧
    review check_6021afe05ab6_19 {e with outcome := f} = ((review check_6021afe05ab6_19 e).1, f check_6021afe05ab6_19.subject) :=
  ⟨recorded_iff check_6021afe05ab6_19 e, outcome_independent check_6021afe05ab6_19 e f⟩
example : tests check_6021afe05ab6_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第二十七条（节选）　加强公用事业建设，完善公用事业服务和监管，保障企业水、电、气等公平供应。
地方行动与政策成效分开记录
-/
def check_6021afe05ab6_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "公用事业建设，完善公用事业服务和监管，保障企业水、电、气等公平供应"⟩
theorem rule_6021afe05ab6_27 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_27 e).1 = .recorded ↔
      check_6021afe05ab6_27.verbs ≠ [] ∧ e.scope check_6021afe05ab6_27.context = .yes ∧
      e.sameSubject check_6021afe05ab6_27.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_27.verbs, e.measure v check_6021afe05ab6_27.subject = .yes) ∧
    review check_6021afe05ab6_27 {e with outcome := f} = ((review check_6021afe05ab6_27 e).1, f check_6021afe05ab6_27.subject) :=
  ⟨recorded_iff check_6021afe05ab6_27 e, outcome_independent check_6021afe05ab6_27 e f⟩
example : tests check_6021afe05ab6_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十五条（节选）　加强城市规划、建设和管理，改善教育、医疗、交通、安全和配套条件，营造以人为本的宜居生活环境。
地方行动与政策成效分开记录
-/
def check_6021afe05ab6_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "城市规划、建设和管理，改善教育、医疗、交通、安全和配套条件，营造以人为本的宜居生活环境"⟩
theorem rule_6021afe05ab6_35 (e : Evidence) (f : String → Fact) :
    ((review check_6021afe05ab6_35 e).1 = .recorded ↔
      check_6021afe05ab6_35.verbs ≠ [] ∧ e.scope check_6021afe05ab6_35.context = .yes ∧
      e.sameSubject check_6021afe05ab6_35.subject = .yes ∧
      ∀ v ∈ check_6021afe05ab6_35.verbs, e.measure v check_6021afe05ab6_35.subject = .yes) ∧
    review check_6021afe05ab6_35 {e with outcome := f} = ((review check_6021afe05ab6_35 e).1, f check_6021afe05ab6_35.subject) :=
  ⟨recorded_iff check_6021afe05ab6_35 e, outcome_independent check_6021afe05ab6_35 e f⟩
example : tests check_6021afe05ab6_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十一条（节选）　积极推动农村土地适度集中规模经营，实施整村整乡集中连片开展农田宜机化改造。
地方行动与政策成效分开记录
-/
def check_546193f402a3_11 : Rule :=
  ⟨"积极", ["推动"], "农村土地适度集中规模经营，实施整村整乡集中连片开展农田宜机化改造"⟩
theorem rule_546193f402a3_11 (e : Evidence) (f : String → Fact) :
    ((review check_546193f402a3_11 e).1 = .recorded ↔
      check_546193f402a3_11.verbs ≠ [] ∧ e.scope check_546193f402a3_11.context = .yes ∧
      e.sameSubject check_546193f402a3_11.subject = .yes ∧
      ∀ v ∈ check_546193f402a3_11.verbs, e.measure v check_546193f402a3_11.subject = .yes) ∧
    review check_546193f402a3_11 {e with outcome := f} = ((review check_546193f402a3_11 e).1, f check_546193f402a3_11.subject) :=
  ⟨recorded_iff check_546193f402a3_11 e, outcome_independent check_546193f402a3_11 e f⟩
example : tests check_546193f402a3_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十二条（节选）　推进农田宜机化改造与农村人居环境整治、脱贫攻坚工作相结合，持续发展壮大村级集体经济。
地方行动与政策成效分开记录
-/
def check_546193f402a3_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "农田宜机化改造与农村人居环境整治、脱贫攻坚工作相结合，持续发展壮大村级集体经济"⟩
theorem rule_546193f402a3_12 (e : Evidence) (f : String → Fact) :
    ((review check_546193f402a3_12 e).1 = .recorded ↔
      check_546193f402a3_12.verbs ≠ [] ∧ e.scope check_546193f402a3_12.context = .yes ∧
      e.sameSubject check_546193f402a3_12.subject = .yes ∧
      ∀ v ∈ check_546193f402a3_12.verbs, e.measure v check_546193f402a3_12.subject = .yes) ∧
    review check_546193f402a3_12 {e with outcome := f} = ((review check_546193f402a3_12 e).1, f check_546193f402a3_12.subject) :=
  ⟨recorded_iff check_546193f402a3_12 e, outcome_independent check_546193f402a3_12 e f⟩
example : tests check_546193f402a3_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十四条（节选）　鼓励台湾同胞投资者按照有关规定参与中药材种植养殖、中医药产品加工生产等中医药产业，促进中医药事业发展。
地方行动与政策成效分开记录
-/
def check_da46986c004a_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "台湾同胞投资者按照有关规定参与中药材种植养殖、中医药产品加工生产等中医药产业，促进中医药事业发展"⟩
theorem rule_da46986c004a_14 (e : Evidence) (f : String → Fact) :
    ((review check_da46986c004a_14 e).1 = .recorded ↔
      check_da46986c004a_14.verbs ≠ [] ∧ e.scope check_da46986c004a_14.context = .yes ∧
      e.sameSubject check_da46986c004a_14.subject = .yes ∧
      ∀ v ∈ check_da46986c004a_14.verbs, e.measure v check_da46986c004a_14.subject = .yes) ∧
    review check_da46986c004a_14 {e with outcome := f} = ((review check_da46986c004a_14 e).1, f check_da46986c004a_14.subject) :=
  ⟨recorded_iff check_da46986c004a_14 e, outcome_independent check_da46986c004a_14 e f⟩
example : tests check_da46986c004a_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五十八条（节选）　建立健全规范性文件备案审查考评机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设考评的内容。
地方行动与政策成效分开记录
-/
def check_db50c4654fe3_58 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "规范性文件备案审查考评机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设考评的内容"⟩
theorem rule_db50c4654fe3_58 (e : Evidence) (f : String → Fact) :
    ((review check_db50c4654fe3_58 e).1 = .recorded ↔
      check_db50c4654fe3_58.verbs ≠ [] ∧ e.scope check_db50c4654fe3_58.context = .yes ∧
      e.sameSubject check_db50c4654fe3_58.subject = .yes ∧
      ∀ v ∈ check_db50c4654fe3_58.verbs, e.measure v check_db50c4654fe3_58.subject = .yes) ∧
    review check_db50c4654fe3_58 {e with outcome := f} = ((review check_db50c4654fe3_58 e).1, f check_db50c4654fe3_58.subject) :=
  ⟨recorded_iff check_db50c4654fe3_58 e, outcome_independent check_db50c4654fe3_58 e f⟩
example : tests check_db50c4654fe3_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第十条（节选）　本市推进文化强市建设，加强巴渝文化、三峡文化、抗战文化、革命文化、统战文化、移民文化等的传承、研究和转化，大力弘扬红岩精神，厚植重庆城市精神，以文化人、以文育人、以文培元，启迪思想、陶冶情操、温润心灵，为文化强国建设贡献重庆智慧。
地方行动与政策成效分开记录
-/
def check_c7dc6621b01a_10 : Rule :=
  ⟨"本市", ["推进"], "文化强市建设，加强巴渝文化、三峡文化、抗战文化、革命文化、统战文化、移民文化等的传承、研究和转化，大力弘扬红岩精神，厚植重庆城市精神，以文化人、以文育人、以文培元，启迪思想、陶冶情操、温润心灵，为文化强国建设贡献重庆智慧"⟩
theorem rule_c7dc6621b01a_10 (e : Evidence) (f : String → Fact) :
    ((review check_c7dc6621b01a_10 e).1 = .recorded ↔
      check_c7dc6621b01a_10.verbs ≠ [] ∧ e.scope check_c7dc6621b01a_10.context = .yes ∧
      e.sameSubject check_c7dc6621b01a_10.subject = .yes ∧
      ∀ v ∈ check_c7dc6621b01a_10.verbs, e.measure v check_c7dc6621b01a_10.subject = .yes) ∧
    review check_c7dc6621b01a_10 {e with outcome := f} = ((review check_c7dc6621b01a_10 e).1, f check_c7dc6621b01a_10.subject) :=
  ⟨recorded_iff check_c7dc6621b01a_10 e, outcome_independent check_c7dc6621b01a_10 e f⟩
example : tests check_c7dc6621b01a_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第四十条（节选）　本市加快金融法律服务体系建设，完善一站式、多元化、全流程、全覆盖的金融纠纷化解机制，依法查处恶意逃废债务、金融欺诈、非法集资等违法活动，保护金融债权人、金融消费者合法权益，建设法治透明高效的金融生态体系。
地方行动与政策成效分开记录
-/
def check_c676c9272f7e_40 : Rule :=
  ⟨"本市", ["加快"], "金融法律服务体系建设，完善一站式、多元化、全流程、全覆盖的金融纠纷化解机制，依法查处恶意逃废债务、金融欺诈、非法集资等违法活动，保护金融债权人、金融消费者合法权益，建设法治透明高效的金融生态体系"⟩
theorem rule_c676c9272f7e_40 (e : Evidence) (f : String → Fact) :
    ((review check_c676c9272f7e_40 e).1 = .recorded ↔
      check_c676c9272f7e_40.verbs ≠ [] ∧ e.scope check_c676c9272f7e_40.context = .yes ∧
      e.sameSubject check_c676c9272f7e_40.subject = .yes ∧
      ∀ v ∈ check_c676c9272f7e_40.verbs, e.measure v check_c676c9272f7e_40.subject = .yes) ∧
    review check_c676c9272f7e_40 {e with outcome := f} = ((review check_c676c9272f7e_40 e).1, f check_c676c9272f7e_40.subject) :=
  ⟨recorded_iff check_c676c9272f7e_40 e, outcome_independent check_c676c9272f7e_40 e f⟩
example : tests check_c676c9272f7e_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十七条（节选）　本市设立基层法律服务工作者协会。
地方行动与政策成效分开记录
-/
def check_6ddbca4bca15_37 : Rule :=
  ⟨"本市", ["设立"], "基层法律服务工作者协会"⟩
theorem rule_6ddbca4bca15_37 (e : Evidence) (f : String → Fact) :
    ((review check_6ddbca4bca15_37 e).1 = .recorded ↔
      check_6ddbca4bca15_37.verbs ≠ [] ∧ e.scope check_6ddbca4bca15_37.context = .yes ∧
      e.sameSubject check_6ddbca4bca15_37.subject = .yes ∧
      ∀ v ∈ check_6ddbca4bca15_37.verbs, e.measure v check_6ddbca4bca15_37.subject = .yes) ∧
    review check_6ddbca4bca15_37 {e with outcome := f} = ((review check_6ddbca4bca15_37 e).1, f check_6ddbca4bca15_37.subject) :=
  ⟨recorded_iff check_6ddbca4bca15_37 e, outcome_independent check_6ddbca4bca15_37 e f⟩
example : tests check_6ddbca4bca15_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十四条（节选）　推行母乳喂养，提高婴儿的母乳喂养率。
地方行动与政策成效分开记录
-/
def check_e957d3c4857e_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "母乳喂养，提高婴儿的母乳喂养率"⟩
theorem rule_e957d3c4857e_24 (e : Evidence) (f : String → Fact) :
    ((review check_e957d3c4857e_24 e).1 = .recorded ↔
      check_e957d3c4857e_24.verbs ≠ [] ∧ e.scope check_e957d3c4857e_24.context = .yes ∧
      e.sameSubject check_e957d3c4857e_24.subject = .yes ∧
      ∀ v ∈ check_e957d3c4857e_24.verbs, e.measure v check_e957d3c4857e_24.subject = .yes) ∧
    review check_e957d3c4857e_24 {e with outcome := f} = ((review check_e957d3c4857e_24 e).1, f check_e957d3c4857e_24.subject) :=
  ⟨recorded_iff check_e957d3c4857e_24 e, outcome_independent check_e957d3c4857e_24 e f⟩
example : tests check_e957d3c4857e_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十二条（节选）　积极培育有利于促进创业工作的相关社会组织，为劳动者自主创业提供信息、交流、培训等服务。
地方行动与政策成效分开记录
-/
def check_e3ea40d64a96_22 : Rule :=
  ⟨"积极", ["培育"], "有利于促进创业工作的相关社会组织，为劳动者自主创业提供信息、交流、培训等服务"⟩
theorem rule_e3ea40d64a96_22 (e : Evidence) (f : String → Fact) :
    ((review check_e3ea40d64a96_22 e).1 = .recorded ↔
      check_e3ea40d64a96_22.verbs ≠ [] ∧ e.scope check_e3ea40d64a96_22.context = .yes ∧
      e.sameSubject check_e3ea40d64a96_22.subject = .yes ∧
      ∀ v ∈ check_e3ea40d64a96_22.verbs, e.measure v check_e3ea40d64a96_22.subject = .yes) ∧
    review check_e3ea40d64a96_22 {e with outcome := f} = ((review check_e3ea40d64a96_22 e).1, f check_e3ea40d64a96_22.subject) :=
  ⟨recorded_iff check_e3ea40d64a96_22 e, outcome_independent check_e3ea40d64a96_22 e f⟩
example : tests check_e3ea40d64a96_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十三条（节选）　支持跨区域合作平台制定统一的基本公共服务项目清单，推动就业、医疗、养老、住房等领域政策协同，探索实行不受行政区划和户籍身份限制的公共服务政策。
地方行动与政策成效分开记录
-/
def check_319d75fe0530_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "跨区域合作平台制定统一的基本公共服务项目清单，推动就业、医疗、养老、住房等领域政策协同，探索实行不受行政区划和户籍身份限制的公共服务政策"⟩
theorem rule_319d75fe0530_43 (e : Evidence) (f : String → Fact) :
    ((review check_319d75fe0530_43 e).1 = .recorded ↔
      check_319d75fe0530_43.verbs ≠ [] ∧ e.scope check_319d75fe0530_43.context = .yes ∧
      e.sameSubject check_319d75fe0530_43.subject = .yes ∧
      ∀ v ∈ check_319d75fe0530_43.verbs, e.measure v check_319d75fe0530_43.subject = .yes) ∧
    review check_319d75fe0530_43 {e with outcome := f} = ((review check_319d75fe0530_43 e).1, f check_319d75fe0530_43.subject) :=
  ⟨recorded_iff check_319d75fe0530_43 e, outcome_independent check_319d75fe0530_43 e f⟩
example : tests check_319d75fe0530_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第二十二条（节选）　本市促进实体经济与数字经济深度融合，推动农业、工业、服务业等产业智能化、绿色化、融合化发展，支持以“产业大脑＋未来工厂”等模式，推动政府侧、社会侧、产业侧、企业侧协同联动，促进产业链、创新链、资金链、人才链深度融合，提升产业发展质量和效益。
地方行动与政策成效分开记录
-/
def check_99ba332f51f2_22 : Rule :=
  ⟨"本市", ["促进"], "实体经济与数字经济深度融合，推动农业、工业、服务业等产业智能化、绿色化、融合化发展，支持以“产业大脑＋未来工厂”等模式，推动政府侧、社会侧、产业侧、企业侧协同联动，促进产业链、创新链、资金链、人才链深度融合，提升产业发展质量和效益"⟩
theorem rule_99ba332f51f2_22 (e : Evidence) (f : String → Fact) :
    ((review check_99ba332f51f2_22 e).1 = .recorded ↔
      check_99ba332f51f2_22.verbs ≠ [] ∧ e.scope check_99ba332f51f2_22.context = .yes ∧
      e.sameSubject check_99ba332f51f2_22.subject = .yes ∧
      ∀ v ∈ check_99ba332f51f2_22.verbs, e.measure v check_99ba332f51f2_22.subject = .yes) ∧
    review check_99ba332f51f2_22 {e with outcome := f} = ((review check_99ba332f51f2_22 e).1, f check_99ba332f51f2_22.subject) :=
  ⟨recorded_iff check_99ba332f51f2_22 e, outcome_independent check_99ba332f51f2_22 e f⟩
example : tests check_99ba332f51f2_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第四十三条（节选）　开展涉及国家秘密的数据处理活动，适用《中华人民共和国保守国家秘密法》等法律、行政法规的规定。
地方行动与政策成效分开记录
-/
def check_6bd4072b5580_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "涉及国家秘密的数据处理活动，适用《中华人民共和国保守国家秘密法》等法律、行政法规的规定"⟩
theorem rule_6bd4072b5580_43 (e : Evidence) (f : String → Fact) :
    ((review check_6bd4072b5580_43 e).1 = .recorded ↔
      check_6bd4072b5580_43.verbs ≠ [] ∧ e.scope check_6bd4072b5580_43.context = .yes ∧
      e.sameSubject check_6bd4072b5580_43.subject = .yes ∧
      ∀ v ∈ check_6bd4072b5580_43.verbs, e.measure v check_6bd4072b5580_43.subject = .yes) ∧
    review check_6bd4072b5580_43 {e with outcome := f} = ((review check_6bd4072b5580_43 e).1, f check_6bd4072b5580_43.subject) :=
  ⟨recorded_iff check_6bd4072b5580_43 e, outcome_independent check_6bd4072b5580_43 e f⟩
example : tests check_6bd4072b5580_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十条（节选）　鼓励有条件的地区发展航空产业。
地方行动与政策成效分开记录
-/
def check_aeaff8dfa986_50 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "有条件的地区发展航空产业"⟩
theorem rule_aeaff8dfa986_50 (e : Evidence) (f : String → Fact) :
    ((review check_aeaff8dfa986_50 e).1 = .recorded ↔
      check_aeaff8dfa986_50.verbs ≠ [] ∧ e.scope check_aeaff8dfa986_50.context = .yes ∧
      e.sameSubject check_aeaff8dfa986_50.subject = .yes ∧
      ∀ v ∈ check_aeaff8dfa986_50.verbs, e.measure v check_aeaff8dfa986_50.subject = .yes) ∧
    review check_aeaff8dfa986_50 {e with outcome := f} = ((review check_aeaff8dfa986_50 e).1, f check_aeaff8dfa986_50.subject) :=
  ⟨recorded_iff check_aeaff8dfa986_50 e, outcome_independent check_aeaff8dfa986_50 e f⟩
example : tests check_aeaff8dfa986_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十八条（节选）　鼓励现有工业项目、化工项目分别搬入工业园区、化工园区。
地方行动与政策成效分开记录
-/
def check_a2ce1adef102_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "现有工业项目、化工项目分别搬入工业园区、化工园区"⟩
theorem rule_a2ce1adef102_28 (e : Evidence) (f : String → Fact) :
    ((review check_a2ce1adef102_28 e).1 = .recorded ↔
      check_a2ce1adef102_28.verbs ≠ [] ∧ e.scope check_a2ce1adef102_28.context = .yes ∧
      e.sameSubject check_a2ce1adef102_28.subject = .yes ∧
      ∀ v ∈ check_a2ce1adef102_28.verbs, e.measure v check_a2ce1adef102_28.subject = .yes) ∧
    review check_a2ce1adef102_28 {e with outcome := f} = ((review check_a2ce1adef102_28 e).1, f check_a2ce1adef102_28.subject) :=
  ⟨recorded_iff check_a2ce1adef102_28 e, outcome_independent check_a2ce1adef102_28 e f⟩
example : tests check_a2ce1adef102_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第六条（节选）　市、区县（自治县）矛盾纠纷多元化解工作领导机构建立健全矛盾纠纷多元化解平台，统筹调解、公证、仲裁、诉讼、行政裁决、行政复议、信访、法律援助、社会救助、司法救助、心理服务等资源，完善综合调处机制，推动矛盾纠纷一站式化解。
地方行动与政策成效分开记录
-/
def check_1200e13e8daf_6 : Rule :=
  ⟨"市、区县（自治县）矛盾纠纷多元化解工作领导机构", ["建立健全"], "矛盾纠纷多元化解平台，统筹调解、公证、仲裁、诉讼、行政裁决、行政复议、信访、法律援助、社会救助、司法救助、心理服务等资源，完善综合调处机制，推动矛盾纠纷一站式化解"⟩
theorem rule_1200e13e8daf_6 (e : Evidence) (f : String → Fact) :
    ((review check_1200e13e8daf_6 e).1 = .recorded ↔
      check_1200e13e8daf_6.verbs ≠ [] ∧ e.scope check_1200e13e8daf_6.context = .yes ∧
      e.sameSubject check_1200e13e8daf_6.subject = .yes ∧
      ∀ v ∈ check_1200e13e8daf_6.verbs, e.measure v check_1200e13e8daf_6.subject = .yes) ∧
    review check_1200e13e8daf_6 {e with outcome := f} = ((review check_1200e13e8daf_6 e).1, f check_1200e13e8daf_6.subject) :=
  ⟨recorded_iff check_1200e13e8daf_6 e, outcome_independent check_1200e13e8daf_6 e f⟩
example : tests check_1200e13e8daf_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第八条（节选）　本市加强政务诚信建设，发挥各级人民政府和公职人员在社会信用体系建设中的关键、示范作用，建立政务诚信监测治理体系和政府失信责任追究制度。
地方行动与政策成效分开记录
-/
def check_380fb232551f_8 : Rule :=
  ⟨"本市", ["加强"], "政务诚信建设，发挥各级人民政府和公职人员在社会信用体系建设中的关键、示范作用，建立政务诚信监测治理体系和政府失信责任追究制度"⟩
theorem rule_380fb232551f_8 (e : Evidence) (f : String → Fact) :
    ((review check_380fb232551f_8 e).1 = .recorded ↔
      check_380fb232551f_8.verbs ≠ [] ∧ e.scope check_380fb232551f_8.context = .yes ∧
      e.sameSubject check_380fb232551f_8.subject = .yes ∧
      ∀ v ∈ check_380fb232551f_8.verbs, e.measure v check_380fb232551f_8.subject = .yes) ∧
    review check_380fb232551f_8 {e with outcome := f} = ((review check_380fb232551f_8 e).1, f check_380fb232551f_8.subject) :=
  ⟨recorded_iff check_380fb232551f_8 e, outcome_independent check_380fb232551f_8 e f⟩
example : tests check_380fb232551f_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十六条（节选）　本市鼓励信用主体在“信用中国（重庆）”网站或者其他渠道上自愿注册、提供资质证照、市场经营、合同履约、社会公益等信用信息，对信息合法性、真实性、完整性公开作出信用承诺，并授权网站对相关信息进行整合、共享与应用。
地方行动与政策成效分开记录
-/
def check_380fb232551f_26 : Rule :=
  ⟨"本市", ["鼓励"], "信用主体在“信用中国（重庆）”网站或者其他渠道上自愿注册、提供资质证照、市场经营、合同履约、社会公益等信用信息，对信息合法性、真实性、完整性公开作出信用承诺，并授权网站对相关信息进行整合、共享与应用"⟩
theorem rule_380fb232551f_26 (e : Evidence) (f : String → Fact) :
    ((review check_380fb232551f_26 e).1 = .recorded ↔
      check_380fb232551f_26.verbs ≠ [] ∧ e.scope check_380fb232551f_26.context = .yes ∧
      e.sameSubject check_380fb232551f_26.subject = .yes ∧
      ∀ v ∈ check_380fb232551f_26.verbs, e.measure v check_380fb232551f_26.subject = .yes) ∧
    review check_380fb232551f_26 {e with outcome := f} = ((review check_380fb232551f_26 e).1, f check_380fb232551f_26.subject) :=
  ⟨recorded_iff check_380fb232551f_26 e, outcome_independent check_380fb232551f_26 e f⟩
example : tests check_380fb232551f_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第十条（节选）　支持种业企业与高等学校、科研机构及其他组织开展产学研、育繁推等合作，推动本市区域性、特色性种业创新。
地方行动与政策成效分开记录
-/
def check_a6e075c21a58_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "种业企业与高等学校、科研机构及其他组织开展产学研、育繁推等合作，推动本市区域性、特色性种业创新"⟩
theorem rule_a6e075c21a58_10 (e : Evidence) (f : String → Fact) :
    ((review check_a6e075c21a58_10 e).1 = .recorded ↔
      check_a6e075c21a58_10.verbs ≠ [] ∧ e.scope check_a6e075c21a58_10.context = .yes ∧
      e.sameSubject check_a6e075c21a58_10.subject = .yes ∧
      ∀ v ∈ check_a6e075c21a58_10.verbs, e.measure v check_a6e075c21a58_10.subject = .yes) ∧
    review check_a6e075c21a58_10 {e with outcome := f} = ((review check_a6e075c21a58_10 e).1, f check_a6e075c21a58_10.subject) :=
  ⟨recorded_iff check_a6e075c21a58_10 e, outcome_independent check_a6e075c21a58_10 e f⟩
example : tests check_a6e075c21a58_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十九条（节选）　市人民政府设立科普工作奖，对在科普工作中做出突出贡献的组织和个人给予表彰和奖励。
地方行动与政策成效分开记录
-/
def check_2d5068a3b091_29 : Rule :=
  ⟨"市人民政府", ["设立"], "科普工作奖，对在科普工作中做出突出贡献的组织和个人给予表彰和奖励"⟩
theorem rule_2d5068a3b091_29 (e : Evidence) (f : String → Fact) :
    ((review check_2d5068a3b091_29 e).1 = .recorded ↔
      check_2d5068a3b091_29.verbs ≠ [] ∧ e.scope check_2d5068a3b091_29.context = .yes ∧
      e.sameSubject check_2d5068a3b091_29.subject = .yes ∧
      ∀ v ∈ check_2d5068a3b091_29.verbs, e.measure v check_2d5068a3b091_29.subject = .yes) ∧
    review check_2d5068a3b091_29 {e with outcome := f} = ((review check_2d5068a3b091_29 e).1, f check_2d5068a3b091_29.subject) :=
  ⟨recorded_iff check_2d5068a3b091_29 e, outcome_independent check_2d5068a3b091_29 e f⟩
example : tests check_2d5068a3b091_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第十三条（节选）　鼓励和引导农业科技服务机构、科技特派员和农村群众性科学技术组织开展农业科技服务，发展各类农业创新创业平台，推进产业融合。
同一事项的两项地方行动记录
-/
def check_5d8cb914bc4c_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "农业科技服务机构、科技特派员和农村群众性科学技术组织开展农业科技服务，发展各类农业创新创业平台，推进产业融合"⟩
theorem rule_5d8cb914bc4c_13 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_13 e).1 = .recorded ↔
      check_5d8cb914bc4c_13.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_13.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_13.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_13.verbs, e.measure v check_5d8cb914bc4c_13.subject = .yes) ∧
    review check_5d8cb914bc4c_13 {e with outcome := f} = ((review check_5d8cb914bc4c_13 e).1, f check_5d8cb914bc4c_13.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_13 e, outcome_independent check_5d8cb914bc4c_13 e f⟩
example : tests check_5d8cb914bc4c_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第三十四条（节选）　本市实施积极、开放的科技创新人才政策，完善人才管理制度，优化人才服务体系，全方位培养、引进、用好人才；
地方行动与政策成效分开记录
-/
def check_5d8cb914bc4c_34 : Rule :=
  ⟨"本市", ["实施"], "积极、开放的科技创新人才政策，完善人才管理制度，优化人才服务体系，全方位培养、引进、用好人才"⟩
theorem rule_5d8cb914bc4c_34 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_34 e).1 = .recorded ↔
      check_5d8cb914bc4c_34.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_34.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_34.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_34.verbs, e.measure v check_5d8cb914bc4c_34.subject = .yes) ∧
    review check_5d8cb914bc4c_34 {e with outcome := f} = ((review check_5d8cb914bc4c_34 e).1, f check_5d8cb914bc4c_34.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_34 e, outcome_independent check_5d8cb914bc4c_34 e f⟩
example : tests check_5d8cb914bc4c_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十二条（节选）　本市优化科技创新空间布局，建设西部（重庆）科学城、两江协同创新区等科技创新承载区，引领高新技术产业开发区、经济技术开发区、工业园区等各类园区提质发展，推动“一区两群”协同创新。
地方行动与政策成效分开记录
-/
def check_5d8cb914bc4c_42 : Rule :=
  ⟨"本市", ["优化"], "科技创新空间布局，建设西部（重庆）科学城、两江协同创新区等科技创新承载区，引领高新技术产业开发区、经济技术开发区、工业园区等各类园区提质发展，推动“一区两群”协同创新"⟩
theorem rule_5d8cb914bc4c_42 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_42 e).1 = .recorded ↔
      check_5d8cb914bc4c_42.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_42.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_42.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_42.verbs, e.measure v check_5d8cb914bc4c_42.subject = .yes) ∧
    review check_5d8cb914bc4c_42 {e with outcome := f} = ((review check_5d8cb914bc4c_42 e).1, f check_5d8cb914bc4c_42.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_42 e, outcome_independent check_5d8cb914bc4c_42 e f⟩
example : tests check_5d8cb914bc4c_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十四条（节选）　支持西部（重庆）科学城加强关键核心技术领域攻关，强化新一代信息技术、先进制造、大健康、高技术服务等新兴产业集群建设，支撑构建现代产业体系。
地方行动与政策成效分开记录
-/
def check_5d8cb914bc4c_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "西部（重庆）科学城加强关键核心技术领域攻关，强化新一代信息技术、先进制造、大健康、高技术服务等新兴产业集群建设，支撑构建现代产业体系"⟩
theorem rule_5d8cb914bc4c_44 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_44 e).1 = .recorded ↔
      check_5d8cb914bc4c_44.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_44.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_44.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_44.verbs, e.measure v check_5d8cb914bc4c_44.subject = .yes) ∧
    review check_5d8cb914bc4c_44 {e with outcome := f} = ((review check_5d8cb914bc4c_44 e).1, f check_5d8cb914bc4c_44.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_44 e, outcome_independent check_5d8cb914bc4c_44 e f⟩
example : tests check_5d8cb914bc4c_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十六条（节选）　支持国际科技组织、跨国企业研发中心和国际知名高等学校、科学技术研究开发机构、科技服务机构在本市落户或者设立分支机构。
地方行动与政策成效分开记录
-/
def check_5d8cb914bc4c_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "国际科技组织、跨国企业研发中心和国际知名高等学校、科学技术研究开发机构、科技服务机构在本市落户或者设立分支机构"⟩
theorem rule_5d8cb914bc4c_46 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_46 e).1 = .recorded ↔
      check_5d8cb914bc4c_46.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_46.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_46.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_46.verbs, e.measure v check_5d8cb914bc4c_46.subject = .yes) ∧
    review check_5d8cb914bc4c_46 {e with outcome := f} = ((review check_5d8cb914bc4c_46 e).1, f check_5d8cb914bc4c_46.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_46 e, outcome_independent check_5d8cb914bc4c_46 e f⟩
example : tests check_5d8cb914bc4c_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第四十九条（节选）　本市加强成渝地区协同创新，建立财政性资金协同投入、人才专家互认互通、技术交易市场互联互通等协同创新机制，共建创业孵化、科技金融、成果转化平台，联合开展技术攻关，共同争取科技创新重大项目，推进成渝地区双城经济圈建设。
地方行动与政策成效分开记录
-/
def check_5d8cb914bc4c_49 : Rule :=
  ⟨"本市", ["加强"], "成渝地区协同创新，建立财政性资金协同投入、人才专家互认互通、技术交易市场互联互通等协同创新机制，共建创业孵化、科技金融、成果转化平台，联合开展技术攻关，共同争取科技创新重大项目，推进成渝地区双城经济圈建设"⟩
theorem rule_5d8cb914bc4c_49 (e : Evidence) (f : String → Fact) :
    ((review check_5d8cb914bc4c_49 e).1 = .recorded ↔
      check_5d8cb914bc4c_49.verbs ≠ [] ∧ e.scope check_5d8cb914bc4c_49.context = .yes ∧
      e.sameSubject check_5d8cb914bc4c_49.subject = .yes ∧
      ∀ v ∈ check_5d8cb914bc4c_49.verbs, e.measure v check_5d8cb914bc4c_49.subject = .yes) ∧
    review check_5d8cb914bc4c_49 {e with outcome := f} = ((review check_5d8cb914bc4c_49 e).1, f check_5d8cb914bc4c_49.subject) :=
  ⟨recorded_iff check_5d8cb914bc4c_49 e, outcome_independent check_5d8cb914bc4c_49 e f⟩
example : tests check_5d8cb914bc4c_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十二条（节选）　本市推进突发事件应对数字化应用建设和使用，健全感知预警、决策处置、监督评价、复盘改进等工作体系，加强互联网、云计算、大数据、人工智能等现代技术手段在突发事件应对工作中的应用。
地方行动与政策成效分开记录
-/
def check_423c1931157d_12 : Rule :=
  ⟨"本市", ["推进"], "突发事件应对数字化应用建设和使用，健全感知预警、决策处置、监督评价、复盘改进等工作体系，加强互联网、云计算、大数据、人工智能等现代技术手段在突发事件应对工作中的应用"⟩
theorem rule_423c1931157d_12 (e : Evidence) (f : String → Fact) :
    ((review check_423c1931157d_12 e).1 = .recorded ↔
      check_423c1931157d_12.verbs ≠ [] ∧ e.scope check_423c1931157d_12.context = .yes ∧
      e.sameSubject check_423c1931157d_12.subject = .yes ∧
      ∀ v ∈ check_423c1931157d_12.verbs, e.measure v check_423c1931157d_12.subject = .yes) ∧
    review check_423c1931157d_12 {e with outcome := f} = ((review check_423c1931157d_12 e).1, f check_423c1931157d_12.subject) :=
  ⟨recorded_iff check_423c1931157d_12 e, outcome_independent check_423c1931157d_12 e f⟩
example : tests check_423c1931157d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第十四条（节选）　本市建立统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制和综合协调、分类管理、分级负责、属地管理为主的工作体系。
地方行动与政策成效分开记录
-/
def check_423c1931157d_14 : Rule :=
  ⟨"本市", ["建立"], "统一指挥、专常兼备、反应灵敏、上下联动的应急管理体制和综合协调、分类管理、分级负责、属地管理为主的工作体系"⟩
theorem rule_423c1931157d_14 (e : Evidence) (f : String → Fact) :
    ((review check_423c1931157d_14 e).1 = .recorded ↔
      check_423c1931157d_14.verbs ≠ [] ∧ e.scope check_423c1931157d_14.context = .yes ∧
      e.sameSubject check_423c1931157d_14.subject = .yes ∧
      ∀ v ∈ check_423c1931157d_14.verbs, e.measure v check_423c1931157d_14.subject = .yes) ∧
    review check_423c1931157d_14 {e with outcome := f} = ((review check_423c1931157d_14 e).1, f check_423c1931157d_14.subject) :=
  ⟨recorded_iff check_423c1931157d_14 e, outcome_independent check_423c1931157d_14 e f⟩
example : tests check_423c1931157d_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二十五条（节选）　本市建立健全突发事件风险评估机制，对可能发生的突发事件进行综合性评估，有针对性地采取有效防范措施，减少突发事件的发生，最大限度减轻突发事件的影响。
地方行动与政策成效分开记录
-/
def check_423c1931157d_25 : Rule :=
  ⟨"本市", ["建立健全"], "突发事件风险评估机制，对可能发生的突发事件进行综合性评估，有针对性地采取有效防范措施，减少突发事件的发生，最大限度减轻突发事件的影响"⟩
theorem rule_423c1931157d_25 (e : Evidence) (f : String → Fact) :
    ((review check_423c1931157d_25 e).1 = .recorded ↔
      check_423c1931157d_25.verbs ≠ [] ∧ e.scope check_423c1931157d_25.context = .yes ∧
      e.sameSubject check_423c1931157d_25.subject = .yes ∧
      ∀ v ∈ check_423c1931157d_25.verbs, e.measure v check_423c1931157d_25.subject = .yes) ∧
    review check_423c1931157d_25 {e with outcome := f} = ((review check_423c1931157d_25 e).1, f check_423c1931157d_25.subject) :=
  ⟨recorded_iff check_423c1931157d_25 e, outcome_independent check_423c1931157d_25 e f⟩
example : tests check_423c1931157d_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十四条（节选）　鼓励社会力量建立救助基金，对在突发事件应对工作中死亡人员的家属、伤残人员给予关怀。
地方行动与政策成效分开记录
-/
def check_423c1931157d_64 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "社会力量建立救助基金，对在突发事件应对工作中死亡人员的家属、伤残人员给予关怀"⟩
theorem rule_423c1931157d_64 (e : Evidence) (f : String → Fact) :
    ((review check_423c1931157d_64 e).1 = .recorded ↔
      check_423c1931157d_64.verbs ≠ [] ∧ e.scope check_423c1931157d_64.context = .yes ∧
      e.sameSubject check_423c1931157d_64.subject = .yes ∧
      ∀ v ∈ check_423c1931157d_64.verbs, e.measure v check_423c1931157d_64.subject = .yes) ∧
    review check_423c1931157d_64 {e with outcome := f} = ((review check_423c1931157d_64 e).1, f check_423c1931157d_64.subject) :=
  ⟨recorded_iff check_423c1931157d_64 e, outcome_independent check_423c1931157d_64 e f⟩
example : tests check_423c1931157d_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第四十六条（节选）　鼓励和支持开展精神卫生科学研究、成果转化、技术交流合作，鼓励人工智能、云计算等新技术在精神卫生领域的开发和应用。
同一事项的两项地方行动记录
-/
def check_a2c7177e9fd0_46 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "开展精神卫生科学研究、成果转化、技术交流合作，鼓励人工智能、云计算等新技术在精神卫生领域的开发和应用"⟩
theorem rule_a2c7177e9fd0_46 (e : Evidence) (f : String → Fact) :
    ((review check_a2c7177e9fd0_46 e).1 = .recorded ↔
      check_a2c7177e9fd0_46.verbs ≠ [] ∧ e.scope check_a2c7177e9fd0_46.context = .yes ∧
      e.sameSubject check_a2c7177e9fd0_46.subject = .yes ∧
      ∀ v ∈ check_a2c7177e9fd0_46.verbs, e.measure v check_a2c7177e9fd0_46.subject = .yes) ∧
    review check_a2c7177e9fd0_46 {e with outcome := f} = ((review check_a2c7177e9fd0_46 e).1, f check_a2c7177e9fd0_46.subject) :=
  ⟨recorded_iff check_a2c7177e9fd0_46 e, outcome_independent check_a2c7177e9fd0_46 e f⟩
example : tests check_a2c7177e9fd0_46 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十八条（节选）　本市加强成渝地区双城经济圈红色资源保护传承协作，协同推进川渝黔红色文化走廊建设，健全红色资源保护开发、红色资源理论研究、红色文艺作品创作等方面的合作机制，加强工作交流，联合打造红色资源传承弘扬知名品牌和红色旅游跨省精品路线，推动区域红色资源的协同保护和发展。
地方行动与政策成效分开记录
-/
def check_460a103c8bc2_18 : Rule :=
  ⟨"本市", ["加强"], "成渝地区双城经济圈红色资源保护传承协作，协同推进川渝黔红色文化走廊建设，健全红色资源保护开发、红色资源理论研究、红色文艺作品创作等方面的合作机制，加强工作交流，联合打造红色资源传承弘扬知名品牌和红色旅游跨省精品路线，推动区域红色资源的协同保护和发展"⟩
theorem rule_460a103c8bc2_18 (e : Evidence) (f : String → Fact) :
    ((review check_460a103c8bc2_18 e).1 = .recorded ↔
      check_460a103c8bc2_18.verbs ≠ [] ∧ e.scope check_460a103c8bc2_18.context = .yes ∧
      e.sameSubject check_460a103c8bc2_18.subject = .yes ∧
      ∀ v ∈ check_460a103c8bc2_18.verbs, e.measure v check_460a103c8bc2_18.subject = .yes) ∧
    review check_460a103c8bc2_18 {e with outcome := f} = ((review check_460a103c8bc2_18 e).1, f check_460a103c8bc2_18.subject) :=
  ⟨recorded_iff check_460a103c8bc2_18 e, outcome_independent check_460a103c8bc2_18 e f⟩
example : tests check_460a103c8bc2_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第二十九条（节选）　市、区县（自治县）人民政府设立独立的统计机构，依法管理、开展统计工作，实施统计调查。
地方行动与政策成效分开记录
-/
def check_842985b7e795_29 : Rule :=
  ⟨"市、区县（自治县）人民政府", ["设立"], "独立的统计机构，依法管理、开展统计工作，实施统计调查"⟩
theorem rule_842985b7e795_29 (e : Evidence) (f : String → Fact) :
    ((review check_842985b7e795_29 e).1 = .recorded ↔
      check_842985b7e795_29.verbs ≠ [] ∧ e.scope check_842985b7e795_29.context = .yes ∧
      e.sameSubject check_842985b7e795_29.subject = .yes ∧
      ∀ v ∈ check_842985b7e795_29.verbs, e.measure v check_842985b7e795_29.subject = .yes) ∧
    review check_842985b7e795_29 {e with outcome := f} = ((review check_842985b7e795_29 e).1, f check_842985b7e795_29.subject) :=
  ⟨recorded_iff check_842985b7e795_29 e, outcome_independent check_842985b7e795_29 e f⟩
example : tests check_842985b7e795_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第二十三条（节选）　鼓励使用一次性器材。
地方行动与政策成效分开记录
-/
def check_bf2be12d91e4_23 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "使用一次性器材"⟩
theorem rule_bf2be12d91e4_23 (e : Evidence) (f : String → Fact) :
    ((review check_bf2be12d91e4_23 e).1 = .recorded ↔
      check_bf2be12d91e4_23.verbs ≠ [] ∧ e.scope check_bf2be12d91e4_23.context = .yes ∧
      e.sameSubject check_bf2be12d91e4_23.subject = .yes ∧
      ∀ v ∈ check_bf2be12d91e4_23.verbs, e.measure v check_bf2be12d91e4_23.subject = .yes) ∧
    review check_bf2be12d91e4_23 {e with outcome := f} = ((review check_bf2be12d91e4_23 e).1, f check_bf2be12d91e4_23.subject) :=
  ⟨recorded_iff check_bf2be12d91e4_23 e, outcome_independent check_bf2be12d91e4_23 e f⟩
example : tests check_bf2be12d91e4_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十五条（节选）　支持科研机构、高等学校、医疗卫生机构开展艾滋病检测技术、防控策略的研究和成果转化。
地方行动与政策成效分开记录
-/
def check_bf2be12d91e4_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "科研机构、高等学校、医疗卫生机构开展艾滋病检测技术、防控策略的研究和成果转化"⟩
theorem rule_bf2be12d91e4_35 (e : Evidence) (f : String → Fact) :
    ((review check_bf2be12d91e4_35 e).1 = .recorded ↔
      check_bf2be12d91e4_35.verbs ≠ [] ∧ e.scope check_bf2be12d91e4_35.context = .yes ∧
      e.sameSubject check_bf2be12d91e4_35.subject = .yes ∧
      ∀ v ∈ check_bf2be12d91e4_35.verbs, e.measure v check_bf2be12d91e4_35.subject = .yes) ∧
    review check_bf2be12d91e4_35 {e with outcome := f} = ((review check_bf2be12d91e4_35 e).1, f check_bf2be12d91e4_35.subject) :=
  ⟨recorded_iff check_bf2be12d91e4_35 e, outcome_independent check_bf2be12d91e4_35 e f⟩
example : tests check_bf2be12d91e4_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四条（节选）　各有关部门实行防汛抗旱岗位责任制和责任追究制。
地方行动与政策成效分开记录
-/
def check_fc6ab9ce9327_4 : Rule :=
  ⟨"各有关部门", ["实行"], "防汛抗旱岗位责任制和责任追究制"⟩
theorem rule_fc6ab9ce9327_4 (e : Evidence) (f : String → Fact) :
    ((review check_fc6ab9ce9327_4 e).1 = .recorded ↔
      check_fc6ab9ce9327_4.verbs ≠ [] ∧ e.scope check_fc6ab9ce9327_4.context = .yes ∧
      e.sameSubject check_fc6ab9ce9327_4.subject = .yes ∧
      ∀ v ∈ check_fc6ab9ce9327_4.verbs, e.measure v check_fc6ab9ce9327_4.subject = .yes) ∧
    review check_fc6ab9ce9327_4 {e with outcome := f} = ((review check_fc6ab9ce9327_4 e).1, f check_fc6ab9ce9327_4.subject) :=
  ⟨recorded_iff check_fc6ab9ce9327_4 e, outcome_independent check_fc6ab9ce9327_4 e f⟩
example : tests check_fc6ab9ce9327_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十条（节选）　支持青年科技人员开展创新创业活动，以知识产权、技术成果等入股创办企业。
地方行动与政策成效分开记录
-/
def check_ea51b41c1ea1_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "青年科技人员开展创新创业活动，以知识产权、技术成果等入股创办企业"⟩
theorem rule_ea51b41c1ea1_20 (e : Evidence) (f : String → Fact) :
    ((review check_ea51b41c1ea1_20 e).1 = .recorded ↔
      check_ea51b41c1ea1_20.verbs ≠ [] ∧ e.scope check_ea51b41c1ea1_20.context = .yes ∧
      e.sameSubject check_ea51b41c1ea1_20.subject = .yes ∧
      ∀ v ∈ check_ea51b41c1ea1_20.verbs, e.measure v check_ea51b41c1ea1_20.subject = .yes) ∧
    review check_ea51b41c1ea1_20 {e with outcome := f} = ((review check_ea51b41c1ea1_20 e).1, f check_ea51b41c1ea1_20.subject) :=
  ⟨recorded_iff check_ea51b41c1ea1_20 e, outcome_independent check_ea51b41c1ea1_20 e f⟩
example : tests check_ea51b41c1ea1_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
