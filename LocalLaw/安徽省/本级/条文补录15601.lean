import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第六条（节选）　建立鼓励改革创新的容错纠错免责机制。
地方行动与政策成效分开记录
-/
def check_9698b9dfea35_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "鼓励改革创新的容错纠错免责机制"⟩
theorem rule_9698b9dfea35_6 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_6 e).1 = .recorded ↔
      check_9698b9dfea35_6.verbs ≠ [] ∧ e.scope check_9698b9dfea35_6.context = .yes ∧
      e.sameSubject check_9698b9dfea35_6.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_6.verbs, e.measure v check_9698b9dfea35_6.subject = .yes) ∧
    review check_9698b9dfea35_6 {e with outcome := f} = ((review check_9698b9dfea35_6 e).1, f check_9698b9dfea35_6.subject) :=
  ⟨recorded_iff check_9698b9dfea35_6 e, outcome_independent check_9698b9dfea35_6 e f⟩
example : tests check_9698b9dfea35_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十三条（节选）　深化长三角一体化开放合作，加快长三角国际贸易“单一窗口”建设，积极融入虹桥国际开放枢纽，共推长三角知识产权公共服务一体化。
地方行动与政策成效分开记录
-/
def check_9698b9dfea35_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "长三角一体化开放合作，加快长三角国际贸易“单一窗口”建设，积极融入虹桥国际开放枢纽，共推长三角知识产权公共服务一体化"⟩
theorem rule_9698b9dfea35_53 (e : Evidence) (f : String → Fact) :
    ((review check_9698b9dfea35_53 e).1 = .recorded ↔
      check_9698b9dfea35_53.verbs ≠ [] ∧ e.scope check_9698b9dfea35_53.context = .yes ∧
      e.sameSubject check_9698b9dfea35_53.subject = .yes ∧
      ∀ v ∈ check_9698b9dfea35_53.verbs, e.measure v check_9698b9dfea35_53.subject = .yes) ∧
    review check_9698b9dfea35_53 {e with outcome := f} = ((review check_9698b9dfea35_53 e).1, f check_9698b9dfea35_53.subject) :=
  ⟨recorded_iff check_9698b9dfea35_53 e, outcome_independent check_9698b9dfea35_53 e f⟩
example : tests check_9698b9dfea35_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第七条（节选）　支持量子科技创新和产业发展，加强量子科技领域国际合作，积极建设量子中心。
地方行动与政策成效分开记录
-/
def check_409956503a72_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "量子科技创新和产业发展，加强量子科技领域国际合作，积极建设量子中心"⟩
theorem rule_409956503a72_7 (e : Evidence) (f : String → Fact) :
    ((review check_409956503a72_7 e).1 = .recorded ↔
      check_409956503a72_7.verbs ≠ [] ∧ e.scope check_409956503a72_7.context = .yes ∧
      e.sameSubject check_409956503a72_7.subject = .yes ∧
      ∀ v ∈ check_409956503a72_7.verbs, e.measure v check_409956503a72_7.subject = .yes) ∧
    review check_409956503a72_7 {e with outcome := f} = ((review check_409956503a72_7 e).1, f check_409956503a72_7.subject) :=
  ⟨recorded_iff check_409956503a72_7 e, outcome_independent check_409956503a72_7 e f⟩
example : tests check_409956503a72_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十三条（节选）　健全国有企业技术创新经营业绩考核制度，将专利技术的创造和运用等技术创新成效纳入考核范围。
地方行动与政策成效分开记录
-/
def check_f5980266d9bc_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["健全"], "国有企业技术创新经营业绩考核制度，将专利技术的创造和运用等技术创新成效纳入考核范围"⟩
theorem rule_f5980266d9bc_13 (e : Evidence) (f : String → Fact) :
    ((review check_f5980266d9bc_13 e).1 = .recorded ↔
      check_f5980266d9bc_13.verbs ≠ [] ∧ e.scope check_f5980266d9bc_13.context = .yes ∧
      e.sameSubject check_f5980266d9bc_13.subject = .yes ∧
      ∀ v ∈ check_f5980266d9bc_13.verbs, e.measure v check_f5980266d9bc_13.subject = .yes) ∧
    review check_f5980266d9bc_13 {e with outcome := f} = ((review check_f5980266d9bc_13 e).1, f check_f5980266d9bc_13.subject) :=
  ⟨recorded_iff check_f5980266d9bc_13 e, outcome_independent check_f5980266d9bc_13 e f⟩
example : tests check_f5980266d9bc_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第七条（节选）　支持中医药科学研究和技术开发，鼓励中医药科学技术创新，推广应用中医药科学技术成果，保护中医药知识产权。
地方行动与政策成效分开记录
-/
def check_bf5cddcf6d71_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中医药科学研究和技术开发，鼓励中医药科学技术创新，推广应用中医药科学技术成果，保护中医药知识产权"⟩
theorem rule_bf5cddcf6d71_7 (e : Evidence) (f : String → Fact) :
    ((review check_bf5cddcf6d71_7 e).1 = .recorded ↔
      check_bf5cddcf6d71_7.verbs ≠ [] ∧ e.scope check_bf5cddcf6d71_7.context = .yes ∧
      e.sameSubject check_bf5cddcf6d71_7.subject = .yes ∧
      ∀ v ∈ check_bf5cddcf6d71_7.verbs, e.measure v check_bf5cddcf6d71_7.subject = .yes) ∧
    review check_bf5cddcf6d71_7 {e with outcome := f} = ((review check_bf5cddcf6d71_7 e).1, f check_bf5cddcf6d71_7.subject) :=
  ⟨recorded_iff check_bf5cddcf6d71_7 e, outcome_independent check_bf5cddcf6d71_7 e f⟩
example : tests check_bf5cddcf6d71_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第八条（节选）　鼓励和支持社会力量投资、捐赠、资助中医药事业，重视发挥中医药行业协会作用，支持中医药对外交流与合作。
同一事项的两项地方行动记录
-/
def check_bf5cddcf6d71_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会力量投资、捐赠、资助中医药事业，重视发挥中医药行业协会作用，支持中医药对外交流与合作"⟩
theorem rule_bf5cddcf6d71_8 (e : Evidence) (f : String → Fact) :
    ((review check_bf5cddcf6d71_8 e).1 = .recorded ↔
      check_bf5cddcf6d71_8.verbs ≠ [] ∧ e.scope check_bf5cddcf6d71_8.context = .yes ∧
      e.sameSubject check_bf5cddcf6d71_8.subject = .yes ∧
      ∀ v ∈ check_bf5cddcf6d71_8.verbs, e.measure v check_bf5cddcf6d71_8.subject = .yes) ∧
    review check_bf5cddcf6d71_8 {e with outcome := f} = ((review check_bf5cddcf6d71_8 e).1, f check_bf5cddcf6d71_8.subject) :=
  ⟨recorded_iff check_bf5cddcf6d71_8 e, outcome_independent check_bf5cddcf6d71_8 e f⟩
