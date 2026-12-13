import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第八条（节选）　中心城区内山体实行分级保护，根据区域位置、生态功能、文化价值、城市景观、公园绿地等要素，将保护山体划分为一级保护和二级保护。
制度和政策行动的记录与成效分核
-/
def check_3672ba66ac04_8 : Rule :=
  ⟨"中心城区内山体", ["实行"], "分级保护，根据区域位置、生态功能、文化价值、城市景观、公园绿地等要素，将保护山体划分为一级保护和二级保护"⟩
theorem rule_3672ba66ac04_8 (e : Evidence) (f : String → Fact) :
    ((review check_3672ba66ac04_8 e).1 = .recorded ↔
      check_3672ba66ac04_8.verbs ≠ [] ∧ e.scope check_3672ba66ac04_8.context = .yes ∧
      e.sameSubject check_3672ba66ac04_8.subject = .yes ∧
      ∀ v ∈ check_3672ba66ac04_8.verbs, e.measure v check_3672ba66ac04_8.subject = .yes) ∧
    review check_3672ba66ac04_8 {e with outcome := f} = ((review check_3672ba66ac04_8 e).1, f check_3672ba66ac04_8.subject) :=
  ⟨recorded_iff check_3672ba66ac04_8 e, outcome_independent check_3672ba66ac04_8 e f⟩
example : tests check_3672ba66ac04_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第二十二条（节选）　早、夜市和其他集贸市场的管理单位或者主办单位，实行开、闭市全程保洁，保持场内和周围环境整洁，并按照垃圾日产生量设置垃圾收集容器，做到垃圾日产日清。
制度和政策行动的记录与成效分核
-/
def check_706c2240a204_22 : Rule :=
  ⟨"早、夜市和其他集贸市场的管理单位或者主办单位，", ["实行"], "开、闭市全程保洁，保持场内和周围环境整洁，并按照垃圾日产生量设置垃圾收集容器，做到垃圾日产日清"⟩
theorem rule_706c2240a204_22 (e : Evidence) (f : String → Fact) :
    ((review check_706c2240a204_22 e).1 = .recorded ↔
      check_706c2240a204_22.verbs ≠ [] ∧ e.scope check_706c2240a204_22.context = .yes ∧
      e.sameSubject check_706c2240a204_22.subject = .yes ∧
      ∀ v ∈ check_706c2240a204_22.verbs, e.measure v check_706c2240a204_22.subject = .yes) ∧
    review check_706c2240a204_22 {e with outcome := f} = ((review check_706c2240a204_22 e).1, f check_706c2240a204_22.subject) :=
  ⟨recorded_iff check_706c2240a204_22 e, outcome_independent check_706c2240a204_22 e f⟩
example : tests check_706c2240a204_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第六条（节选）　工会、共青团、妇联、残联、工商联以及其他社会组织，协助人民政府开展促进就业工作，引导和帮助劳动者实现就业，依法维护劳动者的劳动权利。
制度和政策行动的记录与成效分核
-/
def check_95bc22e31300_6 : Rule :=
  ⟨"工会、共青团、妇联、残联、工商联以及其他社会组织，协助人民政府", ["开展"], "促进就业工作，引导和帮助劳动者实现就业，依法维护劳动者的劳动权利"⟩
theorem rule_95bc22e31300_6 (e : Evidence) (f : String → Fact) :
    ((review check_95bc22e31300_6 e).1 = .recorded ↔
      check_95bc22e31300_6.verbs ≠ [] ∧ e.scope check_95bc22e31300_6.context = .yes ∧
      e.sameSubject check_95bc22e31300_6.subject = .yes ∧
      ∀ v ∈ check_95bc22e31300_6.verbs, e.measure v check_95bc22e31300_6.subject = .yes) ∧
    review check_95bc22e31300_6 {e with outcome := f} = ((review check_95bc22e31300_6 e).1, f check_95bc22e31300_6.subject) :=
  ⟨recorded_iff check_95bc22e31300_6 e, outcome_independent check_95bc22e31300_6 e f⟩
example : tests check_95bc22e31300_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十七条（节选）　市精神文明建设指导委员会办事机构会同新闻媒体及有关部门设立不文明行为曝光平台，对社会反响强烈、群众反映集中、造成恶劣社会影响的不文明行为依法予以曝光。
制度和政策行动的记录与成效分核
-/
def check_757fea11c5aa_27 : Rule :=
  ⟨"市精神文明建设指导委员会办事机构会同新闻媒体及有关部门", ["设立"], "不文明行为曝光平台，对社会反响强烈、群众反映集中、造成恶劣社会影响的不文明行为依法予以曝光"⟩
