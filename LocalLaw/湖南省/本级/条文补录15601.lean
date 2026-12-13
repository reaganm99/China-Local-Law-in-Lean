import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十条（节选）　开展外商投资股权投资企业合格境外有限合伙人试点。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "外商投资股权投资企业合格境外有限合伙人试点"⟩
theorem rule_d2f6b02d9abf_30 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_30 e).1 = .recorded ↔
      check_d2f6b02d9abf_30.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_30.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_30.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_30.verbs, e.measure v check_d2f6b02d9abf_30.subject = .yes) ∧
    review check_d2f6b02d9abf_30 {e with outcome := f} = ((review check_d2f6b02d9abf_30 e).1, f check_d2f6b02d9abf_30.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_30 e, outcome_independent check_d2f6b02d9abf_30 e f⟩
example : tests check_d2f6b02d9abf_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十六条（节选）　积极探索承接沿海产业转移的路径和模式，开展飞地经济合作，建立健全区域间互动合作和利益分享机制。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_36 : Rule :=
  ⟨"积极", ["探索"], "承接沿海产业转移的路径和模式，开展飞地经济合作，建立健全区域间互动合作和利益分享机制"⟩
theorem rule_d2f6b02d9abf_36 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_36 e).1 = .recorded ↔
      check_d2f6b02d9abf_36.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_36.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_36.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_36.verbs, e.measure v check_d2f6b02d9abf_36.subject = .yes) ∧
    review check_d2f6b02d9abf_36 {e with outcome := f} = ((review check_d2f6b02d9abf_36 e).1, f check_d2f6b02d9abf_36.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_36 e, outcome_independent check_d2f6b02d9abf_36 e f⟩
example : tests check_d2f6b02d9abf_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十九条（节选）　建立闭会期对接交流机制，促进对非务实合作。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "闭会期对接交流机制，促进对非务实合作"⟩
theorem rule_d2f6b02d9abf_39 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_39 e).1 = .recorded ↔
      check_d2f6b02d9abf_39.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_39.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_39.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_39.verbs, e.measure v check_d2f6b02d9abf_39.subject = .yes) ∧
    review check_d2f6b02d9abf_39 {e with outcome := f} = ((review check_d2f6b02d9abf_39 e).1, f check_d2f6b02d9abf_39.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_39 e, outcome_independent check_d2f6b02d9abf_39 e f⟩
example : tests check_d2f6b02d9abf_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十八条（节选）　建立畅通有效的政企沟通机制，采取多种方式及时听取市场主体的反映和诉求，建立企业诉求处理机制。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_48 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "畅通有效的政企沟通机制，采取多种方式及时听取市场主体的反映和诉求，建立企业诉求处理机制"⟩
theorem rule_d2f6b02d9abf_48 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_48 e).1 = .recorded ↔
      check_d2f6b02d9abf_48.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_48.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_48.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_48.verbs, e.measure v check_d2f6b02d9abf_48.subject = .yes) ∧
    review check_d2f6b02d9abf_48 {e with outcome := f} = ((review check_d2f6b02d9abf_48 e).1, f check_d2f6b02d9abf_48.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_48 e, outcome_independent check_d2f6b02d9abf_48 e f⟩
example : tests check_d2f6b02d9abf_48 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十九条（节选）　实行严格的知识产权保护制度，建立多元化知识产权争端解决与快速维权机制，完善行政保护与司法保护衔接机制。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_49 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "严格的知识产权保护制度，建立多元化知识产权争端解决与快速维权机制，完善行政保护与司法保护衔接机制"⟩
theorem rule_d2f6b02d9abf_49 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_49 e).1 = .recorded ↔
      check_d2f6b02d9abf_49.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_49.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_49.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_49.verbs, e.measure v check_d2f6b02d9abf_49.subject = .yes) ∧
    review check_d2f6b02d9abf_49 {e with outcome := f} = ((review check_d2f6b02d9abf_49 e).1, f check_d2f6b02d9abf_49.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_49 e, outcome_independent check_d2f6b02d9abf_49 e f⟩
example : tests check_d2f6b02d9abf_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十一条（节选）　推进城乡建设用地总量管理、科学配置、全面节约、高效利用。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_51 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推进"], "城乡建设用地总量管理、科学配置、全面节约、高效利用"⟩
theorem rule_d2f6b02d9abf_51 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_51 e).1 = .recorded ↔
      check_d2f6b02d9abf_51.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_51.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_51.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_51.verbs, e.measure v check_d2f6b02d9abf_51.subject = .yes) ∧
    review check_d2f6b02d9abf_51 {e with outcome := f} = ((review check_d2f6b02d9abf_51 e).1, f check_d2f6b02d9abf_51.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_51 e, outcome_independent check_d2f6b02d9abf_51 e f⟩
example : tests check_d2f6b02d9abf_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十五条（节选）　完善招商诚信制度，切实履行向投资者依法作出的政策承诺以及依法订立的各类合同。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "招商诚信制度，切实履行向投资者依法作出的政策承诺以及依法订立的各类合同"⟩
theorem rule_d2f6b02d9abf_55 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_55 e).1 = .recorded ↔
      check_d2f6b02d9abf_55.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_55.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_55.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_55.verbs, e.measure v check_d2f6b02d9abf_55.subject = .yes) ∧
    review check_d2f6b02d9abf_55 {e with outcome := f} = ((review check_d2f6b02d9abf_55 e).1, f check_d2f6b02d9abf_55.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_55 e, outcome_independent check_d2f6b02d9abf_55 e f⟩
example : tests check_d2f6b02d9abf_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十七条（节选）　实行基于监管对象信用状况以及风险程度的分级分类监管制度，推行守信激励和失信惩戒联动机制。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_57 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "基于监管对象信用状况以及风险程度的分级分类监管制度，推行守信激励和失信惩戒联动机制"⟩
theorem rule_d2f6b02d9abf_57 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_57 e).1 = .recorded ↔
      check_d2f6b02d9abf_57.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_57.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_57.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_57.verbs, e.measure v check_d2f6b02d9abf_57.subject = .yes) ∧
    review check_d2f6b02d9abf_57 {e with outcome := f} = ((review check_d2f6b02d9abf_57 e).1, f check_d2f6b02d9abf_57.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_57 e, outcome_independent check_d2f6b02d9abf_57 e f⟩
example : tests check_d2f6b02d9abf_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十九条（节选）　建立调解、仲裁、诉讼有序衔接的多元化商事纠纷解决机制，开展国际仲裁、商事调解服务，提升商事纠纷争议解决的国际化程度。
地方行动与政策成效分开记录
-/
def check_d2f6b02d9abf_59 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "调解、仲裁、诉讼有序衔接的多元化商事纠纷解决机制，开展国际仲裁、商事调解服务，提升商事纠纷争议解决的国际化程度"⟩
theorem rule_d2f6b02d9abf_59 (e : Evidence) (f : String → Fact) :
    ((review check_d2f6b02d9abf_59 e).1 = .recorded ↔
      check_d2f6b02d9abf_59.verbs ≠ [] ∧ e.scope check_d2f6b02d9abf_59.context = .yes ∧
      e.sameSubject check_d2f6b02d9abf_59.subject = .yes ∧
      ∀ v ∈ check_d2f6b02d9abf_59.verbs, e.measure v check_d2f6b02d9abf_59.subject = .yes) ∧
    review check_d2f6b02d9abf_59 {e with outcome := f} = ((review check_d2f6b02d9abf_59 e).1, f check_d2f6b02d9abf_59.subject) :=
  ⟨recorded_iff check_d2f6b02d9abf_59 e, outcome_independent check_d2f6b02d9abf_59 e f⟩
example : tests check_d2f6b02d9abf_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第三条（节选）　促进学生心理健康是全社会的共同责任，实行党委领导、政府主导、部门协作、家校协同、社会动员、全民参与的工作机制。
地方行动与政策成效分开记录
-/
def check_f33475c3527e_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["促进"], "学生心理健康是全社会的共同责任，实行党委领导、政府主导、部门协作、家校协同、社会动员、全民参与的工作机制"⟩
theorem rule_f33475c3527e_3 (e : Evidence) (f : String → Fact) :
    ((review check_f33475c3527e_3 e).1 = .recorded ↔
      check_f33475c3527e_3.verbs ≠ [] ∧ e.scope check_f33475c3527e_3.context = .yes ∧
      e.sameSubject check_f33475c3527e_3.subject = .yes ∧
      ∀ v ∈ check_f33475c3527e_3.verbs, e.measure v check_f33475c3527e_3.subject = .yes) ∧
    review check_f33475c3527e_3 {e with outcome := f} = ((review check_f33475c3527e_3 e).1, f check_f33475c3527e_3.subject) :=
  ⟨recorded_iff check_f33475c3527e_3 e, outcome_independent check_f33475c3527e_3 e f⟩
example : tests check_f33475c3527e_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第九条（节选）　乡镇农业技术推广机构实行县级人民政府农业技术推广行政部门和乡镇人民政府双重领导、以县为主的管理体制，确保农业技术推广工作顺利开展。
地方行动与政策成效分开记录
-/
def check_0850954ee4bd_9 : Rule :=
  ⟨"乡镇农业技术推广机构", ["实行"], "县级人民政府农业技术推广行政部门和乡镇人民政府双重领导、以县为主的管理体制，确保农业技术推广工作顺利开展"⟩
theorem rule_0850954ee4bd_9 (e : Evidence) (f : String → Fact) :
    ((review check_0850954ee4bd_9 e).1 = .recorded ↔
      check_0850954ee4bd_9.verbs ≠ [] ∧ e.scope check_0850954ee4bd_9.context = .yes ∧
      e.sameSubject check_0850954ee4bd_9.subject = .yes ∧
      ∀ v ∈ check_0850954ee4bd_9.verbs, e.measure v check_0850954ee4bd_9.subject = .yes) ∧
    review check_0850954ee4bd_9 {e with outcome := f} = ((review check_0850954ee4bd_9 e).1, f check_0850954ee4bd_9.subject) :=
  ⟨recorded_iff check_0850954ee4bd_9 e, outcome_independent check_0850954ee4bd_9 e f⟩
example : tests check_0850954ee4bd_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第三条（节选）　推广普通话和推行规范汉字是全社会的共同责任。
地方行动与政策成效分开记录
-/
def check_113011d98c25_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推广"], "普通话和推行规范汉字是全社会的共同责任"⟩
theorem rule_113011d98c25_3 (e : Evidence) (f : String → Fact) :
    ((review check_113011d98c25_3 e).1 = .recorded ↔
      check_113011d98c25_3.verbs ≠ [] ∧ e.scope check_113011d98c25_3.context = .yes ∧
      e.sameSubject check_113011d98c25_3.subject = .yes ∧
      ∀ v ∈ check_113011d98c25_3.verbs, e.measure v check_113011d98c25_3.subject = .yes) ∧
    review check_113011d98c25_3 {e with outcome := f} = ((review check_113011d98c25_3 e).1, f check_113011d98c25_3.subject) :=
  ⟨recorded_iff check_113011d98c25_3 e, outcome_independent check_113011d98c25_3 e f⟩
example : tests check_113011d98c25_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第九条（节选）　鼓励农业生产者采取种养结合、土壤改良、秸秆综合利用等良好农业生产措施。
地方行动与政策成效分开记录
-/
def check_08778ddacb4f_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "农业生产者采取种养结合、土壤改良、秸秆综合利用等良好农业生产措施"⟩
theorem rule_08778ddacb4f_9 (e : Evidence) (f : String → Fact) :
    ((review check_08778ddacb4f_9 e).1 = .recorded ↔
      check_08778ddacb4f_9.verbs ≠ [] ∧ e.scope check_08778ddacb4f_9.context = .yes ∧
      e.sameSubject check_08778ddacb4f_9.subject = .yes ∧
      ∀ v ∈ check_08778ddacb4f_9.verbs, e.measure v check_08778ddacb4f_9.subject = .yes) ∧
    review check_08778ddacb4f_9 {e with outcome := f} = ((review check_08778ddacb4f_9 e).1, f check_08778ddacb4f_9.subject) :=
  ⟨recorded_iff check_08778ddacb4f_9 e, outcome_independent check_08778ddacb4f_9 e f⟩
example : tests check_08778ddacb4f_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第七条（节选）　鼓励男女双方在结婚登记前自觉接受卫生指导、婚前卫生咨询；
地方行动与政策成效分开记录
-/
def check_d836c11ece02_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "男女双方在结婚登记前自觉接受卫生指导、婚前卫生咨询"⟩
theorem rule_d836c11ece02_7 (e : Evidence) (f : String → Fact) :
    ((review check_d836c11ece02_7 e).1 = .recorded ↔
      check_d836c11ece02_7.verbs ≠ [] ∧ e.scope check_d836c11ece02_7.context = .yes ∧
      e.sameSubject check_d836c11ece02_7.subject = .yes ∧
      ∀ v ∈ check_d836c11ece02_7.verbs, e.measure v check_d836c11ece02_7.subject = .yes) ∧
    review check_d836c11ece02_7 {e with outcome := f} = ((review check_d836c11ece02_7 e).1, f check_d836c11ece02_7.subject) :=
  ⟨recorded_iff check_d836c11ece02_7 e, outcome_independent check_d836c11ece02_7 e f⟩
example : tests check_d836c11ece02_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十四条（节选）　鼓励、引导单位实行消防安全标准化管理。
同一事项的两项地方行动记录
-/
def check_043552042f00_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "引导"], "单位实行消防安全标准化管理"⟩
theorem rule_043552042f00_14 (e : Evidence) (f : String → Fact) :
    ((review check_043552042f00_14 e).1 = .recorded ↔
      check_043552042f00_14.verbs ≠ [] ∧ e.scope check_043552042f00_14.context = .yes ∧
      e.sameSubject check_043552042f00_14.subject = .yes ∧
      ∀ v ∈ check_043552042f00_14.verbs, e.measure v check_043552042f00_14.subject = .yes) ∧
    review check_043552042f00_14 {e with outcome := f} = ((review check_043552042f00_14 e).1, f check_043552042f00_14.subject) :=
  ⟨recorded_iff check_043552042f00_14 e, outcome_independent check_043552042f00_14 e f⟩
