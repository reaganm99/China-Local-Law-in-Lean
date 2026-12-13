import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第七条（节选）　建立健全社区党组织、社区居（村）民委员会、业主委员会和物业服务企业议事协调机制，发挥社区党组织在基层社会治理中的领导作用。
地方行动与政策成效分开记录
-/
def check_80715d826da0_7 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "社区党组织、社区居（村）民委员会、业主委员会和物业服务企业议事协调机制，发挥社区党组织在基层社会治理中的领导作用"⟩
theorem rule_80715d826da0_7 (e : Evidence) (f : String → Fact) :
    ((review check_80715d826da0_7 e).1 = .recorded ↔
      check_80715d826da0_7.verbs ≠ [] ∧ e.scope check_80715d826da0_7.context = .yes ∧
      e.sameSubject check_80715d826da0_7.subject = .yes ∧
      ∀ v ∈ check_80715d826da0_7.verbs, e.measure v check_80715d826da0_7.subject = .yes) ∧
    review check_80715d826da0_7 {e with outcome := f} = ((review check_80715d826da0_7 e).1, f check_80715d826da0_7.subject) :=
  ⟨recorded_iff check_80715d826da0_7 e, outcome_independent check_80715d826da0_7 e f⟩
example : tests check_80715d826da0_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
原文节选
第四十条（节选）　加强出租汽车行业工会组织建设，推动出租汽车行业工会建立出租汽车客运经营者与驾驶员的协商协调机制，依法开展集体协商，维护驾驶员合法权益。
地方行动与政策成效分开记录
-/
def check_c6581baf50d3_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "出租汽车行业工会组织建设，推动出租汽车行业工会建立出租汽车客运经营者与驾驶员的协商协调机制，依法开展集体协商，维护驾驶员合法权益"⟩
theorem rule_c6581baf50d3_40 (e : Evidence) (f : String → Fact) :
    ((review check_c6581baf50d3_40 e).1 = .recorded ↔
      check_c6581baf50d3_40.verbs ≠ [] ∧ e.scope check_c6581baf50d3_40.context = .yes ∧
      e.sameSubject check_c6581baf50d3_40.subject = .yes ∧
      ∀ v ∈ check_c6581baf50d3_40.verbs, e.measure v check_c6581baf50d3_40.subject = .yes) ∧
    review check_c6581baf50d3_40 {e with outcome := f} = ((review check_c6581baf50d3_40 e).1, f check_c6581baf50d3_40.subject) :=
  ⟨recorded_iff check_c6581baf50d3_40 e, outcome_independent check_c6581baf50d3_40 e f⟩
example : tests check_c6581baf50d3_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第十条（节选）　建立健全河长制湖长制工作考核机制和部门间联动机制，统筹推进水资源保护、水空间管控、水污染防治、水环境治理、水生态修复等工作，维护河湖健康和安全，提升河湖综合功能。
地方行动与政策成效分开记录
-/
def check_1e49854159e3_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "河长制湖长制工作考核机制和部门间联动机制，统筹推进水资源保护、水空间管控、水污染防治、水环境治理、水生态修复等工作，维护河湖健康和安全，提升河湖综合功能"⟩
theorem rule_1e49854159e3_10 (e : Evidence) (f : String → Fact) :
    ((review check_1e49854159e3_10 e).1 = .recorded ↔
      check_1e49854159e3_10.verbs ≠ [] ∧ e.scope check_1e49854159e3_10.context = .yes ∧
      e.sameSubject check_1e49854159e3_10.subject = .yes ∧
      ∀ v ∈ check_1e49854159e3_10.verbs, e.measure v check_1e49854159e3_10.subject = .yes) ∧
    review check_1e49854159e3_10 {e with outcome := f} = ((review check_1e49854159e3_10 e).1, f check_1e49854159e3_10.subject) :=
  ⟨recorded_iff check_1e49854159e3_10 e, outcome_independent check_1e49854159e3_10 e f⟩
example : tests check_1e49854159e3_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第七条（节选）　本市设立淮海战役红色资源保护工作专家咨询委员会，为淮海战役红色资源保护工作提供咨询、论证、评审等专业支撑。
地方行动与政策成效分开记录
-/
def check_735915ceab09_7 : Rule :=
  ⟨"本市", ["设立"], "淮海战役红色资源保护工作专家咨询委员会，为淮海战役红色资源保护工作提供咨询、论证、评审等专业支撑"⟩
theorem rule_735915ceab09_7 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_7 e).1 = .recorded ↔
      check_735915ceab09_7.verbs ≠ [] ∧ e.scope check_735915ceab09_7.context = .yes ∧
      e.sameSubject check_735915ceab09_7.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_7.verbs, e.measure v check_735915ceab09_7.subject = .yes) ∧
    review check_735915ceab09_7 {e with outcome := f} = ((review check_735915ceab09_7 e).1, f check_735915ceab09_7.subject) :=
  ⟨recorded_iff check_735915ceab09_7 e, outcome_independent check_735915ceab09_7 e f⟩
