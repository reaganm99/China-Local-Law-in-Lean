import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第五条（节选）　住房公积金管理实行市住房公积金管理委员会（以下简称市管委会）决策、市住房公积金管理中心（以下简称市管理中心）运作、银行专户存储、财政监督的原则。
制度和政策行动的记录与成效分核
-/
def check_ed219cc9e0fa_5 : Rule :=
  ⟨"住房公积金管理", ["实行"], "市住房公积金管理委员会（以下简称市管委会）决策、市住房公积金管理中心（以下简称市管理中心）运作、银行专户存储、财政监督的原则"⟩
theorem rule_ed219cc9e0fa_5 (e : Evidence) (f : String → Fact) :
    ((review check_ed219cc9e0fa_5 e).1 = .recorded ↔
      check_ed219cc9e0fa_5.verbs ≠ [] ∧ e.scope check_ed219cc9e0fa_5.context = .yes ∧
      e.sameSubject check_ed219cc9e0fa_5.subject = .yes ∧
      ∀ v ∈ check_ed219cc9e0fa_5.verbs, e.measure v check_ed219cc9e0fa_5.subject = .yes) ∧
    review check_ed219cc9e0fa_5 {e with outcome := f} = ((review check_ed219cc9e0fa_5 e).1, f check_ed219cc9e0fa_5.subject) :=
  ⟨recorded_iff check_ed219cc9e0fa_5 e, outcome_independent check_ed219cc9e0fa_5 e f⟩
example : tests check_ed219cc9e0fa_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第三条（节选）　城市市容和环境卫生管理工作，实行统一领导，县（含海城市，下同）、区、镇（街道办事处）分级管理，专业人员管理和群众管理相结合的原则。
制度和政策行动的记录与成效分核
-/
def check_04c0d6be4552_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作，", ["实行"], "统一领导，县（含海城市，下同）、区、镇（街道办事处）分级管理，专业人员管理和群众管理相结合的原则"⟩
theorem rule_04c0d6be4552_3 (e : Evidence) (f : String → Fact) :
    ((review check_04c0d6be4552_3 e).1 = .recorded ↔
      check_04c0d6be4552_3.verbs ≠ [] ∧ e.scope check_04c0d6be4552_3.context = .yes ∧
      e.sameSubject check_04c0d6be4552_3.subject = .yes ∧
      ∀ v ∈ check_04c0d6be4552_3.verbs, e.measure v check_04c0d6be4552_3.subject = .yes) ∧
    review check_04c0d6be4552_3 {e with outcome := f} = ((review check_04c0d6be4552_3 e).1, f check_04c0d6be4552_3.subject) :=
  ⟨recorded_iff check_04c0d6be4552_3 e, outcome_independent check_04c0d6be4552_3 e f⟩
example : tests check_04c0d6be4552_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十七条（节选）　鞍山市人民政府应依据本条例制定具体的处罚规定。
制度和政策行动的记录与成效分核
-/
def check_04c0d6be4552_47 : Rule :=
  ⟨"鞍山市人民政府应依据本条例", ["制定"], "具体的处罚规定"⟩
theorem rule_04c0d6be4552_47 (e : Evidence) (f : String → Fact) :
    ((review check_04c0d6be4552_47 e).1 = .recorded ↔
      check_04c0d6be4552_47.verbs ≠ [] ∧ e.scope check_04c0d6be4552_47.context = .yes ∧
      e.sameSubject check_04c0d6be4552_47.subject = .yes ∧
      ∀ v ∈ check_04c0d6be4552_47.verbs, e.measure v check_04c0d6be4552_47.subject = .yes) ∧
    review check_04c0d6be4552_47 {e with outcome := f} = ((review check_04c0d6be4552_47 e).1, f check_04c0d6be4552_47.subject) :=
  ⟨recorded_iff check_04c0d6be4552_47 e, outcome_independent check_04c0d6be4552_47 e f⟩
example : tests check_04c0d6be4552_47 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十八条（节选）　推行平整土地、缩块改畦、深耕深松、少耕免耕、耙耱保墒、地膜覆盖、化学保水等农艺措施，提高农业用水效率。
制度和政策行动的记录与成效分核
-/
def check_28f13bc2917b_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推行"], "平整土地、缩块改畦、深耕深松、少耕免耕、耙耱保墒、地膜覆盖、化学保水等农艺措施，提高农业用水效率"⟩
theorem rule_28f13bc2917b_18 (e : Evidence) (f : String → Fact) :
    ((review check_28f13bc2917b_18 e).1 = .recorded ↔
      check_28f13bc2917b_18.verbs ≠ [] ∧ e.scope check_28f13bc2917b_18.context = .yes ∧
      e.sameSubject check_28f13bc2917b_18.subject = .yes ∧
      ∀ v ∈ check_28f13bc2917b_18.verbs, e.measure v check_28f13bc2917b_18.subject = .yes) ∧
    review check_28f13bc2917b_18 {e with outcome := f} = ((review check_28f13bc2917b_18 e).1, f check_28f13bc2917b_18.subject) :=
  ⟨recorded_iff check_28f13bc2917b_18 e, outcome_independent check_28f13bc2917b_18 e f⟩
example : tests check_28f13bc2917b_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十八条（节选）　集体、个人投资兴建的小型农业节约用水灌溉工程，实行自建、自有、自管、自用。
制度和政策行动的记录与成效分核
-/
def check_28f13bc2917b_28 : Rule :=
  ⟨"集体、个人投资兴建的小型农业节约用水灌溉工程，", ["实行"], "自建、自有、自管、自用"⟩
