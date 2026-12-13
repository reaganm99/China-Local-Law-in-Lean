import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第十二条（节选）　支持企业组建产业技术联盟，鼓励大中型企业与中小企业间进行技术转移，鼓励企业通过兼并、重组优化科技资源配置，促进企业间开展技术转移的协作。
工作措施与目标分列核对
-/
def check_69fd8b4c0f87_12 : Rule :=
  ⟨"", ["支持"], "企业组建产业技术联盟，鼓励大中型企业与中小企业间进行技术转移，鼓励企业通过兼并、重组优化科技资源配置，促进企业间开展技术转移的协作"⟩
theorem rule_69fd8b4c0f87_12 (e : Evidence) (f : String → Fact) :
    ((review check_69fd8b4c0f87_12 e).1 = .recorded ↔
      check_69fd8b4c0f87_12.verbs ≠ [] ∧ e.scope check_69fd8b4c0f87_12.context = .yes ∧
      e.sameSubject check_69fd8b4c0f87_12.subject = .yes ∧
      ∀ v ∈ check_69fd8b4c0f87_12.verbs, e.measure v check_69fd8b4c0f87_12.subject = .yes) ∧
    review check_69fd8b4c0f87_12 {e with outcome := f} = ((review check_69fd8b4c0f87_12 e).1, f check_69fd8b4c0f87_12.subject) :=
  ⟨recorded_iff check_69fd8b4c0f87_12 e, outcome_independent check_69fd8b4c0f87_12 e f⟩
example : tests check_69fd8b4c0f87_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第四十三条（节选）　本市逐步推进长期护理保险制度，为需要长期护理的失智、失能老年人提供基本护理保障。
工作措施与目标分列核对
-/
def check_bec7f38206cb_43 : Rule :=
  ⟨"本市逐步", ["推进"], "长期护理保险制度，为需要长期护理的失智、失能老年人提供基本护理保障"⟩
theorem rule_bec7f38206cb_43 (e : Evidence) (f : String → Fact) :
    ((review check_bec7f38206cb_43 e).1 = .recorded ↔
      check_bec7f38206cb_43.verbs ≠ [] ∧ e.scope check_bec7f38206cb_43.context = .yes ∧
      e.sameSubject check_bec7f38206cb_43.subject = .yes ∧
      ∀ v ∈ check_bec7f38206cb_43.verbs, e.measure v check_bec7f38206cb_43.subject = .yes) ∧
    review check_bec7f38206cb_43 {e with outcome := f} = ((review check_bec7f38206cb_43 e).1, f check_bec7f38206cb_43.subject) :=
  ⟨recorded_iff check_bec7f38206cb_43 e, outcome_independent check_bec7f38206cb_43 e f⟩
example : tests check_bec7f38206cb_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第五条（节选）　市、区人民政府组织实施华侨合法权益保护工作。
工作措施与目标分列核对
-/
def check_1e1b99f27bb0_5 : Rule :=
  ⟨"市、区人民政府", ["组织"], "实施华侨合法权益保护工作"⟩
theorem rule_1e1b99f27bb0_5 (e : Evidence) (f : String → Fact) :
    ((review check_1e1b99f27bb0_5 e).1 = .recorded ↔
      check_1e1b99f27bb0_5.verbs ≠ [] ∧ e.scope check_1e1b99f27bb0_5.context = .yes ∧
      e.sameSubject check_1e1b99f27bb0_5.subject = .yes ∧
      ∀ v ∈ check_1e1b99f27bb0_5.verbs, e.measure v check_1e1b99f27bb0_5.subject = .yes) ∧
    review check_1e1b99f27bb0_5 {e with outcome := f} = ((review check_1e1b99f27bb0_5 e).1, f check_1e1b99f27bb0_5.subject) :=
  ⟨recorded_iff check_1e1b99f27bb0_5 e, outcome_independent check_1e1b99f27bb0_5 e f⟩
example : tests check_1e1b99f27bb0_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十二条（节选）　本市建立市、区、镇（街）三级，总体规划、详细规划、相关专项规划三类的国土空间规划体系。
工作措施与目标分列核对
-/
def check_569a40208a01_12 : Rule :=
  ⟨"本市", ["建立"], "市、区、镇（街）三级，总体规划、详细规划、相关专项规划三类的国土空间规划体系"⟩