example : tests check_bf5cddcf6d71_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第十四条（节选）　支持社会力量举办中医医疗机构和其他各类中医药健康服务机构，鼓励公立中医医疗机构以品牌、技术、人才资源与社会力量合作举办多种所有制性质的中医药健康服务机构。
地方行动与政策成效分开记录
-/
def check_bf5cddcf6d71_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "社会力量举办中医医疗机构和其他各类中医药健康服务机构，鼓励公立中医医疗机构以品牌、技术、人才资源与社会力量合作举办多种所有制性质的中医药健康服务机构"⟩
theorem rule_bf5cddcf6d71_14 (e : Evidence) (f : String → Fact) :
    ((review check_bf5cddcf6d71_14 e).1 = .recorded ↔
      check_bf5cddcf6d71_14.verbs ≠ [] ∧ e.scope check_bf5cddcf6d71_14.context = .yes ∧
      e.sameSubject check_bf5cddcf6d71_14.subject = .yes ∧
      ∀ v ∈ check_bf5cddcf6d71_14.verbs, e.measure v check_bf5cddcf6d71_14.subject = .yes) ∧
    review check_bf5cddcf6d71_14 {e with outcome := f} = ((review check_bf5cddcf6d71_14 e).1, f check_bf5cddcf6d71_14.subject) :=
  ⟨recorded_iff check_bf5cddcf6d71_14 e, outcome_independent check_bf5cddcf6d71_14 e f⟩
example : tests check_bf5cddcf6d71_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十二条（节选）　加强中医药老字号等的保护，支持中药新药研发和中成药的二次开发，培育皖产中药品牌。
地方行动与政策成效分开记录
-/
def check_bf5cddcf6d71_32 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "中医药老字号等的保护，支持中药新药研发和中成药的二次开发，培育皖产中药品牌"⟩
theorem rule_bf5cddcf6d71_32 (e : Evidence) (f : String → Fact) :
    ((review check_bf5cddcf6d71_32 e).1 = .recorded ↔
      check_bf5cddcf6d71_32.verbs ≠ [] ∧ e.scope check_bf5cddcf6d71_32.context = .yes ∧
      e.sameSubject check_bf5cddcf6d71_32.subject = .yes ∧
      ∀ v ∈ check_bf5cddcf6d71_32.verbs, e.measure v check_bf5cddcf6d71_32.subject = .yes) ∧
    review check_bf5cddcf6d71_32 {e with outcome := f} = ((review check_bf5cddcf6d71_32 e).1, f check_bf5cddcf6d71_32.subject) :=
  ⟨recorded_iff check_bf5cddcf6d71_32 e, outcome_independent check_bf5cddcf6d71_32 e f⟩
example : tests check_bf5cddcf6d71_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十三条（节选）　支持中药材专业市场以及国际中药材交易中心、大数据中心建设，发展与完善中药材现代商贸相关的仓储物流、检验检测、电子商务、期货交易等配套服务。
地方行动与政策成效分开记录
-/
def check_bf5cddcf6d71_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "中药材专业市场以及国际中药材交易中心、大数据中心建设，发展与完善中药材现代商贸相关的仓储物流、检验检测、电子商务、期货交易等配套服务"⟩
theorem rule_bf5cddcf6d71_33 (e : Evidence) (f : String → Fact) :
    ((review check_bf5cddcf6d71_33 e).1 = .recorded ↔
      check_bf5cddcf6d71_33.verbs ≠ [] ∧ e.scope check_bf5cddcf6d71_33.context = .yes ∧
      e.sameSubject check_bf5cddcf6d71_33.subject = .yes ∧
      ∀ v ∈ check_bf5cddcf6d71_33.verbs, e.measure v check_bf5cddcf6d71_33.subject = .yes) ∧
    review check_bf5cddcf6d71_33 {e with outcome := f} = ((review check_bf5cddcf6d71_33 e).1, f check_bf5cddcf6d71_33.subject) :=
  ⟨recorded_iff check_bf5cddcf6d71_33 e, outcome_independent check_bf5cddcf6d71_33 e f⟩
example : tests check_bf5cddcf6d71_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第五十九条（节选）　鼓励依法设立中医药发展基金，支持发展中医药金融产品和商业健康保险。
地方行动与政策成效分开记录
-/
def check_bf5cddcf6d71_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "依法设立中医药发展基金，支持发展中医药金融产品和商业健康保险"⟩
theorem rule_bf5cddcf6d71_59 (e : Evidence) (f : String → Fact) :
    ((review check_bf5cddcf6d71_59 e).1 = .recorded ↔
      check_bf5cddcf6d71_59.verbs ≠ [] ∧ e.scope check_bf5cddcf6d71_59.context = .yes ∧
      e.sameSubject check_bf5cddcf6d71_59.subject = .yes ∧
      ∀ v ∈ check_bf5cddcf6d71_59.verbs, e.measure v check_bf5cddcf6d71_59.subject = .yes) ∧
    review check_bf5cddcf6d71_59 {e with outcome := f} = ((review check_bf5cddcf6d71_59 e).1, f check_bf5cddcf6d71_59.subject) :=
  ⟨recorded_iff check_bf5cddcf6d71_59 e, outcome_independent check_bf5cddcf6d71_59 e f⟩
example : tests check_bf5cddcf6d71_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十七条（节选）　建立常务委员会基层立法联系点制度。
地方行动与政策成效分开记录
-/
def check_f6f074ff7291_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "常务委员会基层立法联系点制度"⟩
theorem rule_f6f074ff7291_37 (e : Evidence) (f : String → Fact) :
    ((review check_f6f074ff7291_37 e).1 = .recorded ↔
      check_f6f074ff7291_37.verbs ≠ [] ∧ e.scope check_f6f074ff7291_37.context = .yes ∧
      e.sameSubject check_f6f074ff7291_37.subject = .yes ∧
      ∀ v ∈ check_f6f074ff7291_37.verbs, e.measure v check_f6f074ff7291_37.subject = .yes) ∧
    review check_f6f074ff7291_37 {e with outcome := f} = ((review check_f6f074ff7291_37 e).1, f check_f6f074ff7291_37.subject) :=
  ⟨recorded_iff check_f6f074ff7291_37 e, outcome_independent check_f6f074ff7291_37 e f⟩
example : tests check_f6f074ff7291_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第十七条（节选）　强化信息化建设成果运用，充分发挥安徽人大网站、安徽省人大代表履职服务平台和其他融媒体作用，做好网上征求意见工作。
地方行动与政策成效分开记录
-/
def check_b4219dd11694_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "信息化建设成果运用，充分发挥安徽人大网站、安徽省人大代表履职服务平台和其他融媒体作用，做好网上征求意见工作"⟩
theorem rule_b4219dd11694_17 (e : Evidence) (f : String → Fact) :
    ((review check_b4219dd11694_17 e).1 = .recorded ↔
      check_b4219dd11694_17.verbs ≠ [] ∧ e.scope check_b4219dd11694_17.context = .yes ∧
      e.sameSubject check_b4219dd11694_17.subject = .yes ∧
      ∀ v ∈ check_b4219dd11694_17.verbs, e.measure v check_b4219dd11694_17.subject = .yes) ∧
    review check_b4219dd11694_17 {e with outcome := f} = ((review check_b4219dd11694_17 e).1, f check_b4219dd11694_17.subject) :=
  ⟨recorded_iff check_b4219dd11694_17 e, outcome_independent check_b4219dd11694_17 e f⟩