theorem rule_28f13bc2917b_28 (e : Evidence) (f : String → Fact) :
    ((review check_28f13bc2917b_28 e).1 = .recorded ↔
      check_28f13bc2917b_28.verbs ≠ [] ∧ e.scope check_28f13bc2917b_28.context = .yes ∧
      e.sameSubject check_28f13bc2917b_28.subject = .yes ∧
      ∀ v ∈ check_28f13bc2917b_28.verbs, e.measure v check_28f13bc2917b_28.subject = .yes) ∧
    review check_28f13bc2917b_28 {e with outcome := f} = ((review check_28f13bc2917b_28 e).1, f check_28f13bc2917b_28.subject) :=
  ⟨recorded_iff check_28f13bc2917b_28 e, outcome_independent check_28f13bc2917b_28 e f⟩
example : tests check_28f13bc2917b_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第三条（节选）　推动传统工业改造，为全市产业结构调整，提高产品科技含量，增加经济效益提供技术支持。
制度和政策行动的记录与成效分核
-/
def check_6d29969ce931_3 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["推动"], "传统工业改造，为全市产业结构调整，提高产品科技含量，增加经济效益提供技术支持"⟩
theorem rule_6d29969ce931_3 (e : Evidence) (f : String → Fact) :
    ((review check_6d29969ce931_3 e).1 = .recorded ↔
      check_6d29969ce931_3.verbs ≠ [] ∧ e.scope check_6d29969ce931_3.context = .yes ∧
      e.sameSubject check_6d29969ce931_3.subject = .yes ∧
      ∀ v ∈ check_6d29969ce931_3.verbs, e.measure v check_6d29969ce931_3.subject = .yes) ∧
    review check_6d29969ce931_3 {e with outcome := f} = ((review check_6d29969ce931_3 e).1, f check_6d29969ce931_3.subject) :=
  ⟨recorded_iff check_6d29969ce931_3 e, outcome_independent check_6d29969ce931_3 e f⟩
example : tests check_6d29969ce931_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第五条（节选）　高新区管理委员会（以下简称高新区管委会）是鞍山市人民政府的派出机构，行使市级经济管理权和市政府授予的相应的行政管理权，对高新区实行统一领导和管理。
制度和政策行动的记录与成效分核
-/
def check_6d29969ce931_5 : Rule :=
  ⟨"高新区管理委员会（以下简称高新区管委会）是鞍山市人民政府的派出机构，行使市级经济管理权和市政府授予的相应的行政管理权，对高新区", ["实行"], "统一领导和管理"⟩
theorem rule_6d29969ce931_5 (e : Evidence) (f : String → Fact) :
    ((review check_6d29969ce931_5 e).1 = .recorded ↔
      check_6d29969ce931_5.verbs ≠ [] ∧ e.scope check_6d29969ce931_5.context = .yes ∧
      e.sameSubject check_6d29969ce931_5.subject = .yes ∧
      ∀ v ∈ check_6d29969ce931_5.verbs, e.measure v check_6d29969ce931_5.subject = .yes) ∧
    review check_6d29969ce931_5 {e with outcome := f} = ((review check_6d29969ce931_5 e).1, f check_6d29969ce931_5.subject) :=
  ⟨recorded_iff check_6d29969ce931_5 e, outcome_independent check_6d29969ce931_5 e f⟩
example : tests check_6d29969ce931_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第七条（节选）　市工商、税务、审计、土地、公安、外汇等行政管理部门，在高新区设立派出机构，在高新区管委会和上级行政机关领导下工作。
制度和政策行动的记录与成效分核
-/
def check_6d29969ce931_7 : Rule :=
  ⟨"市工商、税务、审计、土地、公安、外汇等行政管理部门，在高新区", ["设立"], "派出机构，在高新区管委会和上级行政机关领导下工作"⟩
theorem rule_6d29969ce931_7 (e : Evidence) (f : String → Fact) :
    ((review check_6d29969ce931_7 e).1 = .recorded ↔
      check_6d29969ce931_7.verbs ≠ [] ∧ e.scope check_6d29969ce931_7.context = .yes ∧
      e.sameSubject check_6d29969ce931_7.subject = .yes ∧
      ∀ v ∈ check_6d29969ce931_7.verbs, e.measure v check_6d29969ce931_7.subject = .yes) ∧
    review check_6d29969ce931_7 {e with outcome := f} = ((review check_6d29969ce931_7 e).1, f check_6d29969ce931_7.subject) :=
  ⟨recorded_iff check_6d29969ce931_7 e, outcome_independent check_6d29969ce931_7 e f⟩
example : tests check_6d29969ce931_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第八条（节选）　高新区财政按区级体制管理，建立一级财政，设立一级金库。
制度和政策行动的记录与成效分核
-/
def check_6d29969ce931_8 : Rule :=
  ⟨"高新区财政按区级体制管理，", ["建立"], "一级财政，设立一级金库"⟩
theorem rule_6d29969ce931_8 (e : Evidence) (f : String → Fact) :
    ((review check_6d29969ce931_8 e).1 = .recorded ↔
      check_6d29969ce931_8.verbs ≠ [] ∧ e.scope check_6d29969ce931_8.context = .yes ∧
      e.sameSubject check_6d29969ce931_8.subject = .yes ∧
      ∀ v ∈ check_6d29969ce931_8.verbs, e.measure v check_6d29969ce931_8.subject = .yes) ∧
    review check_6d29969ce931_8 {e with outcome := f} = ((review check_6d29969ce931_8 e).1, f check_6d29969ce931_8.subject) :=
  ⟨recorded_iff check_6d29969ce931_8 e, outcome_independent check_6d29969ce931_8 e f⟩
example : tests check_6d29969ce931_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
