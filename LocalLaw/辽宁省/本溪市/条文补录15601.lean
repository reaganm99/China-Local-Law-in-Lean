import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十三条（节选）　完善鼓励创业的政策扶持体系，改善创业环境，降低创业成本，为中小企业以及创业人员提供融资、劳动用工、社会保障等方面的政策支持和服务。
地方行动与政策成效分开记录
-/
def check_3f46e00aabba_13 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "鼓励创业的政策扶持体系，改善创业环境，降低创业成本，为中小企业以及创业人员提供融资、劳动用工、社会保障等方面的政策支持和服务"⟩
theorem rule_3f46e00aabba_13 (e : Evidence) (f : String → Fact) :
    ((review check_3f46e00aabba_13 e).1 = .recorded ↔
      check_3f46e00aabba_13.verbs ≠ [] ∧ e.scope check_3f46e00aabba_13.context = .yes ∧
      e.sameSubject check_3f46e00aabba_13.subject = .yes ∧
      ∀ v ∈ check_3f46e00aabba_13.verbs, e.measure v check_3f46e00aabba_13.subject = .yes) ∧
    review check_3f46e00aabba_13 {e with outcome := f} = ((review check_3f46e00aabba_13 e).1, f check_3f46e00aabba_13.subject) :=
  ⟨recorded_iff check_3f46e00aabba_13 e, outcome_independent check_3f46e00aabba_13 e f⟩
example : tests check_3f46e00aabba_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文节选
第三十一条（节选）　积极发展智慧交通系统，提高交通效率和管理水平，为公众出行提供便捷服务和有力的安全保障。
地方行动与政策成效分开记录
-/
def check_85417078c8b3_31 : Rule :=
  ⟨"积极", ["发展"], "智慧交通系统，提高交通效率和管理水平，为公众出行提供便捷服务和有力的安全保障"⟩
theorem rule_85417078c8b3_31 (e : Evidence) (f : String → Fact) :
    ((review check_85417078c8b3_31 e).1 = .recorded ↔
      check_85417078c8b3_31.verbs ≠ [] ∧ e.scope check_85417078c8b3_31.context = .yes ∧
      e.sameSubject check_85417078c8b3_31.subject = .yes ∧
      ∀ v ∈ check_85417078c8b3_31.verbs, e.measure v check_85417078c8b3_31.subject = .yes) ∧
    review check_85417078c8b3_31 {e with outcome := f} = ((review check_85417078c8b3_31 e).1, f check_85417078c8b3_31.subject) :=
  ⟨recorded_iff check_85417078c8b3_31 e, outcome_independent check_85417078c8b3_31 e f⟩
example : tests check_85417078c8b3_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第六条（节选）　实行采伐限额五年总额控制。
地方行动与政策成效分开记录
-/
def check_fcf47e6b22a1_6 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "采伐限额五年总额控制"⟩
theorem rule_fcf47e6b22a1_6 (e : Evidence) (f : String → Fact) :
    ((review check_fcf47e6b22a1_6 e).1 = .recorded ↔
      check_fcf47e6b22a1_6.verbs ≠ [] ∧ e.scope check_fcf47e6b22a1_6.context = .yes ∧
      e.sameSubject check_fcf47e6b22a1_6.subject = .yes ∧
      ∀ v ∈ check_fcf47e6b22a1_6.verbs, e.measure v check_fcf47e6b22a1_6.subject = .yes) ∧
    review check_fcf47e6b22a1_6 {e with outcome := f} = ((review check_fcf47e6b22a1_6 e).1, f check_fcf47e6b22a1_6.subject) :=
  ⟨recorded_iff check_fcf47e6b22a1_6 e, outcome_independent check_fcf47e6b22a1_6 e f⟩
