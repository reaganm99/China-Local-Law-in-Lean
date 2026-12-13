import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第六十六条（节选）　本条例实施前居民饲养的烈性犬、大型犬的处理办法，由市公安机关制定并公布。
制度和政策行动的记录与成效分核
-/
def check_fe3a14d16910_66 : Rule :=
  ⟨"本条例实施前居民饲养的烈性犬、大型犬的处理办法，由市公安机关", ["制定"], "并公布"⟩
theorem rule_fe3a14d16910_66 (e : Evidence) (f : String → Fact) :
    ((review check_fe3a14d16910_66 e).1 = .recorded ↔
      check_fe3a14d16910_66.verbs ≠ [] ∧ e.scope check_fe3a14d16910_66.context = .yes ∧
      e.sameSubject check_fe3a14d16910_66.subject = .yes ∧
      ∀ v ∈ check_fe3a14d16910_66.verbs, e.measure v check_fe3a14d16910_66.subject = .yes) ∧
    review check_fe3a14d16910_66 {e with outcome := f} = ((review check_fe3a14d16910_66 e).1, f check_fe3a14d16910_66.subject) :=
  ⟨recorded_iff check_fe3a14d16910_66 e, outcome_independent check_fe3a14d16910_66 e f⟩
example : tests check_fe3a14d16910_66 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第六十三条（节选）　保护哈尔滨典型的住宅建筑及街区环境，改善居住建筑群的市政设施，鼓励原住居民依据保护规划要求在原址居住，延续传统的生活方式和社区文脉。
制度和政策行动的记录与成效分核
-/
def check_826390397154_63 : Rule :=
  ⟨"保护哈尔滨典型的住宅建筑及街区环境，改善居住建筑群的市政设施，", ["鼓励"], "原住居民依据保护规划要求在原址居住，延续传统的生活方式和社区文脉"⟩
theorem rule_826390397154_63 (e : Evidence) (f : String → Fact) :
    ((review check_826390397154_63 e).1 = .recorded ↔
      check_826390397154_63.verbs ≠ [] ∧ e.scope check_826390397154_63.context = .yes ∧
      e.sameSubject check_826390397154_63.subject = .yes ∧
      ∀ v ∈ check_826390397154_63.verbs, e.measure v check_826390397154_63.subject = .yes) ∧
    review check_826390397154_63 {e with outcome := f} = ((review check_826390397154_63 e).1, f check_826390397154_63.subject) :=
  ⟨recorded_iff check_826390397154_63 e, outcome_independent check_826390397154_63 e f⟩
example : tests check_826390397154_63 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第三十四条（节选）　生活垃圾中的食品加工、饮食服务、单位供餐等活动中产生的餐厨废弃物实行专用容器贮存，统一收集，密闭运输，无害化、资源化处理。
制度和政策行动的记录与成效分核
-/
def check_3dc8d3147aba_34 : Rule :=
  ⟨"生活垃圾中的食品加工、饮食服务、单位供餐等活动中产生的餐厨废弃物", ["实行"], "专用容器贮存，统一收集，密闭运输，无害化、资源化处理"⟩
theorem rule_3dc8d3147aba_34 (e : Evidence) (f : String → Fact) :
    ((review check_3dc8d3147aba_34 e).1 = .recorded ↔
      check_3dc8d3147aba_34.verbs ≠ [] ∧ e.scope check_3dc8d3147aba_34.context = .yes ∧
      e.sameSubject check_3dc8d3147aba_34.subject = .yes ∧
      ∀ v ∈ check_3dc8d3147aba_34.verbs, e.measure v check_3dc8d3147aba_34.subject = .yes) ∧
    review check_3dc8d3147aba_34 {e with outcome := f} = ((review check_3dc8d3147aba_34 e).1, f check_3dc8d3147aba_34.subject) :=
  ⟨recorded_iff check_3dc8d3147aba_34 e, outcome_independent check_3dc8d3147aba_34 e f⟩
example : tests check_3dc8d3147aba_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第三条（节选）　城市排水与污水处理坚持尊重自然，统筹规划，配套建设，保障安全，综合利用，建设、维护和管理并重的原则。
制度和政策行动的记录与成效分核
-/
def check_36aa82c3d685_3 : Rule :=
  ⟨"城市排水与污水处理", ["坚持"], "尊重自然，统筹规划，配套建设，保障安全，综合利用，建设、维护和管理并重的原则"⟩
theorem rule_36aa82c3d685_3 (e : Evidence) (f : String → Fact) :
    ((review check_36aa82c3d685_3 e).1 = .recorded ↔
      check_36aa82c3d685_3.verbs ≠ [] ∧ e.scope check_36aa82c3d685_3.context = .yes ∧
      e.sameSubject check_36aa82c3d685_3.subject = .yes ∧
      ∀ v ∈ check_36aa82c3d685_3.verbs, e.measure v check_36aa82c3d685_3.subject = .yes) ∧
    review check_36aa82c3d685_3 {e with outcome := f} = ((review check_36aa82c3d685_3 e).1, f check_36aa82c3d685_3.subject) :=
  ⟨recorded_iff check_36aa82c3d685_3 e, outcome_independent check_36aa82c3d685_3 e f⟩
example : tests check_36aa82c3d685_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第四条（节选）　生活垃圾分类管理坚持党委领导、政府主导、社会协同、全民参与、科学规划、城乡统筹、因地制宜、综合利用的原则。
制度和政策行动的记录与成效分核
-/
def check_c24cfc0948b1_4 : Rule :=
  ⟨"生活垃圾分类管理", ["坚持"], "党委领导、政府主导、社会协同、全民参与、科学规划、城乡统筹、因地制宜、综合利用的原则"⟩
theorem rule_c24cfc0948b1_4 (e : Evidence) (f : String → Fact) :
    ((review check_c24cfc0948b1_4 e).1 = .recorded ↔
      check_c24cfc0948b1_4.verbs ≠ [] ∧ e.scope check_c24cfc0948b1_4.context = .yes ∧
      e.sameSubject check_c24cfc0948b1_4.subject = .yes ∧
      ∀ v ∈ check_c24cfc0948b1_4.verbs, e.measure v check_c24cfc0948b1_4.subject = .yes) ∧
    review check_c24cfc0948b1_4 {e with outcome := f} = ((review check_c24cfc0948b1_4 e).1, f check_c24cfc0948b1_4.subject) :=
  ⟨recorded_iff check_c24cfc0948b1_4 e, outcome_independent check_c24cfc0948b1_4 e f⟩
example : tests check_c24cfc0948b1_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