example : tests check_b4219dd11694_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三条（节选）　省人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
地方行动与政策成效分开记录
-/
def check_718df954bca4_3 : Rule :=
  ⟨"省人民代表大会", ["坚持"], "以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督"⟩
theorem rule_718df954bca4_3 (e : Evidence) (f : String → Fact) :
    ((review check_718df954bca4_3 e).1 = .recorded ↔
      check_718df954bca4_3.verbs ≠ [] ∧ e.scope check_718df954bca4_3.context = .yes ∧
      e.sameSubject check_718df954bca4_3.subject = .yes ∧
      ∀ v ∈ check_718df954bca4_3.verbs, e.measure v check_718df954bca4_3.subject = .yes) ∧
    review check_718df954bca4_3 {e with outcome := f} = ((review check_718df954bca4_3 e).1, f check_718df954bca4_3.subject) :=
  ⟨recorded_iff check_718df954bca4_3 e, outcome_independent check_718df954bca4_3 e f⟩
example : tests check_718df954bca4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十二条（节选）　完善知识产权交易流转市场和区域性知识产权评估、登记、托管和流转体系，完善知识产权助推企业股权交易、质押融资模式。
地方行动与政策成效分开记录
-/
def check_7e7f5cd456b2_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "知识产权交易流转市场和区域性知识产权评估、登记、托管和流转体系，完善知识产权助推企业股权交易、质押融资模式"⟩
theorem rule_7e7f5cd456b2_42 (e : Evidence) (f : String → Fact) :
    ((review check_7e7f5cd456b2_42 e).1 = .recorded ↔
      check_7e7f5cd456b2_42.verbs ≠ [] ∧ e.scope check_7e7f5cd456b2_42.context = .yes ∧
      e.sameSubject check_7e7f5cd456b2_42.subject = .yes ∧
      ∀ v ∈ check_7e7f5cd456b2_42.verbs, e.measure v check_7e7f5cd456b2_42.subject = .yes) ∧
    review check_7e7f5cd456b2_42 {e with outcome := f} = ((review check_7e7f5cd456b2_42 e).1, f check_7e7f5cd456b2_42.subject) :=
  ⟨recorded_iff check_7e7f5cd456b2_42 e, outcome_independent check_7e7f5cd456b2_42 e f⟩
example : tests check_7e7f5cd456b2_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第四十条（节选）　支持茶叶企业与高等学校、科研机构加强合作，共同建立技术研究机构、公共科研平台、专家工作站等，协作攻关良种培育、高效栽培、绿色防治、灾害防控、机械采摘、机械制作、精深加工、保鲜贮存、品质提升等关键技术，促进茶产业关键技术、装备、产品的研发和科技成果转化。
地方行动与政策成效分开记录
-/
def check_0bfba7b0e29b_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "茶叶企业与高等学校、科研机构加强合作，共同建立技术研究机构、公共科研平台、专家工作站等，协作攻关良种培育、高效栽培、绿色防治、灾害防控、机械采摘、机械制作、精深加工、保鲜贮存、品质提升等关键技术，促进茶产业关键技术、装备、产品的研发和科技成果转化"⟩
theorem rule_0bfba7b0e29b_40 (e : Evidence) (f : String → Fact) :
    ((review check_0bfba7b0e29b_40 e).1 = .recorded ↔
      check_0bfba7b0e29b_40.verbs ≠ [] ∧ e.scope check_0bfba7b0e29b_40.context = .yes ∧
      e.sameSubject check_0bfba7b0e29b_40.subject = .yes ∧
      ∀ v ∈ check_0bfba7b0e29b_40.verbs, e.measure v check_0bfba7b0e29b_40.subject = .yes) ∧
    review check_0bfba7b0e29b_40 {e with outcome := f} = ((review check_0bfba7b0e29b_40 e).1, f check_0bfba7b0e29b_40.subject) :=
  ⟨recorded_iff check_0bfba7b0e29b_40 e, outcome_independent check_0bfba7b0e29b_40 e f⟩
example : tests check_0bfba7b0e29b_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第十二条（节选）　省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门加强长三角政务服务“一网通办”运行效能监测，持续提升服务质效。
地方行动与政策成效分开记录
-/
def check_d681ea955b8e_12 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门", ["加强"], "长三角政务服务“一网通办”运行效能监测，持续提升服务质效"⟩
theorem rule_d681ea955b8e_12 (e : Evidence) (f : String → Fact) :
    ((review check_d681ea955b8e_12 e).1 = .recorded ↔
      check_d681ea955b8e_12.verbs ≠ [] ∧ e.scope check_d681ea955b8e_12.context = .yes ∧
      e.sameSubject check_d681ea955b8e_12.subject = .yes ∧
      ∀ v ∈ check_d681ea955b8e_12.verbs, e.measure v check_d681ea955b8e_12.subject = .yes) ∧
    review check_d681ea955b8e_12 {e with outcome := f} = ((review check_d681ea955b8e_12 e).1, f check_d681ea955b8e_12.subject) :=
  ⟨recorded_iff check_d681ea955b8e_12 e, outcome_independent check_d681ea955b8e_12 e f⟩
example : tests check_d681ea955b8e_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第十四条（节选）　省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门加强定期交流，开展联合培训；
地方行动与政策成效分开记录
-/
def check_d681ea955b8e_14 : Rule :=
  ⟨"省政务服务主管部门与上海市、江苏省、浙江省政务服务主管部门", ["加强"], "定期交流，开展联合培训"⟩
theorem rule_d681ea955b8e_14 (e : Evidence) (f : String → Fact) :
    ((review check_d681ea955b8e_14 e).1 = .recorded ↔
      check_d681ea955b8e_14.verbs ≠ [] ∧ e.scope check_d681ea955b8e_14.context = .yes ∧
      e.sameSubject check_d681ea955b8e_14.subject = .yes ∧
      ∀ v ∈ check_d681ea955b8e_14.verbs, e.measure v check_d681ea955b8e_14.subject = .yes) ∧
    review check_d681ea955b8e_14 {e with outcome := f} = ((review check_d681ea955b8e_14 e).1, f check_d681ea955b8e_14.subject) :=
  ⟨recorded_iff check_d681ea955b8e_14 e, outcome_independent check_d681ea955b8e_14 e f⟩
