import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第十四条（节选）　自贸试验区实行外商投资准入前国民待遇加负面清单管理制度。
工作措施与目标分列核对
-/
def check_717d784f77f3_14 : Rule :=
  ⟨"自贸试验区", ["实行"], "外商投资准入前国民待遇加负面清单管理制度"⟩
theorem rule_717d784f77f3_14 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_14 e).1 = .recorded ↔
      check_717d784f77f3_14.verbs ≠ [] ∧ e.scope check_717d784f77f3_14.context = .yes ∧
      e.sameSubject check_717d784f77f3_14.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_14.verbs, e.measure v check_717d784f77f3_14.subject = .yes) ∧
    review check_717d784f77f3_14 {e with outcome := f} = ((review check_717d784f77f3_14 e).1, f check_717d784f77f3_14.subject) :=
  ⟨recorded_iff check_717d784f77f3_14 e, outcome_independent check_717d784f77f3_14 e f⟩
example : tests check_717d784f77f3_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十一条（节选）　鼓励保险机构开发为中小微企业服务的保险产品，发展信用保险，鼓励保险机构向中小微企业提供贷款保证保险服务。
工作措施与目标分列核对
-/
def check_717d784f77f3_31 : Rule :=
  ⟨"", ["鼓励"], "保险机构开发为中小微企业服务的保险产品，发展信用保险，鼓励保险机构向中小微企业提供贷款保证保险服务"⟩
theorem rule_717d784f77f3_31 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_31 e).1 = .recorded ↔
      check_717d784f77f3_31.verbs ≠ [] ∧ e.scope check_717d784f77f3_31.context = .yes ∧
      e.sameSubject check_717d784f77f3_31.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_31.verbs, e.measure v check_717d784f77f3_31.subject = .yes) ∧
    review check_717d784f77f3_31 {e with outcome := f} = ((review check_717d784f77f3_31 e).1, f check_717d784f77f3_31.subject) :=
  ⟨recorded_iff check_717d784f77f3_31 e, outcome_independent check_717d784f77f3_31 e f⟩
example : tests check_717d784f77f3_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十五条（节选）　鼓励各类投资者以出资入股等方式参与国有企业改制重组，鼓励改组组建国有资本投资、运营公司，开展国有企业职业经理人试点。
工作措施与目标分列核对
-/
def check_717d784f77f3_35 : Rule :=
  ⟨"", ["鼓励"], "各类投资者以出资入股等方式参与国有企业改制重组，鼓励改组组建国有资本投资、运营公司，开展国有企业职业经理人试点"⟩
theorem rule_717d784f77f3_35 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_35 e).1 = .recorded ↔
      check_717d784f77f3_35.verbs ≠ [] ∧ e.scope check_717d784f77f3_35.context = .yes ∧
      e.sameSubject check_717d784f77f3_35.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_35.verbs, e.measure v check_717d784f77f3_35.subject = .yes) ∧
    review check_717d784f77f3_35 {e with outcome := f} = ((review check_717d784f77f3_35 e).1, f check_717d784f77f3_35.subject) :=
  ⟨recorded_iff check_717d784f77f3_35 e, outcome_independent check_717d784f77f3_35 e f⟩
example : tests check_717d784f77f3_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第三十七条（节选）　自贸试验区建立整合物流、贸易等功能的运营中心，探索发展大宗商品国际贸易，拓展新交易品种。
工作措施与目标分列核对
-/
def check_717d784f77f3_37 : Rule :=
  ⟨"自贸试验区", ["建立"], "整合物流、贸易等功能的运营中心，探索发展大宗商品国际贸易，拓展新交易品种"⟩
theorem rule_717d784f77f3_37 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_37 e).1 = .recorded ↔
      check_717d784f77f3_37.verbs ≠ [] ∧ e.scope check_717d784f77f3_37.context = .yes ∧
      e.sameSubject check_717d784f77f3_37.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_37.verbs, e.measure v check_717d784f77f3_37.subject = .yes) ∧
    review check_717d784f77f3_37 {e with outcome := f} = ((review check_717d784f77f3_37 e).1, f check_717d784f77f3_37.subject) :=
  ⟨recorded_iff check_717d784f77f3_37 e, outcome_independent check_717d784f77f3_37 e f⟩
example : tests check_717d784f77f3_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十四条（节选）　自贸试验区建立反垄断工作机制。
工作措施与目标分列核对
-/
def check_717d784f77f3_54 : Rule :=
  ⟨"自贸试验区", ["建立"], "反垄断工作机制"⟩
