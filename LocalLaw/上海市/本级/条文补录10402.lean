import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第六十五条（节选）　本市推广电力需求侧管理，利用经济、技术等政策措施，鼓励电力消费削峰填谷，提高用电效率。
工作措施与目标分列核对
-/
def check_0ed908e1adff_65 : Rule :=
  ⟨"本市", ["推广"], "电力需求侧管理，利用经济、技术等政策措施，鼓励电力消费削峰填谷，提高用电效率"⟩
theorem rule_0ed908e1adff_65 (e : Evidence) (f : String → Fact) :
    ((review check_0ed908e1adff_65 e).1 = .recorded ↔
      check_0ed908e1adff_65.verbs ≠ [] ∧ e.scope check_0ed908e1adff_65.context = .yes ∧
      e.sameSubject check_0ed908e1adff_65.subject = .yes ∧
      ∀ v ∈ check_0ed908e1adff_65.verbs, e.measure v check_0ed908e1adff_65.subject = .yes) ∧
    review check_0ed908e1adff_65 {e with outcome := f} = ((review check_0ed908e1adff_65 e).1, f check_0ed908e1adff_65.subject) :=
  ⟨recorded_iff check_0ed908e1adff_65 e, outcome_independent check_0ed908e1adff_65 e f⟩
example : tests check_0ed908e1adff_65 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第三十八条（节选）　市税务、财政部门优化行业协会商会的非营利组织免税资格认定程序，保障符合条件的行业协会商会依法享受非营利组织免税资格，推动行业协会商会票据电子化。
工作措施与目标分列核对
-/
def check_3795c534d58a_38 : Rule :=
  ⟨"市税务、财政部门", ["优化"], "行业协会商会的非营利组织免税资格认定程序，保障符合条件的行业协会商会依法享受非营利组织免税资格，推动行业协会商会票据电子化"⟩
theorem rule_3795c534d58a_38 (e : Evidence) (f : String → Fact) :
    ((review check_3795c534d58a_38 e).1 = .recorded ↔
      check_3795c534d58a_38.verbs ≠ [] ∧ e.scope check_3795c534d58a_38.context = .yes ∧
      e.sameSubject check_3795c534d58a_38.subject = .yes ∧
      ∀ v ∈ check_3795c534d58a_38.verbs, e.measure v check_3795c534d58a_38.subject = .yes) ∧
    review check_3795c534d58a_38 {e with outcome := f} = ((review check_3795c534d58a_38 e).1, f check_3795c534d58a_38.subject) :=
  ⟨recorded_iff check_3795c534d58a_38 e, outcome_independent check_3795c534d58a_38 e f⟩
example : tests check_3795c534d58a_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十三条（节选）　本市建立由政府有关部门、工会和企业方面代表组成的劳动关系三方协调机制。
工作措施与目标分列核对
-/
def check_1a6e6038a7bd_33 : Rule :=
  ⟨"本市", ["建立"], "由政府有关部门、工会和企业方面代表组成的劳动关系三方协调机制"⟩
theorem rule_1a6e6038a7bd_33 (e : Evidence) (f : String → Fact) :
    ((review check_1a6e6038a7bd_33 e).1 = .recorded ↔
      check_1a6e6038a7bd_33.verbs ≠ [] ∧ e.scope check_1a6e6038a7bd_33.context = .yes ∧
      e.sameSubject check_1a6e6038a7bd_33.subject = .yes ∧
      ∀ v ∈ check_1a6e6038a7bd_33.verbs, e.measure v check_1a6e6038a7bd_33.subject = .yes) ∧
    review check_1a6e6038a7bd_33 {e with outcome := f} = ((review check_1a6e6038a7bd_33 e).1, f check_1a6e6038a7bd_33.subject) :=
  ⟨recorded_iff check_1a6e6038a7bd_33 e, outcome_independent check_1a6e6038a7bd_33 e f⟩