theorem rule_757fea11c5aa_27 (e : Evidence) (f : String → Fact) :
    ((review check_757fea11c5aa_27 e).1 = .recorded ↔
      check_757fea11c5aa_27.verbs ≠ [] ∧ e.scope check_757fea11c5aa_27.context = .yes ∧
      e.sameSubject check_757fea11c5aa_27.subject = .yes ∧
      ∀ v ∈ check_757fea11c5aa_27.verbs, e.measure v check_757fea11c5aa_27.subject = .yes) ∧
    review check_757fea11c5aa_27 {e with outcome := f} = ((review check_757fea11c5aa_27 e).1, f check_757fea11c5aa_27.subject) :=
  ⟨recorded_iff check_757fea11c5aa_27 e, outcome_independent check_757fea11c5aa_27 e f⟩
example : tests check_757fea11c5aa_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第十二条（节选）　有效管控农用地和城市建设用地土壤环境风险，开展土壤环境基础调查，实施土壤监测，污染治理与修复。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_12 : Rule :=
  ⟨"有效管控农用地和城市建设用地土壤环境风险，", ["开展"], "土壤环境基础调查，实施土壤监测，污染治理与修复"⟩
theorem rule_bc8565d3c73d_12 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_12 e).1 = .recorded ↔
      check_bc8565d3c73d_12.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_12.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_12.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_12.verbs, e.measure v check_bc8565d3c73d_12.subject = .yes) ∧
    review check_bc8565d3c73d_12 {e with outcome := f} = ((review check_bc8565d3c73d_12 e).1, f check_bc8565d3c73d_12.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_12 e, outcome_independent check_bc8565d3c73d_12 e f⟩
example : tests check_bc8565d3c73d_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十一条（节选）　巩固国家森林城市、国家园林城市创建成果，综合整治城市环境，完善市政基础设施建设，提升城市环境宜居度。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_21 : Rule :=
  ⟨"巩固国家森林城市、国家园林城市创建成果，综合整治城市环境，", ["完善"], "市政基础设施建设，提升城市环境宜居度"⟩
theorem rule_bc8565d3c73d_21 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_21 e).1 = .recorded ↔
      check_bc8565d3c73d_21.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_21.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_21.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_21.verbs, e.measure v check_bc8565d3c73d_21.subject = .yes) ∧
    review check_bc8565d3c73d_21 {e with outcome := f} = ((review check_bc8565d3c73d_21 e).1, f check_bc8565d3c73d_21.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_21 e, outcome_independent check_bc8565d3c73d_21 e f⟩
example : tests check_bc8565d3c73d_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十九条（节选）　净化农产品产地环境，推进优质特色农产品种植规模化、标准化、产业化，实施农村一二三产业融合发展。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_29 : Rule :=
  ⟨"净化农产品产地环境，", ["推进"], "优质特色农产品种植规模化、标准化、产业化，实施农村一二三产业融合发展"⟩
theorem rule_bc8565d3c73d_29 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_29 e).1 = .recorded ↔
      check_bc8565d3c73d_29.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_29.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_29.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_29.verbs, e.measure v check_bc8565d3c73d_29.subject = .yes) ∧
    review check_bc8565d3c73d_29 {e with outcome := f} = ((review check_bc8565d3c73d_29 e).1, f check_bc8565d3c73d_29.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_29 e, outcome_independent check_bc8565d3c73d_29 e f⟩
example : tests check_bc8565d3c73d_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十条（节选）　依托“山水林泉洞”、冰雪和红色旅游等资源，改善基础设施，提升旅游服务能力，完善旅游要素链接。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_30 : Rule :=
  ⟨"依托“山水林泉洞”、冰雪和红色旅游等资源，改善基础设施，提升旅游服务能力，", ["完善"], "旅游要素链接"⟩
theorem rule_bc8565d3c73d_30 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_30 e).1 = .recorded ↔
      check_bc8565d3c73d_30.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_30.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_30.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_30.verbs, e.measure v check_bc8565d3c73d_30.subject = .yes) ∧
    review check_bc8565d3c73d_30 {e with outcome := f} = ((review check_bc8565d3c73d_30 e).1, f check_bc8565d3c73d_30.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_30 e, outcome_independent check_bc8565d3c73d_30 e f⟩
example : tests check_bc8565d3c73d_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十一条（节选）　合理规划生态旅游资源，发展生态旅游，实行生态旅游与扶贫开发、美丽乡村建设相融合。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_31 : Rule :=
  ⟨"合理规划生态旅游资源，发展生态旅游，", ["实行"], "生态旅游与扶贫开发、美丽乡村建设相融合"⟩
theorem rule_bc8565d3c73d_31 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_31 e).1 = .recorded ↔
      check_bc8565d3c73d_31.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_31.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_31.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_31.verbs, e.measure v check_bc8565d3c73d_31.subject = .yes) ∧
    review check_bc8565d3c73d_31 {e with outcome := f} = ((review check_bc8565d3c73d_31 e).1, f check_bc8565d3c73d_31.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_31 e, outcome_independent check_bc8565d3c73d_31 e f⟩
example : tests check_bc8565d3c73d_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十七条（节选）　在全社会倡导简约适度、绿色低碳的生活方式，反对奢侈浪费和不合理消费。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_37 : Rule :=
  ⟨"在全社会", ["倡导"], "简约适度、绿色低碳的生活方式，反对奢侈浪费和不合理消费"⟩
theorem rule_bc8565d3c73d_37 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_37 e).1 = .recorded ↔
      check_bc8565d3c73d_37.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_37.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_37.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_37.verbs, e.measure v check_bc8565d3c73d_37.subject = .yes) ∧
    review check_bc8565d3c73d_37 {e with outcome := f} = ((review check_bc8565d3c73d_37 e).1, f check_bc8565d3c73d_37.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_37 e, outcome_independent check_bc8565d3c73d_37 e f⟩
example : tests check_bc8565d3c73d_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十三条（节选）　强化绿色发展导向，按照国家绿色产业相关规定，结合本地实际，确定符合生态建设要求的建设项目。
制度和政策行动的记录与成效分核
-/
def check_bc8565d3c73d_53 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["强化"], "绿色发展导向，按照国家绿色产业相关规定，结合本地实际，确定符合生态建设要求的建设项目"⟩
theorem rule_bc8565d3c73d_53 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_53 e).1 = .recorded ↔
      check_bc8565d3c73d_53.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_53.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_53.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_53.verbs, e.measure v check_bc8565d3c73d_53.subject = .yes) ∧
    review check_bc8565d3c73d_53 {e with outcome := f} = ((review check_bc8565d3c73d_53 e).1, f check_bc8565d3c73d_53.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_53 e, outcome_independent check_bc8565d3c73d_53 e f⟩
example : tests check_bc8565d3c73d_53 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第四条（节选）　我市科学技术进步要面向经济建设和社会发展，坚持依靠科学技术进步，振兴本溪经济。
制度和政策行动的记录与成效分核
-/
def check_01507dc4aa16_4 : Rule :=
  ⟨"我市科学技术进步要面向经济建设和社会发展，", ["坚持"], "依靠科学技术进步，振兴本溪经济"⟩
theorem rule_01507dc4aa16_4 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_4 e).1 = .recorded ↔
      check_01507dc4aa16_4.verbs ≠ [] ∧ e.scope check_01507dc4aa16_4.context = .yes ∧
      e.sameSubject check_01507dc4aa16_4.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_4.verbs, e.measure v check_01507dc4aa16_4.subject = .yes) ∧
    review check_01507dc4aa16_4 {e with outcome := f} = ((review check_01507dc4aa16_4 e).1, f check_01507dc4aa16_4.subject) :=
  ⟨recorded_iff check_01507dc4aa16_4 e, outcome_independent check_01507dc4aa16_4 e f⟩