theorem rule_717d784f77f3_54 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_54 e).1 = .recorded ↔
      check_717d784f77f3_54.verbs ≠ [] ∧ e.scope check_717d784f77f3_54.context = .yes ∧
      e.sameSubject check_717d784f77f3_54.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_54.verbs, e.measure v check_717d784f77f3_54.subject = .yes) ∧
    review check_717d784f77f3_54 {e with outcome := f} = ((review check_717d784f77f3_54 e).1, f check_717d784f77f3_54.subject) :=
  ⟨recorded_iff check_717d784f77f3_54 e, outcome_independent check_717d784f77f3_54 e f⟩
example : tests check_717d784f77f3_54 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十九条（节选）　自贸试验区鼓励建立专业化、国际化的律师、仲裁、调解、公证、鉴定等法律服务体系，鼓励境内外高端法律服务人才在区内开展优质、高效的国际化法律专业服务。
工作措施与目标分列核对
-/
def check_717d784f77f3_59 : Rule :=
  ⟨"自贸试验区", ["鼓励"], "建立专业化、国际化的律师、仲裁、调解、公证、鉴定等法律服务体系，鼓励境内外高端法律服务人才在区内开展优质、高效的国际化法律专业服务"⟩
theorem rule_717d784f77f3_59 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_59 e).1 = .recorded ↔
      check_717d784f77f3_59.verbs ≠ [] ∧ e.scope check_717d784f77f3_59.context = .yes ∧
      e.sameSubject check_717d784f77f3_59.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_59.verbs, e.measure v check_717d784f77f3_59.subject = .yes) ∧
    review check_717d784f77f3_59 {e with outcome := f} = ((review check_717d784f77f3_59 e).1, f check_717d784f77f3_59.subject) :=
  ⟨recorded_iff check_717d784f77f3_59 e, outcome_independent check_717d784f77f3_59 e f⟩
example : tests check_717d784f77f3_59 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第六十条（节选）　自贸试验区建立国际化的商事仲裁平台，制定适应自贸试验区特点的仲裁规则，建立商事纠纷多元化解决机制，建立调解与仲裁、诉讼的对接机制。
工作措施与目标分列核对
-/
def check_717d784f77f3_60 : Rule :=
  ⟨"自贸试验区", ["建立"], "国际化的商事仲裁平台，制定适应自贸试验区特点的仲裁规则，建立商事纠纷多元化解决机制，建立调解与仲裁、诉讼的对接机制"⟩
theorem rule_717d784f77f3_60 (e : Evidence) (f : String → Fact) :
    ((review check_717d784f77f3_60 e).1 = .recorded ↔
      check_717d784f77f3_60.verbs ≠ [] ∧ e.scope check_717d784f77f3_60.context = .yes ∧
      e.sameSubject check_717d784f77f3_60.subject = .yes ∧
      ∀ v ∈ check_717d784f77f3_60.verbs, e.measure v check_717d784f77f3_60.subject = .yes) ∧
    review check_717d784f77f3_60 {e with outcome := f} = ((review check_717d784f77f3_60 e).1, f check_717d784f77f3_60.subject) :=
  ⟨recorded_iff check_717d784f77f3_60 e, outcome_independent check_717d784f77f3_60 e f⟩
example : tests check_717d784f77f3_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第二十七条（节选）　鼓励和规范重点区域具备条件的企业以参股、并购、设立分支机构、合资建厂等形式到境外投资，参与国际竞争，开拓国际市场。
两项措施逐项核对
-/
def check_0021bdbda01c_27 : Rule :=
  ⟨"", ["鼓励", "规范"], "重点区域具备条件的企业以参股、并购、设立分支机构、合资建厂等形式到境外投资，参与国际竞争，开拓国际市场"⟩
theorem rule_0021bdbda01c_27 (e : Evidence) (f : String → Fact) :
    ((review check_0021bdbda01c_27 e).1 = .recorded ↔
      check_0021bdbda01c_27.verbs ≠ [] ∧ e.scope check_0021bdbda01c_27.context = .yes ∧
      e.sameSubject check_0021bdbda01c_27.subject = .yes ∧
      ∀ v ∈ check_0021bdbda01c_27.verbs, e.measure v check_0021bdbda01c_27.subject = .yes) ∧
    review check_0021bdbda01c_27 {e with outcome := f} = ((review check_0021bdbda01c_27 e).1, f check_0021bdbda01c_27.subject) :=
  ⟨recorded_iff check_0021bdbda01c_27 e, outcome_independent check_0021bdbda01c_27 e f⟩
