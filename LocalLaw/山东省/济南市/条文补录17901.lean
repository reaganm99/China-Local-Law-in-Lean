import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十一条（节选）　市民服务热线实行二十四小时工作制（含节假日），全时段受理热线事项。
制度和政策行动的记录与成效分核
-/
def check_55188a4fd589_21 : Rule :=
  ⟨"市民服务热线", ["实行"], "二十四小时工作制（含节假日），全时段受理热线事项"⟩
theorem rule_55188a4fd589_21 (e : Evidence) (f : String → Fact) :
    ((review check_55188a4fd589_21 e).1 = .recorded ↔
      check_55188a4fd589_21.verbs ≠ [] ∧ e.scope check_55188a4fd589_21.context = .yes ∧
      e.sameSubject check_55188a4fd589_21.subject = .yes ∧
      ∀ v ∈ check_55188a4fd589_21.verbs, e.measure v check_55188a4fd589_21.subject = .yes) ∧
    review check_55188a4fd589_21 {e with outcome := f} = ((review check_55188a4fd589_21 e).1, f check_55188a4fd589_21.subject) :=
  ⟨recorded_iff check_55188a4fd589_21 e, outcome_independent check_55188a4fd589_21 e f⟩
example : tests check_55188a4fd589_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第八条（节选）　鼓励乡镇企业科技创新,发展高新技术产业,开发新产品、新技术、新工艺,利用废旧资源为主要原料进行生产;
制度和政策行动的记录与成效分核
-/
def check_e36ff1fd41be_8 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励"], "乡镇企业科技创新,发展高新技术产业,开发新产品、新技术、新工艺,利用废旧资源为主要原料进行生产"⟩
theorem rule_e36ff1fd41be_8 (e : Evidence) (f : String → Fact) :
    ((review check_e36ff1fd41be_8 e).1 = .recorded ↔
      check_e36ff1fd41be_8.verbs ≠ [] ∧ e.scope check_e36ff1fd41be_8.context = .yes ∧
      e.sameSubject check_e36ff1fd41be_8.subject = .yes ∧
      ∀ v ∈ check_e36ff1fd41be_8.verbs, e.measure v check_e36ff1fd41be_8.subject = .yes) ∧
    review check_e36ff1fd41be_8 {e with outcome := f} = ((review check_e36ff1fd41be_8 e).1, f check_e36ff1fd41be_8.subject) :=
  ⟨recorded_iff check_e36ff1fd41be_8 e, outcome_independent check_e36ff1fd41be_8 e f⟩
example : tests check_e36ff1fd41be_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十九条（节选）　粮店、煤店、液化气站对老年人购粮、买煤、换气实行优先，对行动不便的孤寡老年人免费送粮、送煤、送气到户。
制度和政策行动的记录与成效分核
-/
def check_a7c6648bb08a_19 : Rule :=
  ⟨"粮店、煤店、液化气站对老年人购粮、买煤、换气", ["实行"], "优先，对行动不便的孤寡老年人免费送粮、送煤、送气到户"⟩
theorem rule_a7c6648bb08a_19 (e : Evidence) (f : String → Fact) :
    ((review check_a7c6648bb08a_19 e).1 = .recorded ↔
      check_a7c6648bb08a_19.verbs ≠ [] ∧ e.scope check_a7c6648bb08a_19.context = .yes ∧
      e.sameSubject check_a7c6648bb08a_19.subject = .yes ∧
      ∀ v ∈ check_a7c6648bb08a_19.verbs, e.measure v check_a7c6648bb08a_19.subject = .yes) ∧
    review check_a7c6648bb08a_19 {e with outcome := f} = ((review check_a7c6648bb08a_19 e).1, f check_a7c6648bb08a_19.subject) :=
  ⟨recorded_iff check_a7c6648bb08a_19 e, outcome_independent check_a7c6648bb08a_19 e f⟩
example : tests check_a7c6648bb08a_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十七条（节选）　农村公路建设项目依法实行安全生产责任制、工程质量责任追究制、质量缺陷责任期和质量保证金制度。
制度和政策行动的记录与成效分核
-/
def check_52e8080f99df_17 : Rule :=
  ⟨"农村公路建设项目依法", ["实行"], "安全生产责任制、工程质量责任追究制、质量缺陷责任期和质量保证金制度"⟩