example : tests check_735915ceab09_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第三十九条（节选）　推动区域宣传、党史、档案等部门和社科研究机构、党校（行政学院）、高等学校等，以及淮海战役红色资源相关管理单位，开展淮海战役红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升淮海战役红色文化的影响力。
地方行动与政策成效分开记录
-/
def check_735915ceab09_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域宣传、党史、档案等部门和社科研究机构、党校（行政学院）、高等学校等，以及淮海战役红色资源相关管理单位，开展淮海战役红色资源的理论研究，打造学术交流平台，共享理论阵地资源，合作举办学术研讨会，联合进行史料征集整理和专项课题研究，共同形成理论成果，提升淮海战役红色文化的影响力"⟩
theorem rule_735915ceab09_39 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_39 e).1 = .recorded ↔
      check_735915ceab09_39.verbs ≠ [] ∧ e.scope check_735915ceab09_39.context = .yes ∧
      e.sameSubject check_735915ceab09_39.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_39.verbs, e.measure v check_735915ceab09_39.subject = .yes) ∧
    review check_735915ceab09_39 {e with outcome := f} = ((review check_735915ceab09_39 e).1, f check_735915ceab09_39.subject) :=
  ⟨recorded_iff check_735915ceab09_39 e, outcome_independent check_735915ceab09_39 e f⟩
example : tests check_735915ceab09_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十条（节选）　推动区域淮海战役相关纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际业务交流。
地方行动与政策成效分开记录
-/
def check_735915ceab09_40 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域淮海战役相关纪念馆、档案馆、博物馆、美术馆、图书馆以及其他淮海战役红色资源收藏单位组建合作联盟，开展巡展联展，加强馆际业务交流"⟩
theorem rule_735915ceab09_40 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_40 e).1 = .recorded ↔
      check_735915ceab09_40.verbs ≠ [] ∧ e.scope check_735915ceab09_40.context = .yes ∧
      e.sameSubject check_735915ceab09_40.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_40.verbs, e.measure v check_735915ceab09_40.subject = .yes) ∧
    review check_735915ceab09_40 {e with outcome := f} = ((review check_735915ceab09_40 e).1, f check_735915ceab09_40.subject) :=
  ⟨recorded_iff check_735915ceab09_40 e, outcome_independent check_735915ceab09_40 e f⟩
example : tests check_735915ceab09_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十一条（节选）　推动区域宣传、文化和旅游（文物）、教育等部门和文艺表演团体、演出场所经营单位等加强淮海战役红色主题文艺作品的选题、培育、创作、传播等领域合作，共同打造有影响力的淮海战役红色文艺精品。
地方行动与政策成效分开记录
-/
def check_735915ceab09_41 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域宣传、文化和旅游（文物）、教育等部门和文艺表演团体、演出场所经营单位等加强淮海战役红色主题文艺作品的选题、培育、创作、传播等领域合作，共同打造有影响力的淮海战役红色文艺精品"⟩
theorem rule_735915ceab09_41 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_41 e).1 = .recorded ↔
      check_735915ceab09_41.verbs ≠ [] ∧ e.scope check_735915ceab09_41.context = .yes ∧
      e.sameSubject check_735915ceab09_41.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_41.verbs, e.measure v check_735915ceab09_41.subject = .yes) ∧
    review check_735915ceab09_41 {e with outcome := f} = ((review check_735915ceab09_41 e).1, f check_735915ceab09_41.subject) :=
  ⟨recorded_iff check_735915ceab09_41 e, outcome_independent check_735915ceab09_41 e f⟩
example : tests check_735915ceab09_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十二条（节选）　推动区域淮海战役红色旅游合作，依托淮海经济区文化旅游协同发展机制，丰富淮海战役红色旅游产品，共同开发淮海战役红色旅游线路，打造淮海战役红色旅游圈。
地方行动与政策成效分开记录
-/
def check_735915ceab09_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "区域淮海战役红色旅游合作，依托淮海经济区文化旅游协同发展机制，丰富淮海战役红色旅游产品，共同开发淮海战役红色旅游线路，打造淮海战役红色旅游圈"⟩
theorem rule_735915ceab09_42 (e : Evidence) (f : String → Fact) :
    ((review check_735915ceab09_42 e).1 = .recorded ↔
      check_735915ceab09_42.verbs ≠ [] ∧ e.scope check_735915ceab09_42.context = .yes ∧
      e.sameSubject check_735915ceab09_42.subject = .yes ∧
      ∀ v ∈ check_735915ceab09_42.verbs, e.measure v check_735915ceab09_42.subject = .yes) ∧
    review check_735915ceab09_42 {e with outcome := f} = ((review check_735915ceab09_42 e).1, f check_735915ceab09_42.subject) :=
  ⟨recorded_iff check_735915ceab09_42 e, outcome_independent check_735915ceab09_42 e f⟩
