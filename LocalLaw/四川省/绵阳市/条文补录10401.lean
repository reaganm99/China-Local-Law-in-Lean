import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六十二条（节选）　市人民代表大会常务委员会加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。
工作措施与目标分列核对
-/
def check_72594047bd5b_62 : Rule :=
  ⟨"市人民代表大会常务委员会", ["加强"], "立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切"⟩
theorem rule_72594047bd5b_62 (e : Evidence) (f : String → Fact) :
    ((review check_72594047bd5b_62 e).1 = .recorded ↔
      check_72594047bd5b_62.verbs ≠ [] ∧ e.scope check_72594047bd5b_62.context = .yes ∧
      e.sameSubject check_72594047bd5b_62.subject = .yes ∧
      ∀ v ∈ check_72594047bd5b_62.verbs, e.measure v check_72594047bd5b_62.subject = .yes) ∧
    review check_72594047bd5b_62 {e with outcome := f} = ((review check_72594047bd5b_62 e).1, f check_72594047bd5b_62.subject) :=
  ⟨recorded_iff check_72594047bd5b_62 e, outcome_independent check_72594047bd5b_62 e f⟩
example : tests check_72594047bd5b_62 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十四条（节选）　本市实行市容和环境卫生管理执法协管员制度。
工作措施与目标分列核对
-/
def check_76429ab315e3_64 : Rule :=
  ⟨"本市", ["实行"], "市容和环境卫生管理执法协管员制度"⟩
theorem rule_76429ab315e3_64 (e : Evidence) (f : String → Fact) :
    ((review check_76429ab315e3_64 e).1 = .recorded ↔
      check_76429ab315e3_64.verbs ≠ [] ∧ e.scope check_76429ab315e3_64.context = .yes ∧
      e.sameSubject check_76429ab315e3_64.subject = .yes ∧
      ∀ v ∈ check_76429ab315e3_64.verbs, e.measure v check_76429ab315e3_64.subject = .yes) ∧
    review check_76429ab315e3_64 {e with outcome := f} = ((review check_76429ab315e3_64 e).1, f check_76429ab315e3_64.subject) :=
  ⟨recorded_iff check_76429ab315e3_64 e, outcome_independent check_76429ab315e3_64 e f⟩
example : tests check_76429ab315e3_64 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十五条（节选）　市、县（市、区）人民政府引导现有工业企业入驻工业集聚区。
工作措施与目标分列核对
-/
def check_958467b713fd_15 : Rule :=
  ⟨"市、县（市、区）人民政府", ["引导"], "现有工业企业入驻工业集聚区"⟩
theorem rule_958467b713fd_15 (e : Evidence) (f : String → Fact) :
    ((review check_958467b713fd_15 e).1 = .recorded ↔
      check_958467b713fd_15.verbs ≠ [] ∧ e.scope check_958467b713fd_15.context = .yes ∧
      e.sameSubject check_958467b713fd_15.subject = .yes ∧
      ∀ v ∈ check_958467b713fd_15.verbs, e.measure v check_958467b713fd_15.subject = .yes) ∧
    review check_958467b713fd_15 {e with outcome := f} = ((review check_958467b713fd_15 e).1, f check_958467b713fd_15.subject) :=
  ⟨recorded_iff check_958467b713fd_15 e, outcome_independent check_958467b713fd_15 e f⟩
example : tests check_958467b713fd_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第二十九条（节选）　鼓励社会资本参与大件生活垃圾收集、运输和处理。
工作措施与目标分列核对
-/
def check_f64256987074_29 : Rule :=
  ⟨"", ["鼓励"], "社会资本参与大件生活垃圾收集、运输和处理"⟩
theorem rule_f64256987074_29 (e : Evidence) (f : String → Fact) :
    ((review check_f64256987074_29 e).1 = .recorded ↔
      check_f64256987074_29.verbs ≠ [] ∧ e.scope check_f64256987074_29.context = .yes ∧
      e.sameSubject check_f64256987074_29.subject = .yes ∧
      ∀ v ∈ check_f64256987074_29.verbs, e.measure v check_f64256987074_29.subject = .yes) ∧
    review check_f64256987074_29 {e with outcome := f} = ((review check_f64256987074_29 e).1, f check_f64256987074_29.subject) :=
  ⟨recorded_iff check_f64256987074_29 e, outcome_independent check_f64256987074_29 e f⟩
example : tests check_f64256987074_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十九条（节选）　鼓励物业服务人进驻老旧小区和城中村居民小区，支持社会资本参与老旧小区和城中村居民小区的综合整治和物业管理。
工作措施与目标分列核对
-/
def check_f64256987074_39 : Rule :=
  ⟨"", ["鼓励"], "物业服务人进驻老旧小区和城中村居民小区，支持社会资本参与老旧小区和城中村居民小区的综合整治和物业管理"⟩
theorem rule_f64256987074_39 (e : Evidence) (f : String → Fact) :
    ((review check_f64256987074_39 e).1 = .recorded ↔
      check_f64256987074_39.verbs ≠ [] ∧ e.scope check_f64256987074_39.context = .yes ∧
      e.sameSubject check_f64256987074_39.subject = .yes ∧
      ∀ v ∈ check_f64256987074_39.verbs, e.measure v check_f64256987074_39.subject = .yes) ∧
    review check_f64256987074_39 {e with outcome := f} = ((review check_f64256987074_39 e).1, f check_f64256987074_39.subject) :=
  ⟨recorded_iff check_f64256987074_39 e, outcome_independent check_f64256987074_39 e f⟩
example : tests check_f64256987074_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
