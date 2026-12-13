import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第十八条（节选）　完善村民委员会、居民委员会网格运行机制，科学划分网格，发挥网格员、村民、居民小组长、楼栋长等基层工作人员的积极作用，做到矛盾纠纷排查无盲点、全覆盖，对可能引发矛盾纠纷的问题及时收集，提前预防。
地方行动与政策成效分开记录
-/
def check_c6a337a87b6d_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["完善"], "村民委员会、居民委员会网格运行机制，科学划分网格，发挥网格员、村民、居民小组长、楼栋长等基层工作人员的积极作用，做到矛盾纠纷排查无盲点、全覆盖，对可能引发矛盾纠纷的问题及时收集，提前预防"⟩
theorem rule_c6a337a87b6d_18 (e : Evidence) (f : String → Fact) :
    ((review check_c6a337a87b6d_18 e).1 = .recorded ↔
      check_c6a337a87b6d_18.verbs ≠ [] ∧ e.scope check_c6a337a87b6d_18.context = .yes ∧
      e.sameSubject check_c6a337a87b6d_18.subject = .yes ∧
      ∀ v ∈ check_c6a337a87b6d_18.verbs, e.measure v check_c6a337a87b6d_18.subject = .yes) ∧
    review check_c6a337a87b6d_18 {e with outcome := f} = ((review check_c6a337a87b6d_18 e).1, f check_c6a337a87b6d_18.subject) :=
  ⟨recorded_iff check_c6a337a87b6d_18 e, outcome_independent check_c6a337a87b6d_18 e f⟩
example : tests check_c6a337a87b6d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第二十四条（节选）　加强生活污水源头减量和尾水回收利用。
地方行动与政策成效分开记录
-/
def check_463ffca66613_24 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "生活污水源头减量和尾水回收利用"⟩
theorem rule_463ffca66613_24 (e : Evidence) (f : String → Fact) :
    ((review check_463ffca66613_24 e).1 = .recorded ↔
      check_463ffca66613_24.verbs ≠ [] ∧ e.scope check_463ffca66613_24.context = .yes ∧
      e.sameSubject check_463ffca66613_24.subject = .yes ∧
      ∀ v ∈ check_463ffca66613_24.verbs, e.measure v check_463ffca66613_24.subject = .yes) ∧
    review check_463ffca66613_24 {e with outcome := f} = ((review check_463ffca66613_24 e).1, f check_463ffca66613_24.subject) :=
  ⟨recorded_iff check_463ffca66613_24 e, outcome_independent check_463ffca66613_24 e f⟩
example : tests check_463ffca66613_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十条（节选）　加强企业技术改造，从源头上控制污染，减少或者避免污染物的产生和排放。
地方行动与政策成效分开记录
-/
def check_29d50d881d55_20 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["加强"], "企业技术改造，从源头上控制污染，减少或者避免污染物的产生和排放"⟩
theorem rule_29d50d881d55_20 (e : Evidence) (f : String → Fact) :
    ((review check_29d50d881d55_20 e).1 = .recorded ↔
      check_29d50d881d55_20.verbs ≠ [] ∧ e.scope check_29d50d881d55_20.context = .yes ∧
      e.sameSubject check_29d50d881d55_20.subject = .yes ∧
      ∀ v ∈ check_29d50d881d55_20.verbs, e.measure v check_29d50d881d55_20.subject = .yes) ∧
    review check_29d50d881d55_20 {e with outcome := f} = ((review check_29d50d881d55_20 e).1, f check_29d50d881d55_20.subject) :=
  ⟨recorded_iff check_29d50d881d55_20 e, outcome_independent check_29d50d881d55_20 e f⟩
example : tests check_29d50d881d55_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十六条（节选）　鼓励和支持信用服务机构利用“互联网+”、大数据、人工智能等技术开发具有自主知识产权的信用产品，拓展信用应用服务领域，为政府部门、经营主体、社会组织和个人提供多样化、定制化、专业化的信用产品服务。
同一事项的两项地方行动记录
-/
def check_c9bfc578c8ab_16 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "信用服务机构利用“互联网+”、大数据、人工智能等技术开发具有自主知识产权的信用产品，拓展信用应用服务领域，为政府部门、经营主体、社会组织和个人提供多样化、定制化、专业化的信用产品服务"⟩
theorem rule_c9bfc578c8ab_16 (e : Evidence) (f : String → Fact) :
    ((review check_c9bfc578c8ab_16 e).1 = .recorded ↔
      check_c9bfc578c8ab_16.verbs ≠ [] ∧ e.scope check_c9bfc578c8ab_16.context = .yes ∧
      e.sameSubject check_c9bfc578c8ab_16.subject = .yes ∧
      ∀ v ∈ check_c9bfc578c8ab_16.verbs, e.measure v check_c9bfc578c8ab_16.subject = .yes) ∧
    review check_c9bfc578c8ab_16 {e with outcome := f} = ((review check_c9bfc578c8ab_16 e).1, f check_c9bfc578c8ab_16.subject) :=
  ⟨recorded_iff check_c9bfc578c8ab_16 e, outcome_independent check_c9bfc578c8ab_16 e f⟩
example : tests check_c9bfc578c8ab_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

end LocalLaw.Supplement