theorem rule_569a40208a01_12 (e : Evidence) (f : String → Fact) :
    ((review check_569a40208a01_12 e).1 = .recorded ↔
      check_569a40208a01_12.verbs ≠ [] ∧ e.scope check_569a40208a01_12.context = .yes ∧
      e.sameSubject check_569a40208a01_12.subject = .yes ∧
      ∀ v ∈ check_569a40208a01_12.verbs, e.measure v check_569a40208a01_12.subject = .yes) ∧
    review check_569a40208a01_12 {e with outcome := f} = ((review check_569a40208a01_12 e).1, f check_569a40208a01_12.subject) :=
  ⟨recorded_iff check_569a40208a01_12 e, outcome_independent check_569a40208a01_12 e f⟩
example : tests check_569a40208a01_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十四条（节选）　鼓励相邻宗地的地下空间互相连接。
工作措施与目标分列核对
-/
def check_569a40208a01_34 : Rule :=
  ⟨"", ["鼓励"], "相邻宗地的地下空间互相连接"⟩
theorem rule_569a40208a01_34 (e : Evidence) (f : String → Fact) :
    ((review check_569a40208a01_34 e).1 = .recorded ↔
      check_569a40208a01_34.verbs ≠ [] ∧ e.scope check_569a40208a01_34.context = .yes ∧
      e.sameSubject check_569a40208a01_34.subject = .yes ∧
      ∀ v ∈ check_569a40208a01_34.verbs, e.measure v check_569a40208a01_34.subject = .yes) ∧
    review check_569a40208a01_34 {e with outcome := f} = ((review check_569a40208a01_34 e).1, f check_569a40208a01_34.subject) :=
  ⟨recorded_iff check_569a40208a01_34 e, outcome_independent check_569a40208a01_34 e f⟩
example : tests check_569a40208a01_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第六十一条（节选）　本市加强对城市管理执法队伍的建设和管理，实行统一的行政执法人员录用、考核、培训、交流与回避等制度。
工作措施与目标分列核对
-/
def check_d8a6dd6de064_61 : Rule :=
  ⟨"本市", ["加强"], "对城市管理执法队伍的建设和管理，实行统一的行政执法人员录用、考核、培训、交流与回避等制度"⟩
theorem rule_d8a6dd6de064_61 (e : Evidence) (f : String → Fact) :
    ((review check_d8a6dd6de064_61 e).1 = .recorded ↔
      check_d8a6dd6de064_61.verbs ≠ [] ∧ e.scope check_d8a6dd6de064_61.context = .yes ∧
      e.sameSubject check_d8a6dd6de064_61.subject = .yes ∧
      ∀ v ∈ check_d8a6dd6de064_61.verbs, e.measure v check_d8a6dd6de064_61.subject = .yes) ∧
    review check_d8a6dd6de064_61 {e with outcome := f} = ((review check_d8a6dd6de064_61 e).1, f check_d8a6dd6de064_61.subject) :=
  ⟨recorded_iff check_d8a6dd6de064_61 e, outcome_independent check_d8a6dd6de064_61 e f⟩
example : tests check_d8a6dd6de064_61 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十三条（节选）　支持培育平台型互联网家政服务机构，鼓励机构探索建立具有产品发布、信息归集和查询、评价反馈等功能的服务管理平台，提高家政服务的效率和质量。
工作措施与目标分列核对
-/
def check_592ed8f3fb06_23 : Rule :=
  ⟨"", ["支持"], "培育平台型互联网家政服务机构，鼓励机构探索建立具有产品发布、信息归集和查询、评价反馈等功能的服务管理平台，提高家政服务的效率和质量"⟩
theorem rule_592ed8f3fb06_23 (e : Evidence) (f : String → Fact) :
    ((review check_592ed8f3fb06_23 e).1 = .recorded ↔
      check_592ed8f3fb06_23.verbs ≠ [] ∧ e.scope check_592ed8f3fb06_23.context = .yes ∧
      e.sameSubject check_592ed8f3fb06_23.subject = .yes ∧
      ∀ v ∈ check_592ed8f3fb06_23.verbs, e.measure v check_592ed8f3fb06_23.subject = .yes) ∧
    review check_592ed8f3fb06_23 {e with outcome := f} = ((review check_592ed8f3fb06_23 e).1, f check_592ed8f3fb06_23.subject) :=
  ⟨recorded_iff check_592ed8f3fb06_23 e, outcome_independent check_592ed8f3fb06_23 e f⟩
example : tests check_592ed8f3fb06_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十四条（节选）　本市加强律师人才队伍建设，将其纳入市、区人才计划，引进和培养律师高端人才和紧缺人才。
工作措施与目标分列核对
-/
def check_b837f99564d0_24 : Rule :=
  ⟨"本市", ["加强"], "律师人才队伍建设，将其纳入市、区人才计划，引进和培养律师高端人才和紧缺人才"⟩