theorem rule_52e8080f99df_17 (e : Evidence) (f : String → Fact) :
    ((review check_52e8080f99df_17 e).1 = .recorded ↔
      check_52e8080f99df_17.verbs ≠ [] ∧ e.scope check_52e8080f99df_17.context = .yes ∧
      e.sameSubject check_52e8080f99df_17.subject = .yes ∧
      ∀ v ∈ check_52e8080f99df_17.verbs, e.measure v check_52e8080f99df_17.subject = .yes) ∧
    review check_52e8080f99df_17 {e with outcome := f} = ((review check_52e8080f99df_17 e).1, f check_52e8080f99df_17.subject) :=
  ⟨recorded_iff check_52e8080f99df_17 e, outcome_independent check_52e8080f99df_17 e f⟩
example : tests check_52e8080f99df_17 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四条（节选）　生活垃圾源头减量与分类管理工作遵循政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，促进生活垃圾减量化、资源化和无害化。
制度和政策行动的记录与成效分核
-/
def check_5792722dfe78_4 : Rule :=
  ⟨"生活垃圾源头减量与分类管理工作", ["遵循"], "政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，促进生活垃圾减量化、资源化和无害化"⟩
theorem rule_5792722dfe78_4 (e : Evidence) (f : String → Fact) :
    ((review check_5792722dfe78_4 e).1 = .recorded ↔
      check_5792722dfe78_4.verbs ≠ [] ∧ e.scope check_5792722dfe78_4.context = .yes ∧
      e.sameSubject check_5792722dfe78_4.subject = .yes ∧
      ∀ v ∈ check_5792722dfe78_4.verbs, e.measure v check_5792722dfe78_4.subject = .yes) ∧
    review check_5792722dfe78_4 {e with outcome := f} = ((review check_5792722dfe78_4 e).1, f check_5792722dfe78_4.subject) :=
  ⟨recorded_iff check_5792722dfe78_4 e, outcome_independent check_5792722dfe78_4 e f⟩
example : tests check_5792722dfe78_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第六条（节选）　高新区享受国家和省、市扶持高新技术产业发展的各项优惠政策。
制度和政策行动的记录与成效分核
-/
def check_83f3af86cb9d_6 : Rule :=
  ⟨"高新区享受国家和省、市", ["扶持"], "高新技术产业发展的各项优惠政策"⟩
theorem rule_83f3af86cb9d_6 (e : Evidence) (f : String → Fact) :
    ((review check_83f3af86cb9d_6 e).1 = .recorded ↔
      check_83f3af86cb9d_6.verbs ≠ [] ∧ e.scope check_83f3af86cb9d_6.context = .yes ∧
      e.sameSubject check_83f3af86cb9d_6.subject = .yes ∧
      ∀ v ∈ check_83f3af86cb9d_6.verbs, e.measure v check_83f3af86cb9d_6.subject = .yes) ∧
    review check_83f3af86cb9d_6 {e with outcome := f} = ((review check_83f3af86cb9d_6 e).1, f check_83f3af86cb9d_6.subject) :=
  ⟨recorded_iff check_83f3af86cb9d_6 e, outcome_independent check_83f3af86cb9d_6 e f⟩
example : tests check_83f3af86cb9d_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第五十一条（节选）　高新区管委会是市人民政府的派出机构，行使市人民政府授予的市级管理权限，对高新区实行统一领导和统一管理。
制度和政策行动的记录与成效分核
-/
def check_83f3af86cb9d_51 : Rule :=
  ⟨"高新区管委会是市人民政府的派出机构，行使市人民政府授予的市级管理权限，对高新区", ["实行"], "统一领导和统一管理"⟩
theorem rule_83f3af86cb9d_51 (e : Evidence) (f : String → Fact) :
    ((review check_83f3af86cb9d_51 e).1 = .recorded ↔
      check_83f3af86cb9d_51.verbs ≠ [] ∧ e.scope check_83f3af86cb9d_51.context = .yes ∧
      e.sameSubject check_83f3af86cb9d_51.subject = .yes ∧
      ∀ v ∈ check_83f3af86cb9d_51.verbs, e.measure v check_83f3af86cb9d_51.subject = .yes) ∧
    review check_83f3af86cb9d_51 {e with outcome := f} = ((review check_83f3af86cb9d_51 e).1, f check_83f3af86cb9d_51.subject) :=
  ⟨recorded_iff check_83f3af86cb9d_51 e, outcome_independent check_83f3af86cb9d_51 e f⟩
example : tests check_83f3af86cb9d_51 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