example : tests check_0021bdbda01c_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第三条（节选）　乡、镇人民代表大会及其主席团实行民主集中制的原则。
工作措施与目标分列核对
-/
def check_645dd113abd4_3 : Rule :=
  ⟨"乡、镇人民代表大会及其主席团", ["实行"], "民主集中制的原则"⟩
theorem rule_645dd113abd4_3 (e : Evidence) (f : String → Fact) :
    ((review check_645dd113abd4_3 e).1 = .recorded ↔
      check_645dd113abd4_3.verbs ≠ [] ∧ e.scope check_645dd113abd4_3.context = .yes ∧
      e.sameSubject check_645dd113abd4_3.subject = .yes ∧
      ∀ v ∈ check_645dd113abd4_3.verbs, e.measure v check_645dd113abd4_3.subject = .yes) ∧
    review check_645dd113abd4_3 {e with outcome := f} = ((review check_645dd113abd4_3 e).1, f check_645dd113abd4_3.subject) :=
  ⟨recorded_iff check_645dd113abd4_3 e, outcome_independent check_645dd113abd4_3 e f⟩
example : tests check_645dd113abd4_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第七条（节选）　广播、电视、报刊、互联网等媒体加大政策宣传解读力度、加强舆论引导，推动形成正确的就业、用人和服务导向，营造有利于就业创业的良好氛围。
工作措施与目标分列核对
-/
def check_7dddee3249dd_7 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", ["加大"], "政策宣传解读力度、加强舆论引导，推动形成正确的就业、用人和服务导向，营造有利于就业创业的良好氛围"⟩
theorem rule_7dddee3249dd_7 (e : Evidence) (f : String → Fact) :
    ((review check_7dddee3249dd_7 e).1 = .recorded ↔
      check_7dddee3249dd_7.verbs ≠ [] ∧ e.scope check_7dddee3249dd_7.context = .yes ∧
      e.sameSubject check_7dddee3249dd_7.subject = .yes ∧
      ∀ v ∈ check_7dddee3249dd_7.verbs, e.measure v check_7dddee3249dd_7.subject = .yes) ∧
    review check_7dddee3249dd_7 {e with outcome := f} = ((review check_7dddee3249dd_7 e).1, f check_7dddee3249dd_7.subject) :=
  ⟨recorded_iff check_7dddee3249dd_7 e, outcome_independent check_7dddee3249dd_7 e f⟩
example : tests check_7dddee3249dd_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第十八条（节选）　鼓励和支持人力资源服务机构与企业、高等学校、科研院所、中等职业学校、技工学校、社会组织等开展合作，促进人才的供求对接、合理配置，引导企业参与学校专业规划、教学设计、课程设置、实习实训等，推动现代产业学院建设，促进产学研用相结合。
两项措施逐项核对
-/
def check_7dddee3249dd_18 : Rule :=
  ⟨"", ["鼓励", "支持"], "人力资源服务机构与企业、高等学校、科研院所、中等职业学校、技工学校、社会组织等开展合作，促进人才的供求对接、合理配置，引导企业参与学校专业规划、教学设计、课程设置、实习实训等，推动现代产业学院建设，促进产学研用相结合"⟩
theorem rule_7dddee3249dd_18 (e : Evidence) (f : String → Fact) :
    ((review check_7dddee3249dd_18 e).1 = .recorded ↔
      check_7dddee3249dd_18.verbs ≠ [] ∧ e.scope check_7dddee3249dd_18.context = .yes ∧
      e.sameSubject check_7dddee3249dd_18.subject = .yes ∧
      ∀ v ∈ check_7dddee3249dd_18.verbs, e.measure v check_7dddee3249dd_18.subject = .yes) ∧
    review check_7dddee3249dd_18 {e with outcome := f} = ((review check_7dddee3249dd_18 e).1, f check_7dddee3249dd_18.subject) :=
  ⟨recorded_iff check_7dddee3249dd_18 e, outcome_independent check_7dddee3249dd_18 e f⟩
example : tests check_7dddee3249dd_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第六条（节选）　居民委员会、村民委员会发挥自治功能，协助开展养老服务工作。
工作措施与目标分列核对
-/
def check_a83ad8cdf931_6 : Rule :=
  ⟨"居民委员会、村民委员会", ["发挥"], "自治功能，协助开展养老服务工作"⟩
