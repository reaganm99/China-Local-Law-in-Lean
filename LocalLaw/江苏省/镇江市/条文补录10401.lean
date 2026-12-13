import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第七条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_a006f5967c82_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_a006f5967c82_7 (e : Evidence) (f : String → Fact) :
    ((review check_a006f5967c82_7 e).1 = .recorded ↔
      check_a006f5967c82_7.verbs ≠ [] ∧ e.scope check_a006f5967c82_7.context = .yes ∧
      e.sameSubject check_a006f5967c82_7.subject = .yes ∧
      ∀ v ∈ check_a006f5967c82_7.verbs, e.measure v check_a006f5967c82_7.subject = .yes) ∧
    review check_a006f5967c82_7 {e with outcome := f} = ((review check_a006f5967c82_7 e).1, f check_a006f5967c82_7.subject) :=
  ⟨recorded_iff check_a006f5967c82_7 e, outcome_independent check_a006f5967c82_7 e f⟩
example : tests check_a006f5967c82_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十五条（节选）　生态环境部门建立并完善工业固体废物评估机制，定期发布工业固体废物产生种类、数量及利用处置能力等相关信息，对工业固体废物产生和利用处置能力匹配情况进行分析，及时优化管理措施。
两项措施逐项核对
-/
def check_422cbb0e73f5_15 : Rule :=
  ⟨"生态环境部门", ["建立", "完善"], "工业固体废物评估机制，定期发布工业固体废物产生种类、数量及利用处置能力等相关信息，对工业固体废物产生和利用处置能力匹配情况进行分析，及时优化管理措施"⟩
theorem rule_422cbb0e73f5_15 (e : Evidence) (f : String → Fact) :
    ((review check_422cbb0e73f5_15 e).1 = .recorded ↔
      check_422cbb0e73f5_15.verbs ≠ [] ∧ e.scope check_422cbb0e73f5_15.context = .yes ∧
      e.sameSubject check_422cbb0e73f5_15.subject = .yes ∧
      ∀ v ∈ check_422cbb0e73f5_15.verbs, e.measure v check_422cbb0e73f5_15.subject = .yes) ∧
    review check_422cbb0e73f5_15 {e with outcome := f} = ((review check_422cbb0e73f5_15 e).1, f check_422cbb0e73f5_15.subject) :=
  ⟨recorded_iff check_422cbb0e73f5_15 e, outcome_independent check_422cbb0e73f5_15 e f⟩
example : tests check_422cbb0e73f5_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第八条（节选）　鼓励推广采用新技术、新工艺、新设备的防尘措施。
工作措施与目标分列核对
-/
def check_1e7b3b9168d1_8 : Rule :=
  ⟨"", ["鼓励"], "推广采用新技术、新工艺、新设备的防尘措施"⟩
theorem rule_1e7b3b9168d1_8 (e : Evidence) (f : String → Fact) :
    ((review check_1e7b3b9168d1_8 e).1 = .recorded ↔
      check_1e7b3b9168d1_8.verbs ≠ [] ∧ e.scope check_1e7b3b9168d1_8.context = .yes ∧
      e.sameSubject check_1e7b3b9168d1_8.subject = .yes ∧
      ∀ v ∈ check_1e7b3b9168d1_8.verbs, e.measure v check_1e7b3b9168d1_8.subject = .yes) ∧
    review check_1e7b3b9168d1_8 {e with outcome := f} = ((review check_1e7b3b9168d1_8 e).1, f check_1e7b3b9168d1_8.subject) :=
  ⟨recorded_iff check_1e7b3b9168d1_8 e, outcome_independent check_1e7b3b9168d1_8 e f⟩
example : tests check_1e7b3b9168d1_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第二十条（节选）　鼓励和引导镇江香醋生产经营者执行良好农业规范、良好卫生规范、危害分析与控制点技术等食品安全控制方法，支持生产经营者开展有关国际认证。
两项措施逐项核对
-/
def check_f257aa95d353_20 : Rule :=
  ⟨"", ["鼓励", "引导"], "镇江香醋生产经营者执行良好农业规范、良好卫生规范、危害分析与控制点技术等食品安全控制方法，支持生产经营者开展有关国际认证"⟩
theorem rule_f257aa95d353_20 (e : Evidence) (f : String → Fact) :
    ((review check_f257aa95d353_20 e).1 = .recorded ↔
      check_f257aa95d353_20.verbs ≠ [] ∧ e.scope check_f257aa95d353_20.context = .yes ∧
      e.sameSubject check_f257aa95d353_20.subject = .yes ∧
      ∀ v ∈ check_f257aa95d353_20.verbs, e.measure v check_f257aa95d353_20.subject = .yes) ∧
    review check_f257aa95d353_20 {e with outcome := f} = ((review check_f257aa95d353_20 e).1, f check_f257aa95d353_20.subject) :=
  ⟨recorded_iff check_f257aa95d353_20 e, outcome_independent check_f257aa95d353_20 e f⟩
example : tests check_f257aa95d353_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