example : tests check_1a6e6038a7bd_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第六条（节选）　本市建立非物质文化遗产保护工作专家委员会。
工作措施与目标分列核对
-/
def check_866ab8169fa6_6 : Rule :=
  ⟨"本市", ["建立"], "非物质文化遗产保护工作专家委员会"⟩
theorem rule_866ab8169fa6_6 (e : Evidence) (f : String → Fact) :
    ((review check_866ab8169fa6_6 e).1 = .recorded ↔
      check_866ab8169fa6_6.verbs ≠ [] ∧ e.scope check_866ab8169fa6_6.context = .yes ∧
      e.sameSubject check_866ab8169fa6_6.subject = .yes ∧
      ∀ v ∈ check_866ab8169fa6_6.verbs, e.measure v check_866ab8169fa6_6.subject = .yes) ∧
    review check_866ab8169fa6_6 {e with outcome := f} = ((review check_866ab8169fa6_6 e).1, f check_866ab8169fa6_6.subject) :=
  ⟨recorded_iff check_866ab8169fa6_6 e, outcome_independent check_866ab8169fa6_6 e f⟩
example : tests check_866ab8169fa6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第四条（节选）　本市保护音像制品著作权人和音像制品经营者的合法权益。
工作措施与目标分列核对
-/
def check_1b77d9107148_4 : Rule :=
  ⟨"本市", ["保护"], "音像制品著作权人和音像制品经营者的合法权益"⟩
theorem rule_1b77d9107148_4 (e : Evidence) (f : String → Fact) :
    ((review check_1b77d9107148_4 e).1 = .recorded ↔
      check_1b77d9107148_4.verbs ≠ [] ∧ e.scope check_1b77d9107148_4.context = .yes ∧
      e.sameSubject check_1b77d9107148_4.subject = .yes ∧
      ∀ v ∈ check_1b77d9107148_4.verbs, e.measure v check_1b77d9107148_4.subject = .yes) ∧
    review check_1b77d9107148_4 {e with outcome := f} = ((review check_1b77d9107148_4 e).1, f check_1b77d9107148_4.subject) :=
  ⟨recorded_iff check_1b77d9107148_4 e, outcome_independent check_1b77d9107148_4 e f⟩
example : tests check_1b77d9107148_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第十二条（节选）　本市加强滨水公共空间内及相关的历史风貌区、历史建筑和工业遗存、文物的保护，发挥保护对象在公共服务、文化展示、参观游览等方面的功能，促进活化利用。
工作措施与目标分列核对
-/
def check_4eb9d9312d05_12 : Rule :=
  ⟨"本市", ["加强"], "滨水公共空间内及相关的历史风貌区、历史建筑和工业遗存、文物的保护，发挥保护对象在公共服务、文化展示、参观游览等方面的功能，促进活化利用"⟩
theorem rule_4eb9d9312d05_12 (e : Evidence) (f : String → Fact) :
    ((review check_4eb9d9312d05_12 e).1 = .recorded ↔
      check_4eb9d9312d05_12.verbs ≠ [] ∧ e.scope check_4eb9d9312d05_12.context = .yes ∧
      e.sameSubject check_4eb9d9312d05_12.subject = .yes ∧
      ∀ v ∈ check_4eb9d9312d05_12.verbs, e.measure v check_4eb9d9312d05_12.subject = .yes) ∧
    review check_4eb9d9312d05_12 {e with outcome := f} = ((review check_4eb9d9312d05_12 e).1, f check_4eb9d9312d05_12.subject) :=
  ⟨recorded_iff check_4eb9d9312d05_12 e, outcome_independent check_4eb9d9312d05_12 e f⟩
example : tests check_4eb9d9312d05_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第五条（节选）　本市建立健全有利于临港新片区建设发展的财政保障体制，为临港新片区的建设、管理等提供财政保障。
工作措施与目标分列核对
-/
def check_cfdad18b2283_5 : Rule :=
  ⟨"本市", ["建立"], "健全有利于临港新片区建设发展的财政保障体制，为临港新片区的建设、管理等提供财政保障"⟩