example : tests check_d681ea955b8e_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第九条（节选）　推动建立长三角区域养老服务一体化发展协作机制，开展人才培养、项目投资、异地养老、康养基地建设等合作，落实异地就医结算政策，实现养老服务资源共建共享、信息互联互通。
地方行动与政策成效分开记录
-/
def check_11ce53b2c413_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立长三角区域养老服务一体化发展协作机制，开展人才培养、项目投资、异地养老、康养基地建设等合作，落实异地就医结算政策，实现养老服务资源共建共享、信息互联互通"⟩
theorem rule_11ce53b2c413_9 (e : Evidence) (f : String → Fact) :
    ((review check_11ce53b2c413_9 e).1 = .recorded ↔
      check_11ce53b2c413_9.verbs ≠ [] ∧ e.scope check_11ce53b2c413_9.context = .yes ∧
      e.sameSubject check_11ce53b2c413_9.subject = .yes ∧
      ∀ v ∈ check_11ce53b2c413_9.verbs, e.measure v check_11ce53b2c413_9.subject = .yes) ∧
    review check_11ce53b2c413_9 {e with outcome := f} = ((review check_11ce53b2c413_9 e).1, f check_11ce53b2c413_9.subject) :=
  ⟨recorded_iff check_11ce53b2c413_9 e, outcome_independent check_11ce53b2c413_9 e f⟩
example : tests check_11ce53b2c413_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第四十条（节选）　支持执业医师、护士到养老机构内设置的医疗卫生机构开展多机构执业，支持有相关专业特长的医师和其他专业人员到养老机构开展疾病预防、营养、中医调理养生等健康服务。
地方行动与政策成效分开记录
-/
def check_11ce53b2c413_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "执业医师、护士到养老机构内设置的医疗卫生机构开展多机构执业，支持有相关专业特长的医师和其他专业人员到养老机构开展疾病预防、营养、中医调理养生等健康服务"⟩
theorem rule_11ce53b2c413_40 (e : Evidence) (f : String → Fact) :
    ((review check_11ce53b2c413_40 e).1 = .recorded ↔
      check_11ce53b2c413_40.verbs ≠ [] ∧ e.scope check_11ce53b2c413_40.context = .yes ∧
      e.sameSubject check_11ce53b2c413_40.subject = .yes ∧
      ∀ v ∈ check_11ce53b2c413_40.verbs, e.measure v check_11ce53b2c413_40.subject = .yes) ∧
    review check_11ce53b2c413_40 {e with outcome := f} = ((review check_11ce53b2c413_40 e).1, f check_11ce53b2c413_40.subject) :=
  ⟨recorded_iff check_11ce53b2c413_40 e, outcome_independent check_11ce53b2c413_40 e f⟩
example : tests check_11ce53b2c413_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十一条（节选）　鼓励面向社会公开招标，择优选择具备资质的养护作业单位。
地方行动与政策成效分开记录
-/
def check_77511b143c63_21 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "面向社会公开招标，择优选择具备资质的养护作业单位"⟩
theorem rule_77511b143c63_21 (e : Evidence) (f : String → Fact) :
    ((review check_77511b143c63_21 e).1 = .recorded ↔
      check_77511b143c63_21.verbs ≠ [] ∧ e.scope check_77511b143c63_21.context = .yes ∧
      e.sameSubject check_77511b143c63_21.subject = .yes ∧
      ∀ v ∈ check_77511b143c63_21.verbs, e.measure v check_77511b143c63_21.subject = .yes) ∧
    review check_77511b143c63_21 {e with outcome := f} = ((review check_77511b143c63_21 e).1, f check_77511b143c63_21.subject) :=
  ⟨recorded_iff check_77511b143c63_21 e, outcome_independent check_77511b143c63_21 e f⟩
example : tests check_77511b143c63_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第八条（节选）　建立网格化土地监管制度。
地方行动与政策成效分开记录
-/
def check_6cdff15f2dab_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "网格化土地监管制度"⟩
theorem rule_6cdff15f2dab_8 (e : Evidence) (f : String → Fact) :
    ((review check_6cdff15f2dab_8 e).1 = .recorded ↔
      check_6cdff15f2dab_8.verbs ≠ [] ∧ e.scope check_6cdff15f2dab_8.context = .yes ∧
      e.sameSubject check_6cdff15f2dab_8.subject = .yes ∧
      ∀ v ∈ check_6cdff15f2dab_8.verbs, e.measure v check_6cdff15f2dab_8.subject = .yes) ∧
    review check_6cdff15f2dab_8 {e with outcome := f} = ((review check_6cdff15f2dab_8 e).1, f check_6cdff15f2dab_8.subject) :=
  ⟨recorded_iff check_6cdff15f2dab_8 e, outcome_independent check_6cdff15f2dab_8 e f⟩
example : tests check_6cdff15f2dab_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第九条（节选）　推进长三角地区金融合作机制建设，强化地方金融监督管理、金融创新、金融风险防范与处置等方面的信息共享和协同联动，为长三角一体化发展提供高质量金融服务。
地方行动与政策成效分开记录
-/
def check_1397b993d278_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "长三角地区金融合作机制建设，强化地方金融监督管理、金融创新、金融风险防范与处置等方面的信息共享和协同联动，为长三角一体化发展提供高质量金融服务"⟩
theorem rule_1397b993d278_9 (e : Evidence) (f : String → Fact) :
    ((review check_1397b993d278_9 e).1 = .recorded ↔
      check_1397b993d278_9.verbs ≠ [] ∧ e.scope check_1397b993d278_9.context = .yes ∧
      e.sameSubject check_1397b993d278_9.subject = .yes ∧
      ∀ v ∈ check_1397b993d278_9.verbs, e.measure v check_1397b993d278_9.subject = .yes) ∧
    review check_1397b993d278_9 {e with outcome := f} = ((review check_1397b993d278_9 e).1, f check_1397b993d278_9.subject) :=
  ⟨recorded_iff check_1397b993d278_9 e, outcome_independent check_1397b993d278_9 e f⟩
example : tests check_1397b993d278_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第三十六条（节选）　实行幼儿教师专业技术职务制度，制定幼儿园教师专业技术资格评价标准和办法，完善评价机制。
地方行动与政策成效分开记录
-/
def check_4a2203e96636_36 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "幼儿教师专业技术职务制度，制定幼儿园教师专业技术资格评价标准和办法，完善评价机制"⟩
theorem rule_4a2203e96636_36 (e : Evidence) (f : String → Fact) :
    ((review check_4a2203e96636_36 e).1 = .recorded ↔
      check_4a2203e96636_36.verbs ≠ [] ∧ e.scope check_4a2203e96636_36.context = .yes ∧
      e.sameSubject check_4a2203e96636_36.subject = .yes ∧
      ∀ v ∈ check_4a2203e96636_36.verbs, e.measure v check_4a2203e96636_36.subject = .yes) ∧
    review check_4a2203e96636_36 {e with outcome := f} = ((review check_4a2203e96636_36 e).1, f check_4a2203e96636_36.subject) :=
  ⟨recorded_iff check_4a2203e96636_36 e, outcome_independent check_4a2203e96636_36 e f⟩
example : tests check_4a2203e96636_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第十九条（节选）　各级人民政府和有关部门依法维护学校周边秩序，保护学生、教师、学校的合法权益。
地方行动与政策成效分开记录
-/
def check_32660792da83_19 : Rule :=
  ⟨"各级人民政府和有关部门依法", ["维护"], "学校周边秩序，保护学生、教师、学校的合法权益"⟩