theorem rule_a83ad8cdf931_6 (e : Evidence) (f : String → Fact) :
    ((review check_a83ad8cdf931_6 e).1 = .recorded ↔
      check_a83ad8cdf931_6.verbs ≠ [] ∧ e.scope check_a83ad8cdf931_6.context = .yes ∧
      e.sameSubject check_a83ad8cdf931_6.subject = .yes ∧
      ∀ v ∈ check_a83ad8cdf931_6.verbs, e.measure v check_a83ad8cdf931_6.subject = .yes) ∧
    review check_a83ad8cdf931_6 {e with outcome := f} = ((review check_a83ad8cdf931_6 e).1, f check_a83ad8cdf931_6.subject) :=
  ⟨recorded_iff check_a83ad8cdf931_6 e, outcome_independent check_a83ad8cdf931_6 e f⟩
example : tests check_a83ad8cdf931_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第六条（节选）　政府鼓励发展农业资源保护事业，加强综合利用和节约农业资源的科研、教育、宣传及成果应用工作。
工作措施与目标分列核对
-/
def check_fab2807a45f4_6 : Rule :=
  ⟨"政府", ["鼓励"], "发展农业资源保护事业，加强综合利用和节约农业资源的科研、教育、宣传及成果应用工作"⟩
theorem rule_fab2807a45f4_6 (e : Evidence) (f : String → Fact) :
    ((review check_fab2807a45f4_6 e).1 = .recorded ↔
      check_fab2807a45f4_6.verbs ≠ [] ∧ e.scope check_fab2807a45f4_6.context = .yes ∧
      e.sameSubject check_fab2807a45f4_6.subject = .yes ∧
      ∀ v ∈ check_fab2807a45f4_6.verbs, e.measure v check_fab2807a45f4_6.subject = .yes) ∧
    review check_fab2807a45f4_6 {e with outcome := f} = ((review check_fab2807a45f4_6 e).1, f check_fab2807a45f4_6.subject) :=
  ⟨recorded_iff check_fab2807a45f4_6 e, outcome_independent check_fab2807a45f4_6 e f⟩
example : tests check_fab2807a45f4_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十四条（节选）　鼓励科研机构、高等院校和种子企业引进高层次种业人才，对符合本省有关规定的高层次种业人才给予相应政策支持。
工作措施与目标分列核对
-/
def check_84f422e01734_34 : Rule :=
  ⟨"", ["鼓励"], "科研机构、高等院校和种子企业引进高层次种业人才，对符合本省有关规定的高层次种业人才给予相应政策支持"⟩
theorem rule_84f422e01734_34 (e : Evidence) (f : String → Fact) :
    ((review check_84f422e01734_34 e).1 = .recorded ↔
      check_84f422e01734_34.verbs ≠ [] ∧ e.scope check_84f422e01734_34.context = .yes ∧
      e.sameSubject check_84f422e01734_34.subject = .yes ∧
      ∀ v ∈ check_84f422e01734_34.verbs, e.measure v check_84f422e01734_34.subject = .yes) ∧
    review check_84f422e01734_34 {e with outcome := f} = ((review check_84f422e01734_34 e).1, f check_84f422e01734_34.subject) :=
  ⟨recorded_iff check_84f422e01734_34 e, outcome_independent check_84f422e01734_34 e f⟩
example : tests check_84f422e01734_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二条（节选）　本省各级人民代表大会常务委员会开展规范性文件备案审查工作，适用本条例。
工作措施与目标分列核对
-/
def check_21c4442da8a2_2 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", ["开展"], "规范性文件备案审查工作，适用本条例"⟩
theorem rule_21c4442da8a2_2 (e : Evidence) (f : String → Fact) :
    ((review check_21c4442da8a2_2 e).1 = .recorded ↔
      check_21c4442da8a2_2.verbs ≠ [] ∧ e.scope check_21c4442da8a2_2.context = .yes ∧
      e.sameSubject check_21c4442da8a2_2.subject = .yes ∧
      ∀ v ∈ check_21c4442da8a2_2.verbs, e.measure v check_21c4442da8a2_2.subject = .yes) ∧
    review check_21c4442da8a2_2 {e with outcome := f} = ((review check_21c4442da8a2_2 e).1, f check_21c4442da8a2_2.subject) :=
  ⟨recorded_iff check_21c4442da8a2_2 e, outcome_independent check_21c4442da8a2_2 e f⟩
example : tests check_21c4442da8a2_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第九条（节选）　省政府建立失业保险调剂金（以下简称调剂金）。
工作措施与目标分列核对
-/
def check_3aadb7c6210c_9 : Rule :=
  ⟨"省政府", ["建立"], "失业保险调剂金（以下简称调剂金）"⟩