theorem rule_cfdad18b2283_5 (e : Evidence) (f : String → Fact) :
    ((review check_cfdad18b2283_5 e).1 = .recorded ↔
      check_cfdad18b2283_5.verbs ≠ [] ∧ e.scope check_cfdad18b2283_5.context = .yes ∧
      e.sameSubject check_cfdad18b2283_5.subject = .yes ∧
      ∀ v ∈ check_cfdad18b2283_5.verbs, e.measure v check_cfdad18b2283_5.subject = .yes) ∧
    review check_cfdad18b2283_5 {e with outcome := f} = ((review check_cfdad18b2283_5 e).1, f check_cfdad18b2283_5.subject) :=
  ⟨recorded_iff check_cfdad18b2283_5 e, outcome_independent check_cfdad18b2283_5 e f⟩
example : tests check_cfdad18b2283_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区临港新片区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea8e7a7e1b7b
原文节选
第十二条（节选）　管委会应当引导和规范企业境外投资方向，为临港新片区的企业提供信息服务，推动境外投资高质量发展。
两项措施逐项核对
-/
def check_cfdad18b2283_12 : Rule :=
  ⟨"管委会应当", ["引导", "规范"], "企业境外投资方向，为临港新片区的企业提供信息服务，推动境外投资高质量发展"⟩
theorem rule_cfdad18b2283_12 (e : Evidence) (f : String → Fact) :
    ((review check_cfdad18b2283_12 e).1 = .recorded ↔
      check_cfdad18b2283_12.verbs ≠ [] ∧ e.scope check_cfdad18b2283_12.context = .yes ∧
      e.sameSubject check_cfdad18b2283_12.subject = .yes ∧
      ∀ v ∈ check_cfdad18b2283_12.verbs, e.measure v check_cfdad18b2283_12.subject = .yes) ∧
    review check_cfdad18b2283_12 {e with outcome := f} = ((review check_cfdad18b2283_12 e).1, f check_cfdad18b2283_12.subject) :=
  ⟨recorded_iff check_cfdad18b2283_12 e, outcome_independent check_cfdad18b2283_12 e f⟩
example : tests check_cfdad18b2283_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十一条（节选）　本市完善自贸试验区制度创新协同联动机制，推进联动区建设，复制推广改革试点成果，推动产业协同布局、开放发展，支持联动区结合区域发展实际依法开展差异化、特色化制度创新试点。
工作措施与目标分列核对
-/
def check_61edc11408c6_11 : Rule :=
  ⟨"本市", ["完善"], "自贸试验区制度创新协同联动机制，推进联动区建设，复制推广改革试点成果，推动产业协同布局、开放发展，支持联动区结合区域发展实际依法开展差异化、特色化制度创新试点"⟩
theorem rule_61edc11408c6_11 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_11 e).1 = .recorded ↔
      check_61edc11408c6_11.verbs ≠ [] ∧ e.scope check_61edc11408c6_11.context = .yes ∧
      e.sameSubject check_61edc11408c6_11.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_11.verbs, e.measure v check_61edc11408c6_11.subject = .yes) ∧
    review check_61edc11408c6_11 {e with outcome := f} = ((review check_61edc11408c6_11 e).1, f check_61edc11408c6_11.subject) :=
  ⟨recorded_iff check_61edc11408c6_11 e, outcome_independent check_61edc11408c6_11 e f⟩
example : tests check_61edc11408c6_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十七条（节选）　数据、网信等部门支持在自贸试验区运用区块链等技术赋能电子提单、电子仓单、电子票据等电子可转让记录应用，推动单证数据、监管数据、贸易数据、物流数据有序上链，实现跨境贸易全流程数字化，为各类经营主体降本增效。
工作措施与目标分列核对
-/
def check_61edc11408c6_17 : Rule :=
  ⟨"数据、网信等部门", ["支持"], "在自贸试验区运用区块链等技术赋能电子提单、电子仓单、电子票据等电子可转让记录应用，推动单证数据、监管数据、贸易数据、物流数据有序上链，实现跨境贸易全流程数字化，为各类经营主体降本增效"⟩