example : tests check_735915ceab09_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第四条（节选）　建立健全分类投放、分类收集、分类运输、分类处理体系，提高生活垃圾减量化、资源化、无害化水平。
地方行动与政策成效分开记录
-/
def check_ccf36245318f_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "分类投放、分类收集、分类运输、分类处理体系，提高生活垃圾减量化、资源化、无害化水平"⟩
theorem rule_ccf36245318f_4 (e : Evidence) (f : String → Fact) :
    ((review check_ccf36245318f_4 e).1 = .recorded ↔
      check_ccf36245318f_4.verbs ≠ [] ∧ e.scope check_ccf36245318f_4.context = .yes ∧
      e.sameSubject check_ccf36245318f_4.subject = .yes ∧
      ∀ v ∈ check_ccf36245318f_4.verbs, e.measure v check_ccf36245318f_4.subject = .yes) ∧
    review check_ccf36245318f_4 {e with outcome := f} = ((review check_ccf36245318f_4 e).1, f check_ccf36245318f_4.subject) :=
  ⟨recorded_iff check_ccf36245318f_4 e, outcome_independent check_ccf36245318f_4 e f⟩
example : tests check_ccf36245318f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第四条（节选）　建立以市场为导向、企事业单位为主体，政府推动、行业自律、社会参与相结合的质量促进共建机制。
地方行动与政策成效分开记录
-/
def check_aa4c9ac8c224_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "以市场为导向、企事业单位为主体，政府推动、行业自律、社会参与相结合的质量促进共建机制"⟩
theorem rule_aa4c9ac8c224_4 (e : Evidence) (f : String → Fact) :
    ((review check_aa4c9ac8c224_4 e).1 = .recorded ↔
      check_aa4c9ac8c224_4.verbs ≠ [] ∧ e.scope check_aa4c9ac8c224_4.context = .yes ∧
      e.sameSubject check_aa4c9ac8c224_4.subject = .yes ∧
      ∀ v ∈ check_aa4c9ac8c224_4.verbs, e.measure v check_aa4c9ac8c224_4.subject = .yes) ∧
    review check_aa4c9ac8c224_4 {e with outcome := f} = ((review check_aa4c9ac8c224_4 e).1, f check_aa4c9ac8c224_4.subject) :=
  ⟨recorded_iff check_aa4c9ac8c224_4 e, outcome_independent check_aa4c9ac8c224_4 e f⟩
example : tests check_aa4c9ac8c224_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十条（节选）　推行建设、勘察、设计、施工、监理等工程参建各方主体质量责任制度、项目负责人工程质量终身责任制度、竣工后永久性标牌制度。
地方行动与政策成效分开记录
-/
def check_aa4c9ac8c224_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "建设、勘察、设计、施工、监理等工程参建各方主体质量责任制度、项目负责人工程质量终身责任制度、竣工后永久性标牌制度"⟩
theorem rule_aa4c9ac8c224_20 (e : Evidence) (f : String → Fact) :
    ((review check_aa4c9ac8c224_20 e).1 = .recorded ↔
      check_aa4c9ac8c224_20.verbs ≠ [] ∧ e.scope check_aa4c9ac8c224_20.context = .yes ∧
      e.sameSubject check_aa4c9ac8c224_20.subject = .yes ∧
      ∀ v ∈ check_aa4c9ac8c224_20.verbs, e.measure v check_aa4c9ac8c224_20.subject = .yes) ∧
    review check_aa4c9ac8c224_20 {e with outcome := f} = ((review check_aa4c9ac8c224_20 e).1, f check_aa4c9ac8c224_20.subject) :=
  ⟨recorded_iff check_aa4c9ac8c224_20 e, outcome_independent check_aa4c9ac8c224_20 e f⟩