theorem rule_3aadb7c6210c_9 (e : Evidence) (f : String → Fact) :
    ((review check_3aadb7c6210c_9 e).1 = .recorded ↔
      check_3aadb7c6210c_9.verbs ≠ [] ∧ e.scope check_3aadb7c6210c_9.context = .yes ∧
      e.sameSubject check_3aadb7c6210c_9.subject = .yes ∧
      ∀ v ∈ check_3aadb7c6210c_9.verbs, e.measure v check_3aadb7c6210c_9.subject = .yes) ∧
    review check_3aadb7c6210c_9 {e with outcome := f} = ((review check_3aadb7c6210c_9 e).1, f check_3aadb7c6210c_9.subject) :=
  ⟨recorded_iff check_3aadb7c6210c_9 e, outcome_independent check_3aadb7c6210c_9 e f⟩
example : tests check_3aadb7c6210c_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十三条（节选）　鼓励保险机构开展科技成果转化方面的保险业务，支持金融机构、资本市场、创业风险投资机构参与科技成果转化活动。
工作措施与目标分列核对
-/
def check_41c39ffe8a20_13 : Rule :=
  ⟨"", ["鼓励"], "保险机构开展科技成果转化方面的保险业务，支持金融机构、资本市场、创业风险投资机构参与科技成果转化活动"⟩
theorem rule_41c39ffe8a20_13 (e : Evidence) (f : String → Fact) :
    ((review check_41c39ffe8a20_13 e).1 = .recorded ↔
      check_41c39ffe8a20_13.verbs ≠ [] ∧ e.scope check_41c39ffe8a20_13.context = .yes ∧
      e.sameSubject check_41c39ffe8a20_13.subject = .yes ∧
      ∀ v ∈ check_41c39ffe8a20_13.verbs, e.measure v check_41c39ffe8a20_13.subject = .yes) ∧
    review check_41c39ffe8a20_13 {e with outcome := f} = ((review check_41c39ffe8a20_13 e).1, f check_41c39ffe8a20_13.subject) :=
  ⟨recorded_iff check_41c39ffe8a20_13 e, outcome_independent check_41c39ffe8a20_13 e f⟩
example : tests check_41c39ffe8a20_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二十一条（节选）　鼓励政策性农业保险机构和商业保险机构开发适合农民专业合作社特点的保险产品，为农民专业合作社的生产经营提供各类农业保险服务。
工作措施与目标分列核对
-/
def check_7ce4974ab7a9_21 : Rule :=
  ⟨"", ["鼓励"], "政策性农业保险机构和商业保险机构开发适合农民专业合作社特点的保险产品，为农民专业合作社的生产经营提供各类农业保险服务"⟩
theorem rule_7ce4974ab7a9_21 (e : Evidence) (f : String → Fact) :
    ((review check_7ce4974ab7a9_21 e).1 = .recorded ↔
      check_7ce4974ab7a9_21.verbs ≠ [] ∧ e.scope check_7ce4974ab7a9_21.context = .yes ∧
      e.sameSubject check_7ce4974ab7a9_21.subject = .yes ∧
      ∀ v ∈ check_7ce4974ab7a9_21.verbs, e.measure v check_7ce4974ab7a9_21.subject = .yes) ∧
    review check_7ce4974ab7a9_21 {e with outcome := f} = ((review check_7ce4974ab7a9_21 e).1, f check_7ce4974ab7a9_21.subject) :=
  ⟨recorded_iff check_7ce4974ab7a9_21 e, outcome_independent check_7ce4974ab7a9_21 e f⟩
example : tests check_7ce4974ab7a9_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第二十二条（节选）　鼓励盘活利用闲置宅基地和闲置住宅，保障和支持乡（镇）村公共设施、公益事业以及集体经营性建设用地需求。
工作措施与目标分列核对
-/
def check_95eea9813571_22 : Rule :=
  ⟨"", ["鼓励"], "盘活利用闲置宅基地和闲置住宅，保障和支持乡（镇）村公共设施、公益事业以及集体经营性建设用地需求"⟩
theorem rule_95eea9813571_22 (e : Evidence) (f : String → Fact) :
    ((review check_95eea9813571_22 e).1 = .recorded ↔
      check_95eea9813571_22.verbs ≠ [] ∧ e.scope check_95eea9813571_22.context = .yes ∧
      e.sameSubject check_95eea9813571_22.subject = .yes ∧
      ∀ v ∈ check_95eea9813571_22.verbs, e.measure v check_95eea9813571_22.subject = .yes) ∧
    review check_95eea9813571_22 {e with outcome := f} = ((review check_95eea9813571_22 e).1, f check_95eea9813571_22.subject) :=
  ⟨recorded_iff check_95eea9813571_22 e, outcome_independent check_95eea9813571_22 e f⟩
