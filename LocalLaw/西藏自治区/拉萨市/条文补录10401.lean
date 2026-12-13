import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十五条（节选）　司法行政部门组织协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务。
工作措施与目标分列核对
-/
def check_d487ee24f5d7_35 : Rule :=
  ⟨"司法行政部门", ["组织"], "协调律师、公证、司法鉴定、基层法律服务、人民调解、商事调解、仲裁等相关机构和法律咨询专家，参与涉及民营经济组织纠纷的化解，为民营经济组织提供有针对性的法律服务"⟩
theorem rule_d487ee24f5d7_35 (e : Evidence) (f : String → Fact) :
    ((review check_d487ee24f5d7_35 e).1 = .recorded ↔
      check_d487ee24f5d7_35.verbs ≠ [] ∧ e.scope check_d487ee24f5d7_35.context = .yes ∧
      e.sameSubject check_d487ee24f5d7_35.subject = .yes ∧
      ∀ v ∈ check_d487ee24f5d7_35.verbs, e.measure v check_d487ee24f5d7_35.subject = .yes) ∧
    review check_d487ee24f5d7_35 {e with outcome := f} = ((review check_d487ee24f5d7_35 e).1, f check_d487ee24f5d7_35.subject) :=
  ⟨recorded_iff check_d487ee24f5d7_35 e, outcome_independent check_d487ee24f5d7_35 e f⟩
example : tests check_d487ee24f5d7_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第二十一条（节选）　市、县（区）人民政府支持具有本地民族特色的文艺演出迭代升级，挖掘藏戏、朗玛堆谐、羌姆、宣舞等非物质文化遗产资源，培育发展多元演艺新业态。
工作措施与目标分列核对
-/
def check_f15b0f499e32_21 : Rule :=
  ⟨"市、县（区）人民政府", ["支持"], "具有本地民族特色的文艺演出迭代升级，挖掘藏戏、朗玛堆谐、羌姆、宣舞等非物质文化遗产资源，培育发展多元演艺新业态"⟩
theorem rule_f15b0f499e32_21 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_21 e).1 = .recorded ↔
      check_f15b0f499e32_21.verbs ≠ [] ∧ e.scope check_f15b0f499e32_21.context = .yes ∧
      e.sameSubject check_f15b0f499e32_21.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_21.verbs, e.measure v check_f15b0f499e32_21.subject = .yes) ∧
    review check_f15b0f499e32_21 {e with outcome := f} = ((review check_f15b0f499e32_21 e).1, f check_f15b0f499e32_21.subject) :=
  ⟨recorded_iff check_f15b0f499e32_21 e, outcome_independent check_f15b0f499e32_21 e f⟩
example : tests check_f15b0f499e32_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第二十六条（节选）　市、县（区）人民政府优化乡村旅游环境，引导开发高原特色农事采摘、花卉观赏等业态，推动传统村落与现代服务业融合发展，支持藏式庄园观光体验园等项目建设。
工作措施与目标分列核对
-/
def check_f15b0f499e32_26 : Rule :=
  ⟨"市、县（区）人民政府", ["优化"], "乡村旅游环境，引导开发高原特色农事采摘、花卉观赏等业态，推动传统村落与现代服务业融合发展，支持藏式庄园观光体验园等项目建设"⟩
theorem rule_f15b0f499e32_26 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_26 e).1 = .recorded ↔
      check_f15b0f499e32_26.verbs ≠ [] ∧ e.scope check_f15b0f499e32_26.context = .yes ∧
      e.sameSubject check_f15b0f499e32_26.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_26.verbs, e.measure v check_f15b0f499e32_26.subject = .yes) ∧
    review check_f15b0f499e32_26 {e with outcome := f} = ((review check_f15b0f499e32_26 e).1, f check_f15b0f499e32_26.subject) :=
  ⟨recorded_iff check_f15b0f499e32_26 e, outcome_independent check_f15b0f499e32_26 e f⟩
example : tests check_f15b0f499e32_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第二十七条（节选）　市、县（区）人民政府培育林卡旅游品牌，结合特色餐饮、歌舞、藏戏和民族传统体育项目等元素，打造特色林卡产品，大力发展林卡经济。
工作措施与目标分列核对
-/
def check_f15b0f499e32_27 : Rule :=
  ⟨"市、县（区）人民政府", ["培育"], "林卡旅游品牌，结合特色餐饮、歌舞、藏戏和民族传统体育项目等元素，打造特色林卡产品，大力发展林卡经济"⟩
theorem rule_f15b0f499e32_27 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_27 e).1 = .recorded ↔
      check_f15b0f499e32_27.verbs ≠ [] ∧ e.scope check_f15b0f499e32_27.context = .yes ∧
      e.sameSubject check_f15b0f499e32_27.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_27.verbs, e.measure v check_f15b0f499e32_27.subject = .yes) ∧
    review check_f15b0f499e32_27 {e with outcome := f} = ((review check_f15b0f499e32_27 e).1, f check_f15b0f499e32_27.subject) :=
  ⟨recorded_iff check_f15b0f499e32_27 e, outcome_independent check_f15b0f499e32_27 e f⟩
