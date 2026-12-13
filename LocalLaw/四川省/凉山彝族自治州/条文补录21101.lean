import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十一条（节选）　自治州、县（市）人民政府及其有关部门依托国家、省一体化政务服务平台和统一兼容的身份认证体系，推行“一网通办”，全面联通、整合各部门网上政务服务系统。
地方治理明确措施的记录
-/
def check_d25c599932f0_11 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门依托国家、省一体化政务服务平台和统一兼容的身份认证体系，", ["推行"], "“一网通办”"⟩
theorem rule_d25c599932f0_11 (e : Evidence) (f : String → Fact) :
    ((review check_d25c599932f0_11 e).1 = .recorded ↔
      check_d25c599932f0_11.verbs ≠ [] ∧ e.scope check_d25c599932f0_11.context = .yes ∧
      e.sameSubject check_d25c599932f0_11.subject = .yes ∧
      ∀ v ∈ check_d25c599932f0_11.verbs, e.measure v check_d25c599932f0_11.subject = .yes) ∧
    review check_d25c599932f0_11 {e with outcome := f} = ((review check_d25c599932f0_11 e).1, f check_d25c599932f0_11.subject) :=
  ⟨recorded_iff check_d25c599932f0_11 e, outcome_independent check_d25c599932f0_11 e f⟩
example : tests check_d25c599932f0_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四条（节选）　城市市容和环境卫生管理工作坚持统一领导、分级负责、专业服务、公众参与、社会监督的原则，实行属地管理。
地方治理明确措施的记录
-/
def check_5fbb5c80a713_4 : Rule :=
  ⟨"城市市容和环境卫生管理工作坚持统一领导、分级负责、专业服务、公众参与、社会监督的原则，", ["实行"], "属地管理"⟩
theorem rule_5fbb5c80a713_4 (e : Evidence) (f : String → Fact) :
    ((review check_5fbb5c80a713_4 e).1 = .recorded ↔
      check_5fbb5c80a713_4.verbs ≠ [] ∧ e.scope check_5fbb5c80a713_4.context = .yes ∧
      e.sameSubject check_5fbb5c80a713_4.subject = .yes ∧
      ∀ v ∈ check_5fbb5c80a713_4.verbs, e.measure v check_5fbb5c80a713_4.subject = .yes) ∧
    review check_5fbb5c80a713_4 {e with outcome := f} = ((review check_5fbb5c80a713_4 e).1, f check_5fbb5c80a713_4.subject) :=
  ⟨recorded_iff check_5fbb5c80a713_4 e, outcome_independent check_5fbb5c80a713_4 e f⟩
example : tests check_5fbb5c80a713_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十九条（节选）　安宁河流域县级以上地方人民政府规划和建设引调水工程、调蓄储能工程应当遵循确有需要、生态安全、可以持续的原则，与自然河湖、地下水共同构建系统完备、绿色安全、集约高效的水网体系，保障生态安全，增强水资源战略储备、统筹调配和供水保障能力。
地方治理明确措施的记录
-/
def check_25d18bb74d44_39 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府规划和建设引调水工程、调蓄储能工程应当遵循确有需要、生态安全、可以持续的原则，与自然河湖、地下水共同构建系统完备、绿色安全、集约高效的水网体系，", ["保障"], "生态安全"⟩
theorem rule_25d18bb74d44_39 (e : Evidence) (f : String → Fact) :
    ((review check_25d18bb74d44_39 e).1 = .recorded ↔
      check_25d18bb74d44_39.verbs ≠ [] ∧ e.scope check_25d18bb74d44_39.context = .yes ∧
      e.sameSubject check_25d18bb74d44_39.subject = .yes ∧
      ∀ v ∈ check_25d18bb74d44_39.verbs, e.measure v check_25d18bb74d44_39.subject = .yes) ∧
    review check_25d18bb74d44_39 {e with outcome := f} = ((review check_25d18bb74d44_39 e).1, f check_25d18bb74d44_39.subject) :=
  ⟨recorded_iff check_25d18bb74d44_39 e, outcome_independent check_25d18bb74d44_39 e f⟩
example : tests check_25d18bb74d44_39 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文节选
第三十七条（节选）　所需费用采取自费、激励补偿和政府扶持等途径解决。
鼓励和支持措施的记录
-/
def check_baacb5e44359_37 : Rule :=
  ⟨"所需费用采取自费、激励补偿和政府", ["扶持"], "等途径解决"⟩
theorem rule_baacb5e44359_37 (e : Evidence) (f : String → Fact) :
    ((review check_baacb5e44359_37 e).1 = .recorded ↔
      check_baacb5e44359_37.verbs ≠ [] ∧ e.scope check_baacb5e44359_37.context = .yes ∧
      e.sameSubject check_baacb5e44359_37.subject = .yes ∧
      ∀ v ∈ check_baacb5e44359_37.verbs, e.measure v check_baacb5e44359_37.subject = .yes) ∧
    review check_baacb5e44359_37 {e with outcome := f} = ((review check_baacb5e44359_37 e).1, f check_baacb5e44359_37.subject) :=
  ⟨recorded_iff check_baacb5e44359_37 e, outcome_independent check_baacb5e44359_37 e f⟩
example : tests check_baacb5e44359_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