example : tests check_043552042f00_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十二条（节选）　建立健全湘江流域用水总量控制、用水效率控制和水功能区限制纳污等水资源管理与保护制度。
地方行动与政策成效分开记录
-/
def check_e44140fc931c_12 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "湘江流域用水总量控制、用水效率控制和水功能区限制纳污等水资源管理与保护制度"⟩
theorem rule_e44140fc931c_12 (e : Evidence) (f : String → Fact) :
    ((review check_e44140fc931c_12 e).1 = .recorded ↔
      check_e44140fc931c_12.verbs ≠ [] ∧ e.scope check_e44140fc931c_12.context = .yes ∧
      e.sameSubject check_e44140fc931c_12.subject = .yes ∧
      ∀ v ∈ check_e44140fc931c_12.verbs, e.measure v check_e44140fc931c_12.subject = .yes) ∧
    review check_e44140fc931c_12 {e with outcome := f} = ((review check_e44140fc931c_12 e).1, f check_e44140fc931c_12.subject) :=
  ⟨recorded_iff check_e44140fc931c_12 e, outcome_independent check_e44140fc931c_12 e f⟩
example : tests check_e44140fc931c_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第三十一条（节选）　建立健全湘江流域重点水污染物排放总量控制、排污许可、水污染物排放监测和水环境质量监测等水环境保护制度。
地方行动与政策成效分开记录
-/
def check_e44140fc931c_31 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "湘江流域重点水污染物排放总量控制、排污许可、水污染物排放监测和水环境质量监测等水环境保护制度"⟩
theorem rule_e44140fc931c_31 (e : Evidence) (f : String → Fact) :
    ((review check_e44140fc931c_31 e).1 = .recorded ↔
      check_e44140fc931c_31.verbs ≠ [] ∧ e.scope check_e44140fc931c_31.context = .yes ∧
      e.sameSubject check_e44140fc931c_31.subject = .yes ∧
      ∀ v ∈ check_e44140fc931c_31.verbs, e.measure v check_e44140fc931c_31.subject = .yes) ∧
    review check_e44140fc931c_31 {e with outcome := f} = ((review check_e44140fc931c_31 e).1, f check_e44140fc931c_31.subject) :=
  ⟨recorded_iff check_e44140fc931c_31 e, outcome_independent check_e44140fc931c_31 e f⟩
