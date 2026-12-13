import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第八条（节选）　市人民政府设立专利奖，对进行发明创造并为促进经济和社会发展做出突出贡献的专利权人予以奖励。
地方行动与政策成效分开记录
-/
def check_9e9baa383560_8 : Rule :=
  ⟨"市人民政府", ["设立"], "专利奖，对进行发明创造并为促进经济和社会发展做出突出贡献的专利权人予以奖励"⟩
theorem rule_9e9baa383560_8 (e : Evidence) (f : String → Fact) :
    ((review check_9e9baa383560_8 e).1 = .recorded ↔
      check_9e9baa383560_8.verbs ≠ [] ∧ e.scope check_9e9baa383560_8.context = .yes ∧
      e.sameSubject check_9e9baa383560_8.subject = .yes ∧
      ∀ v ∈ check_9e9baa383560_8.verbs, e.measure v check_9e9baa383560_8.subject = .yes) ∧
    review check_9e9baa383560_8 {e with outcome := f} = ((review check_9e9baa383560_8 e).1, f check_9e9baa383560_8.subject) :=
  ⟨recorded_iff check_9e9baa383560_8 e, outcome_independent check_9e9baa383560_8 e f⟩
example : tests check_9e9baa383560_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十条（节选）　加强会展场馆信息管理，推动馆展互动、信息互通，提高场馆设施使用率。
地方行动与政策成效分开记录
-/
def check_a8758115b564_10 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "会展场馆信息管理，推动馆展互动、信息互通，提高场馆设施使用率"⟩
theorem rule_a8758115b564_10 (e : Evidence) (f : String → Fact) :
    ((review check_a8758115b564_10 e).1 = .recorded ↔
      check_a8758115b564_10.verbs ≠ [] ∧ e.scope check_a8758115b564_10.context = .yes ∧
      e.sameSubject check_a8758115b564_10.subject = .yes ∧
      ∀ v ∈ check_a8758115b564_10.verbs, e.measure v check_a8758115b564_10.subject = .yes) ∧
    review check_a8758115b564_10 {e with outcome := f} = ((review check_a8758115b564_10 e).1, f check_a8758115b564_10.subject) :=
  ⟨recorded_iff check_a8758115b564_10 e, outcome_independent check_a8758115b564_10 e f⟩
example : tests check_a8758115b564_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第四条（节选）　推行党政机关、幼儿园、中小学校、医院等无烟环境单位建设。
地方行动与政策成效分开记录
-/
def check_c7120acc21f7_4 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "党政机关、幼儿园、中小学校、医院等无烟环境单位建设"⟩
theorem rule_c7120acc21f7_4 (e : Evidence) (f : String → Fact) :
    ((review check_c7120acc21f7_4 e).1 = .recorded ↔
      check_c7120acc21f7_4.verbs ≠ [] ∧ e.scope check_c7120acc21f7_4.context = .yes ∧
      e.sameSubject check_c7120acc21f7_4.subject = .yes ∧
      ∀ v ∈ check_c7120acc21f7_4.verbs, e.measure v check_c7120acc21f7_4.subject = .yes) ∧
    review check_c7120acc21f7_4 {e with outcome := f} = ((review check_c7120acc21f7_4 e).1, f check_c7120acc21f7_4.subject) :=
  ⟨recorded_iff check_c7120acc21f7_4 e, outcome_independent check_c7120acc21f7_4 e f⟩
example : tests check_c7120acc21f7_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第五条（节选）　加快推进城乡客运一体化，形成全域公共交通，提供城乡公共汽车客运均等化服务。
地方行动与政策成效分开记录
-/
def check_30f08d120002_5 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加快"], "推进城乡客运一体化，形成全域公共交通，提供城乡公共汽车客运均等化服务"⟩
theorem rule_30f08d120002_5 (e : Evidence) (f : String → Fact) :
    ((review check_30f08d120002_5 e).1 = .recorded ↔
      check_30f08d120002_5.verbs ≠ [] ∧ e.scope check_30f08d120002_5.context = .yes ∧
      e.sameSubject check_30f08d120002_5.subject = .yes ∧
      ∀ v ∈ check_30f08d120002_5.verbs, e.measure v check_30f08d120002_5.subject = .yes) ∧
    review check_30f08d120002_5 {e with outcome := f} = ((review check_30f08d120002_5 e).1, f check_30f08d120002_5.subject) :=
  ⟨recorded_iff check_30f08d120002_5 e, outcome_independent check_30f08d120002_5 e f⟩