example : tests check_aa4c9ac8c224_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十二条（节选）　推行简政放权、放管结合、优化服务，在行政审批和政务服务运行模式、办事流程、窗口服务等方面，建立标准化服务和管理体系，实施不见面审批等便民审批方式。
地方行动与政策成效分开记录
-/
def check_aa4c9ac8c224_22 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "简政放权、放管结合、优化服务，在行政审批和政务服务运行模式、办事流程、窗口服务等方面，建立标准化服务和管理体系，实施不见面审批等便民审批方式"⟩
theorem rule_aa4c9ac8c224_22 (e : Evidence) (f : String → Fact) :
    ((review check_aa4c9ac8c224_22 e).1 = .recorded ↔
      check_aa4c9ac8c224_22.verbs ≠ [] ∧ e.scope check_aa4c9ac8c224_22.context = .yes ∧
      e.sameSubject check_aa4c9ac8c224_22.subject = .yes ∧
      ∀ v ∈ check_aa4c9ac8c224_22.verbs, e.measure v check_aa4c9ac8c224_22.subject = .yes) ∧
    review check_aa4c9ac8c224_22 {e with outcome := f} = ((review check_aa4c9ac8c224_22 e).1, f check_aa4c9ac8c224_22.subject) :=
  ⟨recorded_iff check_aa4c9ac8c224_22 e, outcome_independent check_aa4c9ac8c224_22 e f⟩
example : tests check_aa4c9ac8c224_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第三十七条（节选）　支持青年参与特色民俗、徐州方言、传统技艺、传统美食、历史故事等地方文化、非物质文化遗产资源的搜集、整理、展示和传播，阐释相关文化价值和精神内涵。
地方行动与政策成效分开记录
-/
def check_2dc5c7b23265_37 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "青年参与特色民俗、徐州方言、传统技艺、传统美食、历史故事等地方文化、非物质文化遗产资源的搜集、整理、展示和传播，阐释相关文化价值和精神内涵"⟩
theorem rule_2dc5c7b23265_37 (e : Evidence) (f : String → Fact) :
    ((review check_2dc5c7b23265_37 e).1 = .recorded ↔
      check_2dc5c7b23265_37.verbs ≠ [] ∧ e.scope check_2dc5c7b23265_37.context = .yes ∧
      e.sameSubject check_2dc5c7b23265_37.subject = .yes ∧
      ∀ v ∈ check_2dc5c7b23265_37.verbs, e.measure v check_2dc5c7b23265_37.subject = .yes) ∧
    review check_2dc5c7b23265_37 {e with outcome := f} = ((review check_2dc5c7b23265_37 e).1, f check_2dc5c7b23265_37.subject) :=
  ⟨recorded_iff check_2dc5c7b23265_37 e, outcome_independent check_2dc5c7b23265_37 e f⟩
example : tests check_2dc5c7b23265_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十四条（节选）　市人民政府与宿迁市人民政府协同推进水生态环境保护规划实施，确定统一的骆马湖水环境质量改善目标和相互衔接的工作措施。
地方行动与政策成效分开记录
-/
def check_1933e621584d_34 : Rule :=
  ⟨"市人民政府与宿迁市人民政府协同", ["推进"], "水生态环境保护规划实施，确定统一的骆马湖水环境质量改善目标和相互衔接的工作措施"⟩
theorem rule_1933e621584d_34 (e : Evidence) (f : String → Fact) :
    ((review check_1933e621584d_34 e).1 = .recorded ↔
      check_1933e621584d_34.verbs ≠ [] ∧ e.scope check_1933e621584d_34.context = .yes ∧
      e.sameSubject check_1933e621584d_34.subject = .yes ∧
      ∀ v ∈ check_1933e621584d_34.verbs, e.measure v check_1933e621584d_34.subject = .yes) ∧
    review check_1933e621584d_34 {e with outcome := f} = ((review check_1933e621584d_34 e).1, f check_1933e621584d_34.subject) :=
  ⟨recorded_iff check_1933e621584d_34 e, outcome_independent check_1933e621584d_34 e f⟩
example : tests check_1933e621584d_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三十五条（节选）　市人民政府与宿迁市人民政府协同推进骆马湖水环境基础设施建设，优化产业布局，共同推动骆马湖水环境保护和水生态修复。
地方行动与政策成效分开记录
-/
def check_1933e621584d_35 : Rule :=
  ⟨"市人民政府与宿迁市人民政府协同", ["推进"], "骆马湖水环境基础设施建设，优化产业布局，共同推动骆马湖水环境保护和水生态修复"⟩
theorem rule_1933e621584d_35 (e : Evidence) (f : String → Fact) :
    ((review check_1933e621584d_35 e).1 = .recorded ↔
      check_1933e621584d_35.verbs ≠ [] ∧ e.scope check_1933e621584d_35.context = .yes ∧
      e.sameSubject check_1933e621584d_35.subject = .yes ∧
      ∀ v ∈ check_1933e621584d_35.verbs, e.measure v check_1933e621584d_35.subject = .yes) ∧
    review check_1933e621584d_35 {e with outcome := f} = ((review check_1933e621584d_35 e).1, f check_1933e621584d_35.subject) :=
  ⟨recorded_iff check_1933e621584d_35 e, outcome_independent check_1933e621584d_35 e f⟩
example : tests check_1933e621584d_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