theorem rule_b837f99564d0_24 (e : Evidence) (f : String → Fact) :
    ((review check_b837f99564d0_24 e).1 = .recorded ↔
      check_b837f99564d0_24.verbs ≠ [] ∧ e.scope check_b837f99564d0_24.context = .yes ∧
      e.sameSubject check_b837f99564d0_24.subject = .yes ∧
      ∀ v ∈ check_b837f99564d0_24.verbs, e.measure v check_b837f99564d0_24.subject = .yes) ∧
    review check_b837f99564d0_24 {e with outcome := f} = ((review check_b837f99564d0_24 e).1, f check_b837f99564d0_24.subject) :=
  ⟨recorded_iff check_b837f99564d0_24 e, outcome_independent check_b837f99564d0_24 e f⟩
example : tests check_b837f99564d0_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十三条（节选）　鼓励、支持养老机构承接残疾人托养服务，加大对社会力量举办残疾人托养服务机构的支持力度。
两项措施逐项核对
-/
def check_b6dd69a2af10_43 : Rule :=
  ⟨"", ["鼓励", "支持"], "养老机构承接残疾人托养服务，加大对社会力量举办残疾人托养服务机构的支持力度"⟩
theorem rule_b6dd69a2af10_43 (e : Evidence) (f : String → Fact) :
    ((review check_b6dd69a2af10_43 e).1 = .recorded ↔
      check_b6dd69a2af10_43.verbs ≠ [] ∧ e.scope check_b6dd69a2af10_43.context = .yes ∧
      e.sameSubject check_b6dd69a2af10_43.subject = .yes ∧
      ∀ v ∈ check_b6dd69a2af10_43.verbs, e.measure v check_b6dd69a2af10_43.subject = .yes) ∧
    review check_b6dd69a2af10_43 {e with outcome := f} = ((review check_b6dd69a2af10_43 e).1, f check_b6dd69a2af10_43.subject) :=
  ⟨recorded_iff check_b6dd69a2af10_43 e, outcome_independent check_b6dd69a2af10_43 e f⟩
example : tests check_b6dd69a2af10_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第七条（节选）　市林业主管部门建立湿地保护专家库。
工作措施与目标分列核对
-/
def check_917950f65257_7 : Rule :=
  ⟨"市林业主管部门", ["建立"], "湿地保护专家库"⟩
theorem rule_917950f65257_7 (e : Evidence) (f : String → Fact) :
    ((review check_917950f65257_7 e).1 = .recorded ↔
      check_917950f65257_7.verbs ≠ [] ∧ e.scope check_917950f65257_7.context = .yes ∧
      e.sameSubject check_917950f65257_7.subject = .yes ∧
      ∀ v ∈ check_917950f65257_7.verbs, e.measure v check_917950f65257_7.subject = .yes) ∧
    review check_917950f65257_7 {e with outcome := f} = ((review check_917950f65257_7 e).1, f check_917950f65257_7.subject) :=
  ⟨recorded_iff check_917950f65257_7 e, outcome_independent check_917950f65257_7 e f⟩
example : tests check_917950f65257_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十九条（节选）　本市实行生活垃圾分类投放管理责任人制度。
工作措施与目标分列核对
-/
def check_ed9d801dc2e4_29 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人制度"⟩
theorem rule_ed9d801dc2e4_29 (e : Evidence) (f : String → Fact) :
    ((review check_ed9d801dc2e4_29 e).1 = .recorded ↔
      check_ed9d801dc2e4_29.verbs ≠ [] ∧ e.scope check_ed9d801dc2e4_29.context = .yes ∧
      e.sameSubject check_ed9d801dc2e4_29.subject = .yes ∧
      ∀ v ∈ check_ed9d801dc2e4_29.verbs, e.measure v check_ed9d801dc2e4_29.subject = .yes) ∧
    review check_ed9d801dc2e4_29 {e with outcome := f} = ((review check_ed9d801dc2e4_29 e).1, f check_ed9d801dc2e4_29.subject) :=
  ⟨recorded_iff check_ed9d801dc2e4_29 e, outcome_independent check_ed9d801dc2e4_29 e f⟩
example : tests check_ed9d801dc2e4_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第十四条（节选）　鼓励作品创作、应用和传播，促进适应数字经济形态的著作权创造与运用，引导著作权人依法进行著作权登记，推动文化创意、计算机软件、影视等领域的著作权产业转化。
工作措施与目标分列核对
-/
def check_719bc0378481_14 : Rule :=
  ⟨"", ["鼓励"], "作品创作、应用和传播，促进适应数字经济形态的著作权创造与运用，引导著作权人依法进行著作权登记，推动文化创意、计算机软件、影视等领域的著作权产业转化"⟩