theorem rule_61edc11408c6_17 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_17 e).1 = .recorded ↔
      check_61edc11408c6_17.verbs ≠ [] ∧ e.scope check_61edc11408c6_17.context = .yes ∧
      e.sameSubject check_61edc11408c6_17.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_17.verbs, e.measure v check_61edc11408c6_17.subject = .yes) ∧
    review check_61edc11408c6_17 {e with outcome := f} = ((review check_61edc11408c6_17 e).1, f check_61edc11408c6_17.subject) :=
  ⟨recorded_iff check_61edc11408c6_17 e, outcome_independent check_61edc11408c6_17 e f⟩
example : tests check_61edc11408c6_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十八条（节选）　自贸试验区加强科技创新领域的金融支持，创新科技金融服务模式，引导金融机构开发适配科技型企业需求的金融产品与服务，支持开展天使投资、知识产权证券化、科技贷款、科技保险等业务，为区内科技型企业提供覆盖全生命周期的金融服务。
工作措施与目标分列核对
-/
def check_61edc11408c6_28 : Rule :=
  ⟨"自贸试验区", ["加强"], "科技创新领域的金融支持，创新科技金融服务模式，引导金融机构开发适配科技型企业需求的金融产品与服务，支持开展天使投资、知识产权证券化、科技贷款、科技保险等业务，为区内科技型企业提供覆盖全生命周期的金融服务"⟩
theorem rule_61edc11408c6_28 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_28 e).1 = .recorded ↔
      check_61edc11408c6_28.verbs ≠ [] ∧ e.scope check_61edc11408c6_28.context = .yes ∧
      e.sameSubject check_61edc11408c6_28.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_28.verbs, e.measure v check_61edc11408c6_28.subject = .yes) ∧
    review check_61edc11408c6_28 {e with outcome := f} = ((review check_61edc11408c6_28 e).1, f check_61edc11408c6_28.subject) :=
  ⟨recorded_iff check_61edc11408c6_28 e, outcome_independent check_61edc11408c6_28 e f⟩
example : tests check_61edc11408c6_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十九条（节选）　自贸试验区完善绿色金融产品和服务供给，支持绿色债券以及环境、社会和治理指数的研发与推广，支持依法开展天然气、电力、氢能等绿色相关衍生品交易和业务创新，推动金融机构稳妥参与碳金融市场建设。
工作措施与目标分列核对
-/
def check_61edc11408c6_29 : Rule :=
  ⟨"自贸试验区", ["完善"], "绿色金融产品和服务供给，支持绿色债券以及环境、社会和治理指数的研发与推广，支持依法开展天然气、电力、氢能等绿色相关衍生品交易和业务创新，推动金融机构稳妥参与碳金融市场建设"⟩
theorem rule_61edc11408c6_29 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_29 e).1 = .recorded ↔
      check_61edc11408c6_29.verbs ≠ [] ∧ e.scope check_61edc11408c6_29.context = .yes ∧
      e.sameSubject check_61edc11408c6_29.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_29.verbs, e.measure v check_61edc11408c6_29.subject = .yes) ∧
    review check_61edc11408c6_29 {e with outcome := f} = ((review check_61edc11408c6_29 e).1, f check_61edc11408c6_29.subject) :=
  ⟨recorded_iff check_61edc11408c6_29 e, outcome_independent check_61edc11408c6_29 e f⟩
example : tests check_61edc11408c6_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十条（节选）　自贸试验区支持区内金融机构提升数字化服务水平，构建贸易金融区块链标准体系，扩大跨境人民币收付业务的数字化服务覆盖面，推动制定电子支付系统国际先进标准。
工作措施与目标分列核对
-/
def check_61edc11408c6_30 : Rule :=
  ⟨"自贸试验区", ["支持"], "区内金融机构提升数字化服务水平，构建贸易金融区块链标准体系，扩大跨境人民币收付业务的数字化服务覆盖面，推动制定电子支付系统国际先进标准"⟩