example : tests check_95eea9813571_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第三十三条（节选）　国家鼓励企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件。
工作措施与目标分列核对
-/
def check_64cbf5323ab4_33 : Rule :=
  ⟨"国家", ["鼓励"], "企业事业单位、基层群众性自治组织和其他组织为开展志愿服务提供场所和其他便利条件"⟩
theorem rule_64cbf5323ab4_33 (e : Evidence) (f : String → Fact) :
    ((review check_64cbf5323ab4_33 e).1 = .recorded ↔
      check_64cbf5323ab4_33.verbs ≠ [] ∧ e.scope check_64cbf5323ab4_33.context = .yes ∧
      e.sameSubject check_64cbf5323ab4_33.subject = .yes ∧
      ∀ v ∈ check_64cbf5323ab4_33.verbs, e.measure v check_64cbf5323ab4_33.subject = .yes) ∧
    review check_64cbf5323ab4_33 {e with outcome := f} = ((review check_64cbf5323ab4_33 e).1, f check_64cbf5323ab4_33.subject) :=
  ⟨recorded_iff check_64cbf5323ab4_33 e, outcome_independent check_64cbf5323ab4_33 e f⟩
example : tests check_64cbf5323ab4_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十七条（节选）　省、市、县人民政府保障用本民族语言文字和汉语言文字授课（以下简称双语教学）的学校的师资和经费投入。
工作措施与目标分列核对
-/
def check_9c78eff26d9c_17 : Rule :=
  ⟨"省、市、县人民政府", ["保障"], "用本民族语言文字和汉语言文字授课（以下简称双语教学）的学校的师资和经费投入"⟩
theorem rule_9c78eff26d9c_17 (e : Evidence) (f : String → Fact) :
    ((review check_9c78eff26d9c_17 e).1 = .recorded ↔
      check_9c78eff26d9c_17.verbs ≠ [] ∧ e.scope check_9c78eff26d9c_17.context = .yes ∧
      e.sameSubject check_9c78eff26d9c_17.subject = .yes ∧
      ∀ v ∈ check_9c78eff26d9c_17.verbs, e.measure v check_9c78eff26d9c_17.subject = .yes) ∧
    review check_9c78eff26d9c_17 {e with outcome := f} = ((review check_9c78eff26d9c_17 e).1, f check_9c78eff26d9c_17.subject) :=
  ⟨recorded_iff check_9c78eff26d9c_17 e, outcome_independent check_9c78eff26d9c_17 e f⟩
example : tests check_9c78eff26d9c_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十九条（节选）　鼓励社会力量对文明行为促进工作提供财力、物力支持。
工作措施与目标分列核对
-/
def check_20b8f0a91543_29 : Rule :=
  ⟨"", ["鼓励"], "社会力量对文明行为促进工作提供财力、物力支持"⟩
theorem rule_20b8f0a91543_29 (e : Evidence) (f : String → Fact) :
    ((review check_20b8f0a91543_29 e).1 = .recorded ↔
      check_20b8f0a91543_29.verbs ≠ [] ∧ e.scope check_20b8f0a91543_29.context = .yes ∧
      e.sameSubject check_20b8f0a91543_29.subject = .yes ∧
      ∀ v ∈ check_20b8f0a91543_29.verbs, e.measure v check_20b8f0a91543_29.subject = .yes) ∧
    review check_20b8f0a91543_29 {e with outcome := f} = ((review check_20b8f0a91543_29 e).1, f check_20b8f0a91543_29.subject) :=
  ⟨recorded_iff check_20b8f0a91543_29 e, outcome_independent check_20b8f0a91543_29 e f⟩
example : tests check_20b8f0a91543_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十五条（节选）　鼓励和扶持实施适应振兴老工业基地需要的职业教育的民办学校、在贫困地区设立职业教育的民办学校。
两项措施逐项核对
-/
def check_91b213a26f54_25 : Rule :=
  ⟨"", ["鼓励", "扶持"], "实施适应振兴老工业基地需要的职业教育的民办学校、在贫困地区设立职业教育的民办学校"⟩