theorem rule_719bc0378481_14 (e : Evidence) (f : String → Fact) :
    ((review check_719bc0378481_14 e).1 = .recorded ↔
      check_719bc0378481_14.verbs ≠ [] ∧ e.scope check_719bc0378481_14.context = .yes ∧
      e.sameSubject check_719bc0378481_14.subject = .yes ∧
      ∀ v ∈ check_719bc0378481_14.verbs, e.measure v check_719bc0378481_14.subject = .yes) ∧
    review check_719bc0378481_14 {e with outcome := f} = ((review check_719bc0378481_14 e).1, f check_719bc0378481_14.subject) :=
  ⟨recorded_iff check_719bc0378481_14 e, outcome_independent check_719bc0378481_14 e f⟩
example : tests check_719bc0378481_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第四十一条（节选）　市人民政府建立健全知识产权专家会商研究机制，提供知识产权决策咨询、政策建议、保护预警、维权援助等服务。
工作措施与目标分列核对
-/
def check_719bc0378481_41 : Rule :=
  ⟨"市人民政府", ["建立"], "健全知识产权专家会商研究机制，提供知识产权决策咨询、政策建议、保护预警、维权援助等服务"⟩
theorem rule_719bc0378481_41 (e : Evidence) (f : String → Fact) :
    ((review check_719bc0378481_41 e).1 = .recorded ↔
      check_719bc0378481_41.verbs ≠ [] ∧ e.scope check_719bc0378481_41.context = .yes ∧
      e.sameSubject check_719bc0378481_41.subject = .yes ∧
      ∀ v ∈ check_719bc0378481_41.verbs, e.measure v check_719bc0378481_41.subject = .yes) ∧
    review check_719bc0378481_41 {e with outcome := f} = ((review check_719bc0378481_41 e).1, f check_719bc0378481_41.subject) :=
  ⟨recorded_iff check_719bc0378481_41 e, outcome_independent check_719bc0378481_41 e f⟩
example : tests check_719bc0378481_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第十五条（节选）　市、区人民政府和江北新区管理机构建立矛盾纠纷多元化解联席会议制度，加强对跨区域、跨部门、跨行业的矛盾纠纷联合调处，防止矛盾纠纷上行外溢。
工作措施与目标分列核对
-/
def check_5567adcc145b_15 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", ["建立"], "矛盾纠纷多元化解联席会议制度，加强对跨区域、跨部门、跨行业的矛盾纠纷联合调处，防止矛盾纠纷上行外溢"⟩
theorem rule_5567adcc145b_15 (e : Evidence) (f : String → Fact) :
    ((review check_5567adcc145b_15 e).1 = .recorded ↔
      check_5567adcc145b_15.verbs ≠ [] ∧ e.scope check_5567adcc145b_15.context = .yes ∧
      e.sameSubject check_5567adcc145b_15.subject = .yes ∧
      ∀ v ∈ check_5567adcc145b_15.verbs, e.measure v check_5567adcc145b_15.subject = .yes) ∧
    review check_5567adcc145b_15 {e with outcome := f} = ((review check_5567adcc145b_15 e).1, f check_5567adcc145b_15.subject) :=
  ⟨recorded_iff check_5567adcc145b_15 e, outcome_independent check_5567adcc145b_15 e f⟩
example : tests check_5567adcc145b_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第五十六条（节选）　鼓励科技型企业利用资本市场实现创新发展，支持科技型企业在多层次资本市场进行融资。
工作措施与目标分列核对
-/
def check_3287e27298cb_56 : Rule :=
  ⟨"", ["鼓励"], "科技型企业利用资本市场实现创新发展，支持科技型企业在多层次资本市场进行融资"⟩
theorem rule_3287e27298cb_56 (e : Evidence) (f : String → Fact) :
    ((review check_3287e27298cb_56 e).1 = .recorded ↔
      check_3287e27298cb_56.verbs ≠ [] ∧ e.scope check_3287e27298cb_56.context = .yes ∧
      e.sameSubject check_3287e27298cb_56.subject = .yes ∧
      ∀ v ∈ check_3287e27298cb_56.verbs, e.measure v check_3287e27298cb_56.subject = .yes) ∧
    review check_3287e27298cb_56 {e with outcome := f} = ((review check_3287e27298cb_56 e).1, f check_3287e27298cb_56.subject) :=
  ⟨recorded_iff check_3287e27298cb_56 e, outcome_independent check_3287e27298cb_56 e f⟩
example : tests check_3287e27298cb_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