theorem rule_61edc11408c6_30 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_30 e).1 = .recorded ↔
      check_61edc11408c6_30.verbs ≠ [] ∧ e.scope check_61edc11408c6_30.context = .yes ∧
      e.sameSubject check_61edc11408c6_30.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_30.verbs, e.measure v check_61edc11408c6_30.subject = .yes) ∧
    review check_61edc11408c6_30 {e with outcome := f} = ((review check_61edc11408c6_30 e).1, f check_61edc11408c6_30.subject) :=
  ⟨recorded_iff check_61edc11408c6_30 e, outcome_independent check_61edc11408c6_30 e f⟩
example : tests check_61edc11408c6_30 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十三条（节选）　自贸试验区建立跨境科技创新合作机制，深化与张江国家自主创新示范区联动发展，对接国际大科学计划和大科学工程，推动重大科技基础设施向全球开放共享。
工作措施与目标分列核对
-/
def check_61edc11408c6_33 : Rule :=
  ⟨"自贸试验区", ["建立"], "跨境科技创新合作机制，深化与张江国家自主创新示范区联动发展，对接国际大科学计划和大科学工程，推动重大科技基础设施向全球开放共享"⟩
theorem rule_61edc11408c6_33 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_33 e).1 = .recorded ↔
      check_61edc11408c6_33.verbs ≠ [] ∧ e.scope check_61edc11408c6_33.context = .yes ∧
      e.sameSubject check_61edc11408c6_33.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_33.verbs, e.measure v check_61edc11408c6_33.subject = .yes) ∧
    review check_61edc11408c6_33 {e with outcome := f} = ((review check_61edc11408c6_33 e).1, f check_61edc11408c6_33.subject) :=
  ⟨recorded_iff check_61edc11408c6_33 e, outcome_independent check_61edc11408c6_33 e f⟩
example : tests check_61edc11408c6_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第四十七条（节选）　市网信、数据等部门支持自贸试验区按照国家规定和部署，探索数据跨境流动安全管理制度创新，对接国际规则，参与跨境数据流动规则、数字技术标准制定等国际合作。
工作措施与目标分列核对
-/
def check_61edc11408c6_47 : Rule :=
  ⟨"市网信、数据等部门", ["支持"], "自贸试验区按照国家规定和部署，探索数据跨境流动安全管理制度创新，对接国际规则，参与跨境数据流动规则、数字技术标准制定等国际合作"⟩
theorem rule_61edc11408c6_47 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_47 e).1 = .recorded ↔
      check_61edc11408c6_47.verbs ≠ [] ∧ e.scope check_61edc11408c6_47.context = .yes ∧
      e.sameSubject check_61edc11408c6_47.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_47.verbs, e.measure v check_61edc11408c6_47.subject = .yes) ∧
    review check_61edc11408c6_47 {e with outcome := f} = ((review check_61edc11408c6_47 e).1, f check_61edc11408c6_47.subject) :=
  ⟨recorded_iff check_61edc11408c6_47 e, outcome_independent check_61edc11408c6_47 e f⟩
example : tests check_61edc11408c6_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十条（节选）　自贸试验区推进电子发票应用创新，完善电子发票全流程数字化管理，增强电子发票跨境交互能力。
工作措施与目标分列核对
-/
def check_61edc11408c6_50 : Rule :=
  ⟨"自贸试验区", ["推进"], "电子发票应用创新，完善电子发票全流程数字化管理，增强电子发票跨境交互能力"⟩