theorem rule_32660792da83_19 (e : Evidence) (f : String → Fact) :
    ((review check_32660792da83_19 e).1 = .recorded ↔
      check_32660792da83_19.verbs ≠ [] ∧ e.scope check_32660792da83_19.context = .yes ∧
      e.sameSubject check_32660792da83_19.subject = .yes ∧
      ∀ v ∈ check_32660792da83_19.verbs, e.measure v check_32660792da83_19.subject = .yes) ∧
    review check_32660792da83_19 {e with outcome := f} = ((review check_32660792da83_19 e).1, f check_32660792da83_19.subject) :=
  ⟨recorded_iff check_32660792da83_19 e, outcome_independent check_32660792da83_19 e f⟩
example : tests check_32660792da83_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第三十七条（节选）　推行村级小微权力清单制度，规范村级权力运行。
地方行动与政策成效分开记录
-/
def check_2a24444358fe_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "村级小微权力清单制度，规范村级权力运行"⟩
theorem rule_2a24444358fe_37 (e : Evidence) (f : String → Fact) :
    ((review check_2a24444358fe_37 e).1 = .recorded ↔
      check_2a24444358fe_37.verbs ≠ [] ∧ e.scope check_2a24444358fe_37.context = .yes ∧
      e.sameSubject check_2a24444358fe_37.subject = .yes ∧
      ∀ v ∈ check_2a24444358fe_37.verbs, e.measure v check_2a24444358fe_37.subject = .yes) ∧
    review check_2a24444358fe_37 {e with outcome := f} = ((review check_2a24444358fe_37 e).1, f check_2a24444358fe_37.subject) :=
  ⟨recorded_iff check_2a24444358fe_37 e, outcome_independent check_2a24444358fe_37 e f⟩
example : tests check_2a24444358fe_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四十七条（节选）　实行有偿使用的公共体育场地设施，在收费上对学生、老年人、残疾人等给予优惠。
地方行动与政策成效分开记录
-/
def check_e178674ad6ff_47 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "有偿使用的公共体育场地设施，在收费上对学生、老年人、残疾人等给予优惠"⟩
theorem rule_e178674ad6ff_47 (e : Evidence) (f : String → Fact) :
    ((review check_e178674ad6ff_47 e).1 = .recorded ↔
      check_e178674ad6ff_47.verbs ≠ [] ∧ e.scope check_e178674ad6ff_47.context = .yes ∧
      e.sameSubject check_e178674ad6ff_47.subject = .yes ∧
      ∀ v ∈ check_e178674ad6ff_47.verbs, e.measure v check_e178674ad6ff_47.subject = .yes) ∧
    review check_e178674ad6ff_47 {e with outcome := f} = ((review check_e178674ad6ff_47 e).1, f check_e178674ad6ff_47.subject) :=
  ⟨recorded_iff check_e178674ad6ff_47 e, outcome_independent check_e178674ad6ff_47 e f⟩
example : tests check_e178674ad6ff_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第五条（节选）　实行婚前医学检查制度。
地方行动与政策成效分开记录
-/
def check_69b69d4a2061_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "婚前医学检查制度"⟩
theorem rule_69b69d4a2061_5 (e : Evidence) (f : String → Fact) :
    ((review check_69b69d4a2061_5 e).1 = .recorded ↔
      check_69b69d4a2061_5.verbs ≠ [] ∧ e.scope check_69b69d4a2061_5.context = .yes ∧
      e.sameSubject check_69b69d4a2061_5.subject = .yes ∧
      ∀ v ∈ check_69b69d4a2061_5.verbs, e.measure v check_69b69d4a2061_5.subject = .yes) ∧
    review check_69b69d4a2061_5 {e with outcome := f} = ((review check_69b69d4a2061_5 e).1, f check_69b69d4a2061_5.subject) :=
  ⟨recorded_iff check_69b69d4a2061_5 e, outcome_independent check_69b69d4a2061_5 e f⟩
example : tests check_69b69d4a2061_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第七条（节选）　实行孕产妇保健管理制度。
地方行动与政策成效分开记录
-/
def check_69b69d4a2061_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "孕产妇保健管理制度"⟩
theorem rule_69b69d4a2061_7 (e : Evidence) (f : String → Fact) :
    ((review check_69b69d4a2061_7 e).1 = .recorded ↔
      check_69b69d4a2061_7.verbs ≠ [] ∧ e.scope check_69b69d4a2061_7.context = .yes ∧
      e.sameSubject check_69b69d4a2061_7.subject = .yes ∧
      ∀ v ∈ check_69b69d4a2061_7.verbs, e.measure v check_69b69d4a2061_7.subject = .yes) ∧
    review check_69b69d4a2061_7 {e with outcome := f} = ((review check_69b69d4a2061_7 e).1, f check_69b69d4a2061_7.subject) :=
  ⟨recorded_iff check_69b69d4a2061_7 e, outcome_independent check_69b69d4a2061_7 e f⟩
example : tests check_69b69d4a2061_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第三条（节选）　实行无偿献血制度，鼓励、支持、褒奖无偿献血行为，倡导全社会尊重、关爱献血者，树立献血光荣、互助互爱的良好社会风尚。
地方行动与政策成效分开记录
-/
def check_b50419df9aef_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "无偿献血制度，鼓励、支持、褒奖无偿献血行为，倡导全社会尊重、关爱献血者，树立献血光荣、互助互爱的良好社会风尚"⟩
theorem rule_b50419df9aef_3 (e : Evidence) (f : String → Fact) :
    ((review check_b50419df9aef_3 e).1 = .recorded ↔
      check_b50419df9aef_3.verbs ≠ [] ∧ e.scope check_b50419df9aef_3.context = .yes ∧
      e.sameSubject check_b50419df9aef_3.subject = .yes ∧
      ∀ v ∈ check_b50419df9aef_3.verbs, e.measure v check_b50419df9aef_3.subject = .yes) ∧
    review check_b50419df9aef_3 {e with outcome := f} = ((review check_b50419df9aef_3 e).1, f check_b50419df9aef_3.subject) :=
  ⟨recorded_iff check_b50419df9aef_3 e, outcome_independent check_b50419df9aef_3 e f⟩
example : tests check_b50419df9aef_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第三十四条（节选）　建立健全统一开放、竞争有序、安全高效、治理完善的电力市场体系，推进交易机构独立规范运行，完善交易规则和市场化电价传导机制，引导市场主体有序参与电力市场。
地方行动与政策成效分开记录
-/
def check_b06286f3bb1d_34 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "统一开放、竞争有序、安全高效、治理完善的电力市场体系，推进交易机构独立规范运行，完善交易规则和市场化电价传导机制，引导市场主体有序参与电力市场"⟩
theorem rule_b06286f3bb1d_34 (e : Evidence) (f : String → Fact) :
    ((review check_b06286f3bb1d_34 e).1 = .recorded ↔
      check_b06286f3bb1d_34.verbs ≠ [] ∧ e.scope check_b06286f3bb1d_34.context = .yes ∧
      e.sameSubject check_b06286f3bb1d_34.subject = .yes ∧
      ∀ v ∈ check_b06286f3bb1d_34.verbs, e.measure v check_b06286f3bb1d_34.subject = .yes) ∧
    review check_b06286f3bb1d_34 {e with outcome := f} = ((review check_b06286f3bb1d_34 e).1, f check_b06286f3bb1d_34.subject) :=
  ⟨recorded_iff check_b06286f3bb1d_34 e, outcome_independent check_b06286f3bb1d_34 e f⟩