example : tests check_fcf47e6b22a1_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十条（节选）　加强城区、中心镇建设，优化城镇功能、完善城乡布局、提高城镇综合承载能力、国土空间利用效率。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "城区、中心镇建设，优化城镇功能、完善城乡布局、提高城镇综合承载能力、国土空间利用效率"⟩
theorem rule_bc8565d3c73d_20 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_20 e).1 = .recorded ↔
      check_bc8565d3c73d_20.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_20.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_20.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_20.verbs, e.measure v check_bc8565d3c73d_20.subject = .yes) ∧
    review check_bc8565d3c73d_20 {e with outcome := f} = ((review check_bc8565d3c73d_20 e).1, f check_bc8565d3c73d_20.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_20 e, outcome_independent check_bc8565d3c73d_20 e f⟩
example : tests check_bc8565d3c73d_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第二十七条（节选）　鼓励支持钢铁冶金、钢铁深加工、装备制造、生物医药、火电、矿山等行业改造升级，提升精深加工水平。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_27 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "支持钢铁冶金、钢铁深加工、装备制造、生物医药、火电、矿山等行业改造升级，提升精深加工水平"⟩
theorem rule_bc8565d3c73d_27 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_27 e).1 = .recorded ↔
      check_bc8565d3c73d_27.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_27.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_27.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_27.verbs, e.measure v check_bc8565d3c73d_27.subject = .yes) ∧
    review check_bc8565d3c73d_27 {e with outcome := f} = ((review check_bc8565d3c73d_27 e).1, f check_bc8565d3c73d_27.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_27 e, outcome_independent check_bc8565d3c73d_27 e f⟩
example : tests check_bc8565d3c73d_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第三十八条（节选）　开展创建节约型机关、绿色家庭、绿色学校、绿色社区、绿色商场等活动。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_38 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["开展"], "创建节约型机关、绿色家庭、绿色学校、绿色社区、绿色商场等活动"⟩
theorem rule_bc8565d3c73d_38 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_38 e).1 = .recorded ↔
      check_bc8565d3c73d_38.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_38.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_38.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_38.verbs, e.measure v check_bc8565d3c73d_38.subject = .yes) ∧
    review check_bc8565d3c73d_38 {e with outcome := f} = ((review check_bc8565d3c73d_38 e).1, f check_bc8565d3c73d_38.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_38 e, outcome_independent check_bc8565d3c73d_38 e f⟩
example : tests check_bc8565d3c73d_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十三条（节选）　建立生态立市信息发布和共享平台，定期向社会发布本行政区域生态立市重大决策、评价情况，公布相关信息。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_43 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "生态立市信息发布和共享平台，定期向社会发布本行政区域生态立市重大决策、评价情况，公布相关信息"⟩
theorem rule_bc8565d3c73d_43 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_43 e).1 = .recorded ↔
      check_bc8565d3c73d_43.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_43.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_43.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_43.verbs, e.measure v check_bc8565d3c73d_43.subject = .yes) ∧
    review check_bc8565d3c73d_43 {e with outcome := f} = ((review check_bc8565d3c73d_43 e).1, f check_bc8565d3c73d_43.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_43 e, outcome_independent check_bc8565d3c73d_43 e f⟩
example : tests check_bc8565d3c73d_43 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十四条（节选）　建立生态立市公众参与制度，保障公众参与权，鼓励和引导公民、法人及其他组织参与生态立市建设。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_44 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "生态立市公众参与制度，保障公众参与权，鼓励和引导公民、法人及其他组织参与生态立市建设"⟩
theorem rule_bc8565d3c73d_44 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_44 e).1 = .recorded ↔
      check_bc8565d3c73d_44.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_44.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_44.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_44.verbs, e.measure v check_bc8565d3c73d_44.subject = .yes) ∧
    review check_bc8565d3c73d_44 {e with outcome := f} = ((review check_bc8565d3c73d_44 e).1, f check_bc8565d3c73d_44.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_44 e, outcome_independent check_bc8565d3c73d_44 e f⟩
example : tests check_bc8565d3c73d_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十四条（节选）　建立跨界污染联防联控机制，实行跨区域、跨部门的环境信息沟通机制。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_54 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "跨界污染联防联控机制，实行跨区域、跨部门的环境信息沟通机制"⟩
theorem rule_bc8565d3c73d_54 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_54 e).1 = .recorded ↔
      check_bc8565d3c73d_54.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_54.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_54.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_54.verbs, e.measure v check_bc8565d3c73d_54.subject = .yes) ∧
    review check_bc8565d3c73d_54 {e with outcome := f} = ((review check_bc8565d3c73d_54 e).1, f check_bc8565d3c73d_54.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_54 e, outcome_independent check_bc8565d3c73d_54 e f⟩
example : tests check_bc8565d3c73d_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第五十五条（节选）　推行环境污染治理、环境监测、运行维护等社会化第三方专业服务制度。
地方行动与政策成效分开记录
-/
def check_bc8565d3c73d_55 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "环境污染治理、环境监测、运行维护等社会化第三方专业服务制度"⟩
theorem rule_bc8565d3c73d_55 (e : Evidence) (f : String → Fact) :
    ((review check_bc8565d3c73d_55 e).1 = .recorded ↔
      check_bc8565d3c73d_55.verbs ≠ [] ∧ e.scope check_bc8565d3c73d_55.context = .yes ∧
      e.sameSubject check_bc8565d3c73d_55.subject = .yes ∧
      ∀ v ∈ check_bc8565d3c73d_55.verbs, e.measure v check_bc8565d3c73d_55.subject = .yes) ∧
    review check_bc8565d3c73d_55 {e with outcome := f} = ((review check_bc8565d3c73d_55 e).1, f check_bc8565d3c73d_55.subject) :=
  ⟨recorded_iff check_bc8565d3c73d_55 e, outcome_independent check_bc8565d3c73d_55 e f⟩
example : tests check_bc8565d3c73d_55 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十九条（节选）　建立高新技术产业开发区、科技园、软件园等创新园区，健全创新园区的研发、检测、孵化器、科技金融、基础数据库等创新平台，使其发展为高新技术及其产业的重要基地。
地方行动与政策成效分开记录
-/
def check_01507dc4aa16_19 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "高新技术产业开发区、科技园、软件园等创新园区，健全创新园区的研发、检测、孵化器、科技金融、基础数据库等创新平台，使其发展为高新技术及其产业的重要基地"⟩
theorem rule_01507dc4aa16_19 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_19 e).1 = .recorded ↔
      check_01507dc4aa16_19.verbs ≠ [] ∧ e.scope check_01507dc4aa16_19.context = .yes ∧
      e.sameSubject check_01507dc4aa16_19.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_19.verbs, e.measure v check_01507dc4aa16_19.subject = .yes) ∧
    review check_01507dc4aa16_19 {e with outcome := f} = ((review check_01507dc4aa16_19 e).1, f check_01507dc4aa16_19.subject) :=
  ⟨recorded_iff check_01507dc4aa16_19 e, outcome_independent check_01507dc4aa16_19 e f⟩