theorem rule_61edc11408c6_50 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_50 e).1 = .recorded ↔
      check_61edc11408c6_50.verbs ≠ [] ∧ e.scope check_61edc11408c6_50.context = .yes ∧
      e.sameSubject check_61edc11408c6_50.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_50.verbs, e.measure v check_61edc11408c6_50.subject = .yes) ∧
    review check_61edc11408c6_50 {e with outcome := f} = ((review check_61edc11408c6_50 e).1, f check_61edc11408c6_50.subject) :=
  ⟨recorded_iff check_61edc11408c6_50 e, outcome_independent check_61edc11408c6_50 e f⟩
example : tests check_61edc11408c6_50 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十四条（节选）　自贸试验区加强政府采购活动电子化、智能化应用，提升采购效率和透明度，为经营主体公平参与政府采购提供便利。
工作措施与目标分列核对
-/
def check_61edc11408c6_54 : Rule :=
  ⟨"自贸试验区", ["加强"], "政府采购活动电子化、智能化应用，提升采购效率和透明度，为经营主体公平参与政府采购提供便利"⟩
theorem rule_61edc11408c6_54 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_54 e).1 = .recorded ↔
      check_61edc11408c6_54.verbs ≠ [] ∧ e.scope check_61edc11408c6_54.context = .yes ∧
      e.sameSubject check_61edc11408c6_54.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_54.verbs, e.measure v check_61edc11408c6_54.subject = .yes) ∧
    review check_61edc11408c6_54 {e with outcome := f} = ((review check_61edc11408c6_54 e).1, f check_61edc11408c6_54.subject) :=
  ⟨recorded_iff check_61edc11408c6_54 e, outcome_independent check_61edc11408c6_54 e f⟩
example : tests check_61edc11408c6_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十六条（节选）　支持开展著作权侵权纠纷行政裁决试点，支持以行为发生地为原则开展跨地区作品登记。
工作措施与目标分列核对
-/
def check_61edc11408c6_56 : Rule :=
  ⟨"", ["支持"], "开展著作权侵权纠纷行政裁决试点，支持以行为发生地为原则开展跨地区作品登记"⟩
theorem rule_61edc11408c6_56 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_56 e).1 = .recorded ↔
      check_61edc11408c6_56.verbs ≠ [] ∧ e.scope check_61edc11408c6_56.context = .yes ∧
      e.sameSubject check_61edc11408c6_56.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_56.verbs, e.measure v check_61edc11408c6_56.subject = .yes) ∧
    review check_61edc11408c6_56 {e with outcome := f} = ((review check_61edc11408c6_56 e).1, f check_61edc11408c6_56.subject) :=
  ⟨recorded_iff check_61edc11408c6_56 e, outcome_independent check_61edc11408c6_56 e f⟩
example : tests check_61edc11408c6_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第五十八条（节选）　自贸试验区引导和推动企业等经营主体构建和谐劳动关系，落实劳动合同、集体合同和集体协商制度，就劳动报酬、劳动安全卫生等有关事项进行平等协商，加强劳动保护，改善劳动条件。
两项措施逐项核对
-/
def check_61edc11408c6_58 : Rule :=
  ⟨"自贸试验区", ["引导", "推动"], "企业等经营主体构建和谐劳动关系，落实劳动合同、集体合同和集体协商制度，就劳动报酬、劳动安全卫生等有关事项进行平等协商，加强劳动保护，改善劳动条件"⟩
theorem rule_61edc11408c6_58 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_58 e).1 = .recorded ↔
      check_61edc11408c6_58.verbs ≠ [] ∧ e.scope check_61edc11408c6_58.context = .yes ∧
      e.sameSubject check_61edc11408c6_58.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_58.verbs, e.measure v check_61edc11408c6_58.subject = .yes) ∧
    review check_61edc11408c6_58 {e with outcome := f} = ((review check_61edc11408c6_58 e).1, f check_61edc11408c6_58.subject) :=
  ⟨recorded_iff check_61edc11408c6_58 e, outcome_independent check_61edc11408c6_58 e f⟩
example : tests check_61edc11408c6_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