example : tests check_b06286f3bb1d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十五条（节选）　推动建立健全长三角区域预防未成年人犯罪工作协作机制，开展预防未成年人犯罪工作交流与合作，加强相关工作联系和信息共享。
地方行动与政策成效分开记录
-/
def check_fc1e13203ac4_25 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立健全长三角区域预防未成年人犯罪工作协作机制，开展预防未成年人犯罪工作交流与合作，加强相关工作联系和信息共享"⟩
theorem rule_fc1e13203ac4_25 (e : Evidence) (f : String → Fact) :
    ((review check_fc1e13203ac4_25 e).1 = .recorded ↔
      check_fc1e13203ac4_25.verbs ≠ [] ∧ e.scope check_fc1e13203ac4_25.context = .yes ∧
      e.sameSubject check_fc1e13203ac4_25.subject = .yes ∧
      ∀ v ∈ check_fc1e13203ac4_25.verbs, e.measure v check_fc1e13203ac4_25.subject = .yes) ∧
    review check_fc1e13203ac4_25 {e with outcome := f} = ((review check_fc1e13203ac4_25 e).1, f check_fc1e13203ac4_25.subject) :=
  ⟨recorded_iff check_fc1e13203ac4_25 e, outcome_independent check_fc1e13203ac4_25 e f⟩
example : tests check_fc1e13203ac4_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十九条（节选）　审计机关实施审计，对审计事项作出评价，出具审计报告；
地方行动与政策成效分开记录
-/
def check_21f3867fc71d_39 : Rule :=
  ⟨"审计机关", ["实施"], "审计，对审计事项作出评价，出具审计报告"⟩
theorem rule_21f3867fc71d_39 (e : Evidence) (f : String → Fact) :
    ((review check_21f3867fc71d_39 e).1 = .recorded ↔
      check_21f3867fc71d_39.verbs ≠ [] ∧ e.scope check_21f3867fc71d_39.context = .yes ∧
      e.sameSubject check_21f3867fc71d_39.subject = .yes ∧
      ∀ v ∈ check_21f3867fc71d_39.verbs, e.measure v check_21f3867fc71d_39.subject = .yes) ∧
    review check_21f3867fc71d_39 {e with outcome := f} = ((review check_21f3867fc71d_39 e).1, f check_21f3867fc71d_39.subject) :=
  ⟨recorded_iff check_21f3867fc71d_39 e, outcome_independent check_21f3867fc71d_39 e f⟩
example : tests check_21f3867fc71d_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第五条（节选）　鼓励和支持市政设施的科学技术研究，推广先进技术，促进物联网、大数据、云计算等现代信息技术与市政设施管理服务融合，支持建立城市信息模型，完善城市生命线工程安全监测系统，提高市政设施管理的科学技术水平和综合治理效能。
同一事项的两项地方行动记录
-/
def check_e721475e534e_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "市政设施的科学技术研究，推广先进技术，促进物联网、大数据、云计算等现代信息技术与市政设施管理服务融合，支持建立城市信息模型，完善城市生命线工程安全监测系统，提高市政设施管理的科学技术水平和综合治理效能"⟩
theorem rule_e721475e534e_5 (e : Evidence) (f : String → Fact) :
    ((review check_e721475e534e_5 e).1 = .recorded ↔
      check_e721475e534e_5.verbs ≠ [] ∧ e.scope check_e721475e534e_5.context = .yes ∧
      e.sameSubject check_e721475e534e_5.subject = .yes ∧
      ∀ v ∈ check_e721475e534e_5.verbs, e.measure v check_e721475e534e_5.subject = .yes) ∧
    review check_e721475e534e_5 {e with outcome := f} = ((review check_e721475e534e_5 e).1, f check_e721475e534e_5.subject) :=
  ⟨recorded_iff check_e721475e534e_5 e, outcome_independent check_e721475e534e_5 e f⟩
example : tests check_e721475e534e_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十九条（节选）　推动建立长江三角洲区域志愿服务一体化发展协作机制，开展人才培养、文化旅游推广以及医疗、教育等方面志愿服务合作，实现志愿服务资源共建共享、信息互联互通。
地方行动与政策成效分开记录
-/
def check_66b8747fe55b_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "建立长江三角洲区域志愿服务一体化发展协作机制，开展人才培养、文化旅游推广以及医疗、教育等方面志愿服务合作，实现志愿服务资源共建共享、信息互联互通"⟩
theorem rule_66b8747fe55b_39 (e : Evidence) (f : String → Fact) :
    ((review check_66b8747fe55b_39 e).1 = .recorded ↔
      check_66b8747fe55b_39.verbs ≠ [] ∧ e.scope check_66b8747fe55b_39.context = .yes ∧
      e.sameSubject check_66b8747fe55b_39.subject = .yes ∧
      ∀ v ∈ check_66b8747fe55b_39.verbs, e.measure v check_66b8747fe55b_39.subject = .yes) ∧
    review check_66b8747fe55b_39 {e with outcome := f} = ((review check_66b8747fe55b_39 e).1, f check_66b8747fe55b_39.subject) :=
  ⟨recorded_iff check_66b8747fe55b_39 e, outcome_independent check_66b8747fe55b_39 e f⟩
example : tests check_66b8747fe55b_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十五条（节选）　鼓励政府定价管理外的景区景点经营者施行相应优惠措施。
地方行动与政策成效分开记录
-/
def check_95cb8e645411_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "政府定价管理外的景区景点经营者施行相应优惠措施"⟩
theorem rule_95cb8e645411_35 (e : Evidence) (f : String → Fact) :
    ((review check_95cb8e645411_35 e).1 = .recorded ↔
      check_95cb8e645411_35.verbs ≠ [] ∧ e.scope check_95cb8e645411_35.context = .yes ∧
      e.sameSubject check_95cb8e645411_35.subject = .yes ∧
      ∀ v ∈ check_95cb8e645411_35.verbs, e.measure v check_95cb8e645411_35.subject = .yes) ∧
    review check_95cb8e645411_35 {e with outcome := f} = ((review check_95cb8e645411_35 e).1, f check_95cb8e645411_35.subject) :=
  ⟨recorded_iff check_95cb8e645411_35 e, outcome_independent check_95cb8e645411_35 e f⟩
example : tests check_95cb8e645411_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第八条（节选）　工会与平台企业、平台用工合作企业加强劳动纠纷事前预防和协商解决，对涉及新就业形态劳动者劳动权益事项及时沟通、协商。
地方行动与政策成效分开记录
-/
def check_e09639a590d7_8 : Rule :=
  ⟨"工会与平台企业、平台用工合作企业", ["加强"], "劳动纠纷事前预防和协商解决，对涉及新就业形态劳动者劳动权益事项及时沟通、协商"⟩