example : tests check_e44140fc931c_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十条（节选）　鼓励省自然科学基金与有关省直单位、设区的市（自治州）以及科技领军企业等社会力量设立联合基金，共同资助自然科学研究项目。
地方行动与政策成效分开记录
-/
def check_93489db5f353_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "省自然科学基金与有关省直单位、设区的市（自治州）以及科技领军企业等社会力量设立联合基金，共同资助自然科学研究项目"⟩
theorem rule_93489db5f353_10 (e : Evidence) (f : String → Fact) :
    ((review check_93489db5f353_10 e).1 = .recorded ↔
      check_93489db5f353_10.verbs ≠ [] ∧ e.scope check_93489db5f353_10.context = .yes ∧
      e.sameSubject check_93489db5f353_10.subject = .yes ∧
      ∀ v ∈ check_93489db5f353_10.verbs, e.measure v check_93489db5f353_10.subject = .yes) ∧
    review check_93489db5f353_10 {e with outcome := f} = ((review check_93489db5f353_10 e).1, f check_93489db5f353_10.subject) :=
  ⟨recorded_iff check_93489db5f353_10 e, outcome_independent check_93489db5f353_10 e f⟩
example : tests check_93489db5f353_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十八条（节选）　加大对重点领域和新兴领域科技创新的支持力度，围绕现代石化、绿色矿业、食品加工、轻工纺织、工程机械、轨道交通装备、现代农业、文化旅游、数字产业、新能源、大健康、空天海洋产业、人工智能、生命工程、量子科技、新材料等领域，支持高等学校、科学技术研究开发机构、企业开展重点领域和新兴领域创新合作，推动新技术、新产品应用。
地方行动与政策成效分开记录
-/
def check_93489db5f353_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加大"], "对重点领域和新兴领域科技创新的支持力度，围绕现代石化、绿色矿业、食品加工、轻工纺织、工程机械、轨道交通装备、现代农业、文化旅游、数字产业、新能源、大健康、空天海洋产业、人工智能、生命工程、量子科技、新材料等领域，支持高等学校、科学技术研究开发机构、企业开展重点领域和新兴领域创新合作，推动新技术、新产品应用"⟩
theorem rule_93489db5f353_18 (e : Evidence) (f : String → Fact) :
    ((review check_93489db5f353_18 e).1 = .recorded ↔
      check_93489db5f353_18.verbs ≠ [] ∧ e.scope check_93489db5f353_18.context = .yes ∧
      e.sameSubject check_93489db5f353_18.subject = .yes ∧
      ∀ v ∈ check_93489db5f353_18.verbs, e.measure v check_93489db5f353_18.subject = .yes) ∧
    review check_93489db5f353_18 {e with outcome := f} = ((review check_93489db5f353_18 e).1, f check_93489db5f353_18.subject) :=
  ⟨recorded_iff check_93489db5f353_18 e, outcome_independent check_93489db5f353_18 e f⟩