example : tests check_01507dc4aa16_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十七条（节选）　大力发展民营科学技术企业，并加强宏观调控，为民营科学技术企业发展创造良好的社会环境。
地方行动与政策成效分开记录
-/
def check_01507dc4aa16_27 : Rule :=
  ⟨"大力", ["发展"], "民营科学技术企业，并加强宏观调控，为民营科学技术企业发展创造良好的社会环境"⟩
theorem rule_01507dc4aa16_27 (e : Evidence) (f : String → Fact) :
    ((review check_01507dc4aa16_27 e).1 = .recorded ↔
      check_01507dc4aa16_27.verbs ≠ [] ∧ e.scope check_01507dc4aa16_27.context = .yes ∧
      e.sameSubject check_01507dc4aa16_27.subject = .yes ∧
      ∀ v ∈ check_01507dc4aa16_27.verbs, e.measure v check_01507dc4aa16_27.subject = .yes) ∧
    review check_01507dc4aa16_27 {e with outcome := f} = ((review check_01507dc4aa16_27 e).1, f check_01507dc4aa16_27.subject) :=
  ⟨recorded_iff check_01507dc4aa16_27 e, outcome_independent check_01507dc4aa16_27 e f⟩
example : tests check_01507dc4aa16_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第九条（节选）　建立红色资源名录管理制度，将经调查并认定的红色资源列入红色资源名录进行管理与保护。
地方行动与政策成效分开记录
-/
def check_1358dffe842e_9 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "红色资源名录管理制度，将经调查并认定的红色资源列入红色资源名录进行管理与保护"⟩
theorem rule_1358dffe842e_9 (e : Evidence) (f : String → Fact) :
    ((review check_1358dffe842e_9 e).1 = .recorded ↔
      check_1358dffe842e_9.verbs ≠ [] ∧ e.scope check_1358dffe842e_9.context = .yes ∧
      e.sameSubject check_1358dffe842e_9.subject = .yes ∧
      ∀ v ∈ check_1358dffe842e_9.verbs, e.measure v check_1358dffe842e_9.subject = .yes) ∧
    review check_1358dffe842e_9 {e with outcome := f} = ((review check_1358dffe842e_9 e).1, f check_1358dffe842e_9.subject) :=
  ⟨recorded_iff check_1358dffe842e_9 e, outcome_independent check_1358dffe842e_9 e f⟩
example : tests check_1358dffe842e_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