theorem rule_e09639a590d7_8 (e : Evidence) (f : String → Fact) :
    ((review check_e09639a590d7_8 e).1 = .recorded ↔
      check_e09639a590d7_8.verbs ≠ [] ∧ e.scope check_e09639a590d7_8.context = .yes ∧
      e.sameSubject check_e09639a590d7_8.subject = .yes ∧
      ∀ v ∈ check_e09639a590d7_8.verbs, e.measure v check_e09639a590d7_8.subject = .yes) ∧
    review check_e09639a590d7_8 {e with outcome := f} = ((review check_e09639a590d7_8 e).1, f check_e09639a590d7_8.subject) :=
  ⟨recorded_iff check_e09639a590d7_8 e, outcome_independent check_e09639a590d7_8 e f⟩
example : tests check_e09639a590d7_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第十六条（节选）　建立林长制考核指标体系，实行森林资源总量和增量相结合的绩效评价制度。
地方行动与政策成效分开记录
-/
def check_9cdf638a6ef6_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "林长制考核指标体系，实行森林资源总量和增量相结合的绩效评价制度"⟩
theorem rule_9cdf638a6ef6_16 (e : Evidence) (f : String → Fact) :
    ((review check_9cdf638a6ef6_16 e).1 = .recorded ↔
      check_9cdf638a6ef6_16.verbs ≠ [] ∧ e.scope check_9cdf638a6ef6_16.context = .yes ∧
      e.sameSubject check_9cdf638a6ef6_16.subject = .yes ∧
      ∀ v ∈ check_9cdf638a6ef6_16.verbs, e.measure v check_9cdf638a6ef6_16.subject = .yes) ∧
    review check_9cdf638a6ef6_16 {e with outcome := f} = ((review check_9cdf638a6ef6_16 e).1, f check_9cdf638a6ef6_16.subject) :=
  ⟨recorded_iff check_9cdf638a6ef6_16 e, outcome_independent check_9cdf638a6ef6_16 e f⟩
example : tests check_9cdf638a6ef6_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第三十三条（节选）　实行全省运动会和全省残疾人运动会同城举办。
地方行动与政策成效分开记录
-/
def check_37b92f9c4313_33 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "全省运动会和全省残疾人运动会同城举办"⟩
theorem rule_37b92f9c4313_33 (e : Evidence) (f : String → Fact) :
    ((review check_37b92f9c4313_33 e).1 = .recorded ↔
      check_37b92f9c4313_33.verbs ≠ [] ∧ e.scope check_37b92f9c4313_33.context = .yes ∧
      e.sameSubject check_37b92f9c4313_33.subject = .yes ∧
      ∀ v ∈ check_37b92f9c4313_33.verbs, e.measure v check_37b92f9c4313_33.subject = .yes) ∧
    review check_37b92f9c4313_33 {e with outcome := f} = ((review check_37b92f9c4313_33 e).1, f check_37b92f9c4313_33.subject) :=
  ⟨recorded_iff check_37b92f9c4313_33 e, outcome_independent check_37b92f9c4313_33 e f⟩
example : tests check_37b92f9c4313_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二条（节选）　开展法治宣传教育是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_2c3c4f340eb3_2 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "法治宣传教育是全社会的共同责任"⟩
theorem rule_2c3c4f340eb3_2 (e : Evidence) (f : String → Fact) :
    ((review check_2c3c4f340eb3_2 e).1 = .recorded ↔
      check_2c3c4f340eb3_2.verbs ≠ [] ∧ e.scope check_2c3c4f340eb3_2.context = .yes ∧
      e.sameSubject check_2c3c4f340eb3_2.subject = .yes ∧
      ∀ v ∈ check_2c3c4f340eb3_2.verbs, e.measure v check_2c3c4f340eb3_2.subject = .yes) ∧
    review check_2c3c4f340eb3_2 {e with outcome := f} = ((review check_2c3c4f340eb3_2 e).1, f check_2c3c4f340eb3_2.subject) :=
  ⟨recorded_iff check_2c3c4f340eb3_2 e, outcome_independent check_2c3c4f340eb3_2 e f⟩
example : tests check_2c3c4f340eb3_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四条（节选）　建立健全中国共产党基层组织领导下的居（村）民委员会、业主委员会和物业服务企业等协调运行机制，提升物业服务管理水平。
地方行动与政策成效分开记录
-/
def check_4e5abe519af4_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "中国共产党基层组织领导下的居（村）民委员会、业主委员会和物业服务企业等协调运行机制，提升物业服务管理水平"⟩
theorem rule_4e5abe519af4_4 (e : Evidence) (f : String → Fact) :
    ((review check_4e5abe519af4_4 e).1 = .recorded ↔
      check_4e5abe519af4_4.verbs ≠ [] ∧ e.scope check_4e5abe519af4_4.context = .yes ∧
      e.sameSubject check_4e5abe519af4_4.subject = .yes ∧
      ∀ v ∈ check_4e5abe519af4_4.verbs, e.measure v check_4e5abe519af4_4.subject = .yes) ∧
    review check_4e5abe519af4_4 {e with outcome := f} = ((review check_4e5abe519af4_4 e).1, f check_4e5abe519af4_4.subject) :=
  ⟨recorded_iff check_4e5abe519af4_4 e, outcome_independent check_4e5abe519af4_4 e f⟩
example : tests check_4e5abe519af4_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第十七条（节选）　建立省、市、县、乡四级河长制，分级分段组织领导本行政区域内江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
地方行动与政策成效分开记录
-/
def check_9818ce7a0287_17 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "省、市、县、乡四级河长制，分级分段组织领导本行政区域内江河、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作"⟩
theorem rule_9818ce7a0287_17 (e : Evidence) (f : String → Fact) :
    ((review check_9818ce7a0287_17 e).1 = .recorded ↔
      check_9818ce7a0287_17.verbs ≠ [] ∧ e.scope check_9818ce7a0287_17.context = .yes ∧
      e.sameSubject check_9818ce7a0287_17.subject = .yes ∧
      ∀ v ∈ check_9818ce7a0287_17.verbs, e.measure v check_9818ce7a0287_17.subject = .yes) ∧
    review check_9818ce7a0287_17 {e with outcome := f} = ((review check_9818ce7a0287_17 e).1, f check_9818ce7a0287_17.subject) :=
  ⟨recorded_iff check_9818ce7a0287_17 e, outcome_independent check_9818ce7a0287_17 e f⟩
example : tests check_9818ce7a0287_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十七条（节选）　鼓励再生资源回收企业创新回收模式，建立信息化平台，采用“互联网+回收”、智能回收等方式，增强可回收物投放、销售的便捷性。
地方行动与政策成效分开记录
-/
def check_10eb88f5813f_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "再生资源回收企业创新回收模式，建立信息化平台，采用“互联网+回收”、智能回收等方式，增强可回收物投放、销售的便捷性"⟩
theorem rule_10eb88f5813f_27 (e : Evidence) (f : String → Fact) :
    ((review check_10eb88f5813f_27 e).1 = .recorded ↔
      check_10eb88f5813f_27.verbs ≠ [] ∧ e.scope check_10eb88f5813f_27.context = .yes ∧
      e.sameSubject check_10eb88f5813f_27.subject = .yes ∧
      ∀ v ∈ check_10eb88f5813f_27.verbs, e.measure v check_10eb88f5813f_27.subject = .yes) ∧
    review check_10eb88f5813f_27 {e with outcome := f} = ((review check_10eb88f5813f_27 e).1, f check_10eb88f5813f_27.subject) :=
  ⟨recorded_iff check_10eb88f5813f_27 e, outcome_independent check_10eb88f5813f_27 e f⟩