example : tests check_93489db5f353_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第三十条（节选）　建立健全规范性文件备案审查评价机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治政府建设评价内容。
地方行动与政策成效分开记录
-/
def check_2c926628545b_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "规范性文件备案审查评价机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治政府建设评价内容"⟩
theorem rule_2c926628545b_30 (e : Evidence) (f : String → Fact) :
    ((review check_2c926628545b_30 e).1 = .recorded ↔
      check_2c926628545b_30.verbs ≠ [] ∧ e.scope check_2c926628545b_30.context = .yes ∧
      e.sameSubject check_2c926628545b_30.subject = .yes ∧
      ∀ v ∈ check_2c926628545b_30.verbs, e.measure v check_2c926628545b_30.subject = .yes) ∧
    review check_2c926628545b_30 {e with outcome := f} = ((review check_2c926628545b_30 e).1, f check_2c926628545b_30.subject) :=
  ⟨recorded_iff check_2c926628545b_30 e, outcome_independent check_2c926628545b_30 e f⟩
example : tests check_2c926628545b_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第三十五条（节选）　鼓励优质平台科技资源有偿开放共享，提升创新平台发展水平，促进通用航空科学技术发展。
地方行动与政策成效分开记录
-/
def check_32d2c9be3bea_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "优质平台科技资源有偿开放共享，提升创新平台发展水平，促进通用航空科学技术发展"⟩
theorem rule_32d2c9be3bea_35 (e : Evidence) (f : String → Fact) :
    ((review check_32d2c9be3bea_35 e).1 = .recorded ↔
      check_32d2c9be3bea_35.verbs ≠ [] ∧ e.scope check_32d2c9be3bea_35.context = .yes ∧
      e.sameSubject check_32d2c9be3bea_35.subject = .yes ∧
      ∀ v ∈ check_32d2c9be3bea_35.verbs, e.measure v check_32d2c9be3bea_35.subject = .yes) ∧
    review check_32d2c9be3bea_35 {e with outcome := f} = ((review check_32d2c9be3bea_35 e).1, f check_32d2c9be3bea_35.subject) :=
  ⟨recorded_iff check_32d2c9be3bea_35 e, outcome_independent check_32d2c9be3bea_35 e f⟩
example : tests check_32d2c9be3bea_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