theorem rule_91b213a26f54_25 (e : Evidence) (f : String → Fact) :
    ((review check_91b213a26f54_25 e).1 = .recorded ↔
      check_91b213a26f54_25.verbs ≠ [] ∧ e.scope check_91b213a26f54_25.context = .yes ∧
      e.sameSubject check_91b213a26f54_25.subject = .yes ∧
      ∀ v ∈ check_91b213a26f54_25.verbs, e.measure v check_91b213a26f54_25.subject = .yes) ∧
    review check_91b213a26f54_25 {e with outcome := f} = ((review check_91b213a26f54_25 e).1, f check_91b213a26f54_25.subject) :=
  ⟨recorded_iff check_91b213a26f54_25 e, outcome_independent check_91b213a26f54_25 e f⟩
example : tests check_91b213a26f54_25 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第二十七条（节选）　鼓励社会基金组织为民办学校提供贷款担保，鼓励信托机构利用信托手段筹集资金支持民办学校的发展。
工作措施与目标分列核对
-/
def check_91b213a26f54_27 : Rule :=
  ⟨"", ["鼓励"], "社会基金组织为民办学校提供贷款担保，鼓励信托机构利用信托手段筹集资金支持民办学校的发展"⟩
theorem rule_91b213a26f54_27 (e : Evidence) (f : String → Fact) :
    ((review check_91b213a26f54_27 e).1 = .recorded ↔
      check_91b213a26f54_27.verbs ≠ [] ∧ e.scope check_91b213a26f54_27.context = .yes ∧
      e.sameSubject check_91b213a26f54_27.subject = .yes ∧
      ∀ v ∈ check_91b213a26f54_27.verbs, e.measure v check_91b213a26f54_27.subject = .yes) ∧
    review check_91b213a26f54_27 {e with outcome := f} = ((review check_91b213a26f54_27 e).1, f check_91b213a26f54_27.subject) :=
  ⟨recorded_iff check_91b213a26f54_27 e, outcome_independent check_91b213a26f54_27 e f⟩
example : tests check_91b213a26f54_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第十四条（节选）　鼓励法学专家、优秀法律工作者等加入法治宣传教育讲师团，鼓励司法和行政执法人员、法律服务人员、大专院校法律专业师生加入普法志愿者队伍，参与有关单位和部门开展的法律咨询、法治讲座、法律援助等活动。
工作措施与目标分列核对
-/
def check_5723ff26baf8_14 : Rule :=
  ⟨"", ["鼓励"], "法学专家、优秀法律工作者等加入法治宣传教育讲师团，鼓励司法和行政执法人员、法律服务人员、大专院校法律专业师生加入普法志愿者队伍，参与有关单位和部门开展的法律咨询、法治讲座、法律援助等活动"⟩
theorem rule_5723ff26baf8_14 (e : Evidence) (f : String → Fact) :
    ((review check_5723ff26baf8_14 e).1 = .recorded ↔
      check_5723ff26baf8_14.verbs ≠ [] ∧ e.scope check_5723ff26baf8_14.context = .yes ∧
      e.sameSubject check_5723ff26baf8_14.subject = .yes ∧
      ∀ v ∈ check_5723ff26baf8_14.verbs, e.measure v check_5723ff26baf8_14.subject = .yes) ∧
    review check_5723ff26baf8_14 {e with outcome := f} = ((review check_5723ff26baf8_14 e).1, f check_5723ff26baf8_14.subject) :=
  ⟨recorded_iff check_5723ff26baf8_14 e, outcome_independent check_5723ff26baf8_14 e f⟩
example : tests check_5723ff26baf8_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第五条（节选）　引导、扶持畜禽定点屠宰厂进行技术改造和创新，鼓励其向标准化、规模化、产业化方向发展，推广质量管理体系认证。
两项措施逐项核对
-/
def check_c7178334f4ab_5 : Rule :=
  ⟨"", ["引导", "扶持"], "畜禽定点屠宰厂进行技术改造和创新，鼓励其向标准化、规模化、产业化方向发展，推广质量管理体系认证"⟩
theorem rule_c7178334f4ab_5 (e : Evidence) (f : String → Fact) :
    ((review check_c7178334f4ab_5 e).1 = .recorded ↔
      check_c7178334f4ab_5.verbs ≠ [] ∧ e.scope check_c7178334f4ab_5.context = .yes ∧
      e.sameSubject check_c7178334f4ab_5.subject = .yes ∧
      ∀ v ∈ check_c7178334f4ab_5.verbs, e.measure v check_c7178334f4ab_5.subject = .yes) ∧
    review check_c7178334f4ab_5 {e with outcome := f} = ((review check_c7178334f4ab_5 e).1, f check_c7178334f4ab_5.subject) :=
  ⟨recorded_iff check_c7178334f4ab_5 e, outcome_independent check_c7178334f4ab_5 e f⟩