example : tests check_10eb88f5813f_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十条（节选）　科协要组织科学技术工作者、指导农村专业技术协会或者协同有关部门建设科学技术普及示范基地，推广和传播先进、适用技术，推进农科教结合，促进农村经济发展。
地方行动与政策成效分开记录
-/
def check_ac090430a75e_10 : Rule :=
  ⟨"科协要组织科学技术工作者、指导农村专业技术协会或者协同有关部门", ["建设"], "科学技术普及示范基地，推广和传播先进、适用技术，推进农科教结合，促进农村经济发展"⟩
theorem rule_ac090430a75e_10 (e : Evidence) (f : String → Fact) :
    ((review check_ac090430a75e_10 e).1 = .recorded ↔
      check_ac090430a75e_10.verbs ≠ [] ∧ e.scope check_ac090430a75e_10.context = .yes ∧
      e.sameSubject check_ac090430a75e_10.subject = .yes ∧
      ∀ v ∈ check_ac090430a75e_10.verbs, e.measure v check_ac090430a75e_10.subject = .yes) ∧
    review check_ac090430a75e_10 {e with outcome := f} = ((review check_ac090430a75e_10 e).1, f check_ac090430a75e_10.subject) :=
  ⟨recorded_iff check_ac090430a75e_10 e, outcome_independent check_ac090430a75e_10 e f⟩
example : tests check_ac090430a75e_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第三十九条（节选）　推动宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高等院校等机构以及学术团体开展红色资源合作研究与交流，共建学术交流平台，共享理论研究成果，提升红色资源学术研究的影响力。
地方行动与政策成效分开记录
-/
def check_e62c607305a7_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高等院校等机构以及学术团体开展红色资源合作研究与交流，共建学术交流平台，共享理论研究成果，提升红色资源学术研究的影响力"⟩
theorem rule_e62c607305a7_39 (e : Evidence) (f : String → Fact) :
    ((review check_e62c607305a7_39 e).1 = .recorded ↔
      check_e62c607305a7_39.verbs ≠ [] ∧ e.scope check_e62c607305a7_39.context = .yes ∧
      e.sameSubject check_e62c607305a7_39.subject = .yes ∧
      ∀ v ∈ check_e62c607305a7_39.verbs, e.measure v check_e62c607305a7_39.subject = .yes) ∧
    review check_e62c607305a7_39 {e with outcome := f} = ((review check_e62c607305a7_39 e).1, f check_e62c607305a7_39.subject) :=
  ⟨recorded_iff check_e62c607305a7_39 e, outcome_independent check_e62c607305a7_39 e f⟩
example : tests check_e62c607305a7_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四十二条（节选）　深化长三角、大别山等区域红色旅游协同发展机制，培育高品位、有影响的红色经典景区，推出鄂豫皖红军主题、苏皖赣新四军主题、苏皖豫淮海战役主题、苏皖渡江战役主题等跨区域红色旅游精品线路，打造以点带线、以线联面、点面结合的区域红色旅游圈。
地方行动与政策成效分开记录
-/
def check_e62c607305a7_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["深化"], "长三角、大别山等区域红色旅游协同发展机制，培育高品位、有影响的红色经典景区，推出鄂豫皖红军主题、苏皖赣新四军主题、苏皖豫淮海战役主题、苏皖渡江战役主题等跨区域红色旅游精品线路，打造以点带线、以线联面、点面结合的区域红色旅游圈"⟩
theorem rule_e62c607305a7_42 (e : Evidence) (f : String → Fact) :
    ((review check_e62c607305a7_42 e).1 = .recorded ↔
      check_e62c607305a7_42.verbs ≠ [] ∧ e.scope check_e62c607305a7_42.context = .yes ∧
      e.sameSubject check_e62c607305a7_42.subject = .yes ∧
      ∀ v ∈ check_e62c607305a7_42.verbs, e.measure v check_e62c607305a7_42.subject = .yes) ∧
    review check_e62c607305a7_42 {e with outcome := f} = ((review check_e62c607305a7_42 e).1, f check_e62c607305a7_42.subject) :=
  ⟨recorded_iff check_e62c607305a7_42 e, outcome_independent check_e62c607305a7_42 e f⟩
example : tests check_e62c607305a7_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十二条（节选）　实行行政执法争议协调制度。
地方行动与政策成效分开记录
-/
def check_8caffbd33df9_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "行政执法争议协调制度"⟩
theorem rule_8caffbd33df9_12 (e : Evidence) (f : String → Fact) :
    ((review check_8caffbd33df9_12 e).1 = .recorded ↔
      check_8caffbd33df9_12.verbs ≠ [] ∧ e.scope check_8caffbd33df9_12.context = .yes ∧
      e.sameSubject check_8caffbd33df9_12.subject = .yes ∧
      ∀ v ∈ check_8caffbd33df9_12.verbs, e.measure v check_8caffbd33df9_12.subject = .yes) ∧
    review check_8caffbd33df9_12 {e with outcome := f} = ((review check_8caffbd33df9_12 e).1, f check_8caffbd33df9_12.subject) :=
  ⟨recorded_iff check_8caffbd33df9_12 e, outcome_independent check_8caffbd33df9_12 e f⟩
example : tests check_8caffbd33df9_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十九条（节选）　推进本省与相邻省（市）建立船舶污染联合应急机制，开展区域联合演练，共同应对重大或者跨区域船舶污染事故、险情。
地方行动与政策成效分开记录
-/
def check_a0207cd7bf41_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "本省与相邻省（市）建立船舶污染联合应急机制，开展区域联合演练，共同应对重大或者跨区域船舶污染事故、险情"⟩
theorem rule_a0207cd7bf41_49 (e : Evidence) (f : String → Fact) :
    ((review check_a0207cd7bf41_49 e).1 = .recorded ↔
      check_a0207cd7bf41_49.verbs ≠ [] ∧ e.scope check_a0207cd7bf41_49.context = .yes ∧
      e.sameSubject check_a0207cd7bf41_49.subject = .yes ∧
      ∀ v ∈ check_a0207cd7bf41_49.verbs, e.measure v check_a0207cd7bf41_49.subject = .yes) ∧
    review check_a0207cd7bf41_49 {e with outcome := f} = ((review check_a0207cd7bf41_49 e).1, f check_a0207cd7bf41_49.subject) :=
  ⟨recorded_iff check_a0207cd7bf41_49 e, outcome_independent check_a0207cd7bf41_49 e f⟩
example : tests check_a0207cd7bf41_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