example : tests check_30f08d120002_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第四十二条（节选）　建立城市公共汽车客运经营者职工工资增长机制，保障职工收入与本市经济社会发展水平相适应。
地方行动与政策成效分开记录
-/
def check_30f08d120002_42 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "城市公共汽车客运经营者职工工资增长机制，保障职工收入与本市经济社会发展水平相适应"⟩
theorem rule_30f08d120002_42 (e : Evidence) (f : String → Fact) :
    ((review check_30f08d120002_42 e).1 = .recorded ↔
      check_30f08d120002_42.verbs ≠ [] ∧ e.scope check_30f08d120002_42.context = .yes ∧
      e.sameSubject check_30f08d120002_42.subject = .yes ∧
      ∀ v ∈ check_30f08d120002_42.verbs, e.measure v check_30f08d120002_42.subject = .yes) ∧
    review check_30f08d120002_42 {e with outcome := f} = ((review check_30f08d120002_42 e).1, f check_30f08d120002_42.subject) :=
  ⟨recorded_iff check_30f08d120002_42 e, outcome_independent check_30f08d120002_42 e f⟩
example : tests check_30f08d120002_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十四条（节选）　实行社区（村）工作事项准入制度。
地方行动与政策成效分开记录
-/
def check_a143e5bd4fff_14 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["实行"], "社区（村）工作事项准入制度"⟩
theorem rule_a143e5bd4fff_14 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_14 e).1 = .recorded ↔
      check_a143e5bd4fff_14.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_14.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_14.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_14.verbs, e.measure v check_a143e5bd4fff_14.subject = .yes) ∧
    review check_a143e5bd4fff_14 {e with outcome := f} = ((review check_a143e5bd4fff_14 e).1, f check_a143e5bd4fff_14.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_14 e, outcome_independent check_a143e5bd4fff_14 e f⟩
example : tests check_a143e5bd4fff_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十条（节选）　建立健全日常、重要节假日、重大任务、应急等四种模态的城市运行预案体系。
地方行动与政策成效分开记录
-/
def check_a143e5bd4fff_30 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立健全"], "日常、重要节假日、重大任务、应急等四种模态的城市运行预案体系"⟩
theorem rule_a143e5bd4fff_30 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_30 e).1 = .recorded ↔
      check_a143e5bd4fff_30.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_30.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_30.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_30.verbs, e.measure v check_a143e5bd4fff_30.subject = .yes) ∧
    review check_a143e5bd4fff_30 {e with outcome := f} = ((review check_a143e5bd4fff_30 e).1, f check_a143e5bd4fff_30.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_30 e, outcome_independent check_a143e5bd4fff_30 e f⟩
example : tests check_a143e5bd4fff_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十九条（节选）　建立网格化服务管理创新容错机制。
地方行动与政策成效分开记录
-/
def check_a143e5bd4fff_39 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "网格化服务管理创新容错机制"⟩
theorem rule_a143e5bd4fff_39 (e : Evidence) (f : String → Fact) :
    ((review check_a143e5bd4fff_39 e).1 = .recorded ↔
      check_a143e5bd4fff_39.verbs ≠ [] ∧ e.scope check_a143e5bd4fff_39.context = .yes ∧
      e.sameSubject check_a143e5bd4fff_39.subject = .yes ∧
      ∀ v ∈ check_a143e5bd4fff_39.verbs, e.measure v check_a143e5bd4fff_39.subject = .yes) ∧
    review check_a143e5bd4fff_39 {e with outcome := f} = ((review check_a143e5bd4fff_39 e).1, f check_a143e5bd4fff_39.subject) :=
  ⟨recorded_iff check_a143e5bd4fff_39 e, outcome_independent check_a143e5bd4fff_39 e f⟩
example : tests check_a143e5bd4fff_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