example : tests check_f15b0f499e32_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十一条（节选）　市、县（区）人民政府培育夜间旅游品牌，引导夜购、夜宴、夜游、夜赏、夜演等夜间消费业态发展，鼓励城镇广场、商业街区、文化场所等设立夜市，培育发展夜间旅游消费集聚区。
工作措施与目标分列核对
-/
def check_f15b0f499e32_31 : Rule :=
  ⟨"市、县（区）人民政府", ["培育"], "夜间旅游品牌，引导夜购、夜宴、夜游、夜赏、夜演等夜间消费业态发展，鼓励城镇广场、商业街区、文化场所等设立夜市，培育发展夜间旅游消费集聚区"⟩
theorem rule_f15b0f499e32_31 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_31 e).1 = .recorded ↔
      check_f15b0f499e32_31.verbs ≠ [] ∧ e.scope check_f15b0f499e32_31.context = .yes ∧
      e.sameSubject check_f15b0f499e32_31.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_31.verbs, e.measure v check_f15b0f499e32_31.subject = .yes) ∧
    review check_f15b0f499e32_31 {e with outcome := f} = ((review check_f15b0f499e32_31 e).1, f check_f15b0f499e32_31.subject) :=
  ⟨recorded_iff check_f15b0f499e32_31 e, outcome_independent check_f15b0f499e32_31 e f⟩
example : tests check_f15b0f499e32_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十二条（节选）　市、县（区）人民政府鼓励产业园区、企业、手工业作坊等开展工业旅游，支持相关企业开发观光工厂、体验馆、科普中心等旅游项目。
工作措施与目标分列核对
-/
def check_f15b0f499e32_32 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "产业园区、企业、手工业作坊等开展工业旅游，支持相关企业开发观光工厂、体验馆、科普中心等旅游项目"⟩
theorem rule_f15b0f499e32_32 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_32 e).1 = .recorded ↔
      check_f15b0f499e32_32.verbs ≠ [] ∧ e.scope check_f15b0f499e32_32.context = .yes ∧
      e.sameSubject check_f15b0f499e32_32.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_32.verbs, e.measure v check_f15b0f499e32_32.subject = .yes) ∧
    review check_f15b0f499e32_32 {e with outcome := f} = ((review check_f15b0f499e32_32 e).1, f check_f15b0f499e32_32.subject) :=
  ⟨recorded_iff check_f15b0f499e32_32 e, outcome_independent check_f15b0f499e32_32 e f⟩
example : tests check_f15b0f499e32_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十三条（节选）　市、县（区）人民政府鼓励城乡居民、企业及社会力量投资开发、改造升级、运营管理旅游民宿项目，打造拉萨民宿特色品牌，重点培育生态体验、民俗风情、文化创意等多元主题民宿业态，构建多层次民宿产业体系。
工作措施与目标分列核对
-/
def check_f15b0f499e32_33 : Rule :=
  ⟨"市、县（区）人民政府", ["鼓励"], "城乡居民、企业及社会力量投资开发、改造升级、运营管理旅游民宿项目，打造拉萨民宿特色品牌，重点培育生态体验、民俗风情、文化创意等多元主题民宿业态，构建多层次民宿产业体系"⟩
theorem rule_f15b0f499e32_33 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_33 e).1 = .recorded ↔
      check_f15b0f499e32_33.verbs ≠ [] ∧ e.scope check_f15b0f499e32_33.context = .yes ∧
      e.sameSubject check_f15b0f499e32_33.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_33.verbs, e.measure v check_f15b0f499e32_33.subject = .yes) ∧
    review check_f15b0f499e32_33 {e with outcome := f} = ((review check_f15b0f499e32_33 e).1, f check_f15b0f499e32_33.subject) :=
  ⟨recorded_iff check_f15b0f499e32_33 e, outcome_independent check_f15b0f499e32_33 e f⟩
example : tests check_f15b0f499e32_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第三十六条（节选）　鼓励和支持社会力量投资旅游业，引导金融机构开发适应全域旅游发展的信贷产品，加大金融扶持力度，支持符合条件的旅游企业上市。
两项措施逐项核对
-/
def check_f15b0f499e32_36 : Rule :=
  ⟨"", ["鼓励", "支持"], "社会力量投资旅游业，引导金融机构开发适应全域旅游发展的信贷产品，加大金融扶持力度，支持符合条件的旅游企业上市"⟩
theorem rule_f15b0f499e32_36 (e : Evidence) (f : String → Fact) :
    ((review check_f15b0f499e32_36 e).1 = .recorded ↔
      check_f15b0f499e32_36.verbs ≠ [] ∧ e.scope check_f15b0f499e32_36.context = .yes ∧
      e.sameSubject check_f15b0f499e32_36.subject = .yes ∧
      ∀ v ∈ check_f15b0f499e32_36.verbs, e.measure v check_f15b0f499e32_36.subject = .yes) ∧
    review check_f15b0f499e32_36 {e with outcome := f} = ((review check_f15b0f499e32_36 e).1, f check_f15b0f499e32_36.subject) :=
  ⟨recorded_iff check_f15b0f499e32_36 e, outcome_independent check_f15b0f499e32_36 e f⟩
example : tests check_f15b0f499e32_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