example : tests check_c7178334f4ab_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十五条（节选）　鼓励企业完善职工继续教育、技术技能培训、考核和专业技术职务聘任等制度，支持建设职业技能培训示范基地、技能大师工作室、劳模和工匠人才创新工作室等技能人才培养平台，畅通技术技能人才职业发展通道，推动职工参加技术创新活动。
工作措施与目标分列核对
-/
def check_7cb127f765c1_35 : Rule :=
  ⟨"", ["鼓励"], "企业完善职工继续教育、技术技能培训、考核和专业技术职务聘任等制度，支持建设职业技能培训示范基地、技能大师工作室、劳模和工匠人才创新工作室等技能人才培养平台，畅通技术技能人才职业发展通道，推动职工参加技术创新活动"⟩
theorem rule_7cb127f765c1_35 (e : Evidence) (f : String → Fact) :
    ((review check_7cb127f765c1_35 e).1 = .recorded ↔
      check_7cb127f765c1_35.verbs ≠ [] ∧ e.scope check_7cb127f765c1_35.context = .yes ∧
      e.sameSubject check_7cb127f765c1_35.subject = .yes ∧
      ∀ v ∈ check_7cb127f765c1_35.verbs, e.measure v check_7cb127f765c1_35.subject = .yes) ∧
    review check_7cb127f765c1_35 {e with outcome := f} = ((review check_7cb127f765c1_35 e).1, f check_7cb127f765c1_35.subject) :=
  ⟨recorded_iff check_7cb127f765c1_35 e, outcome_independent check_7cb127f765c1_35 e f⟩
example : tests check_7cb127f765c1_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十六条（节选）　省、市、县人民政府鼓励和支持农村集体经济组织、新型农业经营主体、农民用水合作组织和个人建设农业节约用水灌溉设施，支持缺水地区修建蓄水池、塘坝等拦蓄雨水设施。
两项措施逐项核对
-/
def check_cb89febb3c18_16 : Rule :=
  ⟨"省、市、县人民政府", ["鼓励", "支持"], "农村集体经济组织、新型农业经营主体、农民用水合作组织和个人建设农业节约用水灌溉设施，支持缺水地区修建蓄水池、塘坝等拦蓄雨水设施"⟩
theorem rule_cb89febb3c18_16 (e : Evidence) (f : String → Fact) :
    ((review check_cb89febb3c18_16 e).1 = .recorded ↔
      check_cb89febb3c18_16.verbs ≠ [] ∧ e.scope check_cb89febb3c18_16.context = .yes ∧
      e.sameSubject check_cb89febb3c18_16.subject = .yes ∧
      ∀ v ∈ check_cb89febb3c18_16.verbs, e.measure v check_cb89febb3c18_16.subject = .yes) ∧
    review check_cb89febb3c18_16 {e with outcome := f} = ((review check_cb89febb3c18_16 e).1, f check_cb89febb3c18_16.subject) :=
  ⟨recorded_iff check_cb89febb3c18_16 e, outcome_independent check_cb89febb3c18_16 e f⟩
example : tests check_cb89febb3c18_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第八条（节选）　省、市、县人民政府建立本级非物质文化遗产代表性项目名录（以下简称代表性项目名录），将本行政区域内体现优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产列入名录予以保护。
工作措施与目标分列核对
-/
def check_2465e5b3a339_8 : Rule :=
  ⟨"省、市、县人民政府", ["建立"], "本级非物质文化遗产代表性项目名录（以下简称代表性项目名录），将本行政区域内体现优秀传统文化，具有历史、文学、艺术、科学价值的非物质文化遗产列入名录予以保护"⟩
theorem rule_2465e5b3a339_8 (e : Evidence) (f : String → Fact) :
    ((review check_2465e5b3a339_8 e).1 = .recorded ↔
      check_2465e5b3a339_8.verbs ≠ [] ∧ e.scope check_2465e5b3a339_8.context = .yes ∧
      e.sameSubject check_2465e5b3a339_8.subject = .yes ∧
      ∀ v ∈ check_2465e5b3a339_8.verbs, e.measure v check_2465e5b3a339_8.subject = .yes) ∧
    review check_2465e5b3a339_8 {e with outcome := f} = ((review check_2465e5b3a339_8 e).1, f check_2465e5b3a339_8.subject) :=
  ⟨recorded_iff check_2465e5b3a339_8 e, outcome_independent check_2465e5b3a339_8 e f⟩
example : tests check_2465e5b3a339_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