example : tests check_01507dc4aa16_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十一条（节选）　对红色资源名录实行动态调整。
制度和政策行动的记录与成效分核
-/
def check_1358dffe842e_11 : Rule :=
  ⟨"对红色资源名录", ["实行"], "动态调整"⟩
theorem rule_1358dffe842e_11 (e : Evidence) (f : String → Fact) :
    ((review check_1358dffe842e_11 e).1 = .recorded ↔
      check_1358dffe842e_11.verbs ≠ [] ∧ e.scope check_1358dffe842e_11.context = .yes ∧
      e.sameSubject check_1358dffe842e_11.subject = .yes ∧
      ∀ v ∈ check_1358dffe842e_11.verbs, e.measure v check_1358dffe842e_11.subject = .yes) ∧
    review check_1358dffe842e_11 {e with outcome := f} = ((review check_1358dffe842e_11 e).1, f check_1358dffe842e_11.subject) :=
  ⟨recorded_iff check_1358dffe842e_11 e, outcome_independent check_1358dffe842e_11 e f⟩
example : tests check_1358dffe842e_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十五条（节选）　发掘本溪湖工业遗产群红色革命文化、劳模文化等，搜集整理各时期档案资料，建立革命史实陈列馆，开展红色革命教育和弘扬劳模精神。
制度和政策行动的记录与成效分核
-/
def check_316188302870_25 : Rule :=
  ⟨"发掘本溪湖工业遗产群红色革命文化、劳模文化等，搜集整理各时期档案资料，", ["建立"], "革命史实陈列馆，开展红色革命教育和弘扬劳模精神"⟩
theorem rule_316188302870_25 (e : Evidence) (f : String → Fact) :
    ((review check_316188302870_25 e).1 = .recorded ↔
      check_316188302870_25.verbs ≠ [] ∧ e.scope check_316188302870_25.context = .yes ∧
      e.sameSubject check_316188302870_25.subject = .yes ∧
      ∀ v ∈ check_316188302870_25.verbs, e.measure v check_316188302870_25.subject = .yes) ∧
    review check_316188302870_25 {e with outcome := f} = ((review check_316188302870_25 e).1, f check_316188302870_25.subject) :=
  ⟨recorded_iff check_316188302870_25 e, outcome_independent check_316188302870_25 e f⟩
example : tests check_316188302870_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
