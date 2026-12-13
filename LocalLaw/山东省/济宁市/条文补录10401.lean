import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_0d01e7fd8e81_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对地方立法工作的组织协调，发挥在地方立法工作中的主导作用"⟩
theorem rule_0d01e7fd8e81_49 (e : Evidence) (f : String → Fact) :
    ((review check_0d01e7fd8e81_49 e).1 = .recorded ↔
      check_0d01e7fd8e81_49.verbs ≠ [] ∧ e.scope check_0d01e7fd8e81_49.context = .yes ∧
      e.sameSubject check_0d01e7fd8e81_49.subject = .yes ∧
      ∀ v ∈ check_0d01e7fd8e81_49.verbs, e.measure v check_0d01e7fd8e81_49.subject = .yes) ∧
    review check_0d01e7fd8e81_49 {e with outcome := f} = ((review check_0d01e7fd8e81_49 e).1, f check_0d01e7fd8e81_49.subject) :=
  ⟨recorded_iff check_0d01e7fd8e81_49 e, outcome_independent check_0d01e7fd8e81_49 e f⟩
example : tests check_0d01e7fd8e81_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第十六条（节选）　鼓励有条件的单位和居住区合理实施屋顶绿化、垂直绿化等立体绿化。
工作措施与目标分列核对
-/
def check_ff61b9dc1ac9_16 : Rule :=
  ⟨"", ["鼓励"], "有条件的单位和居住区合理实施屋顶绿化、垂直绿化等立体绿化"⟩
theorem rule_ff61b9dc1ac9_16 (e : Evidence) (f : String → Fact) :
    ((review check_ff61b9dc1ac9_16 e).1 = .recorded ↔
      check_ff61b9dc1ac9_16.verbs ≠ [] ∧ e.scope check_ff61b9dc1ac9_16.context = .yes ∧
      e.sameSubject check_ff61b9dc1ac9_16.subject = .yes ∧
      ∀ v ∈ check_ff61b9dc1ac9_16.verbs, e.measure v check_ff61b9dc1ac9_16.subject = .yes) ∧
    review check_ff61b9dc1ac9_16 {e with outcome := f} = ((review check_ff61b9dc1ac9_16 e).1, f check_ff61b9dc1ac9_16.subject) :=
  ⟨recorded_iff check_ff61b9dc1ac9_16 e, outcome_independent check_ff61b9dc1ac9_16 e f⟩
example : tests check_ff61b9dc1ac9_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第九条（节选）　市、县（市、区）人民政府应当加快推进城市管理精细化、网格化、智慧化建设，逐步实现城镇容貌和环境卫生管理活动的全方位覆盖、全时段监管、高效能治理。
工作措施与目标分列核对
-/
def check_4142b0dcd456_9 : Rule :=
  ⟨"市、县（市、区）人民政府应当", ["加快"], "推进城市管理精细化、网格化、智慧化建设，逐步实现城镇容貌和环境卫生管理活动的全方位覆盖、全时段监管、高效能治理"⟩
theorem rule_4142b0dcd456_9 (e : Evidence) (f : String → Fact) :
    ((review check_4142b0dcd456_9 e).1 = .recorded ↔
      check_4142b0dcd456_9.verbs ≠ [] ∧ e.scope check_4142b0dcd456_9.context = .yes ∧
      e.sameSubject check_4142b0dcd456_9.subject = .yes ∧
      ∀ v ∈ check_4142b0dcd456_9.verbs, e.measure v check_4142b0dcd456_9.subject = .yes) ∧
    review check_4142b0dcd456_9 {e with outcome := f} = ((review check_4142b0dcd456_9 e).1, f check_4142b0dcd456_9.subject) :=
  ⟨recorded_iff check_4142b0dcd456_9 e, outcome_independent check_4142b0dcd456_9 e f⟩
example : tests check_4142b0dcd456_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《济宁市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480
原文节选
第三条（节选）　鼓励客运出租汽车企业实行规模化、集约化经营，鼓励使用符合标准的新能源汽车从事客运服务。
工作措施与目标分列核对
-/
def check_f02bc510ed2c_3 : Rule :=
  ⟨"", ["鼓励"], "客运出租汽车企业实行规模化、集约化经营，鼓励使用符合标准的新能源汽车从事客运服务"⟩
theorem rule_f02bc510ed2c_3 (e : Evidence) (f : String → Fact) :
    ((review check_f02bc510ed2c_3 e).1 = .recorded ↔
      check_f02bc510ed2c_3.verbs ≠ [] ∧ e.scope check_f02bc510ed2c_3.context = .yes ∧
      e.sameSubject check_f02bc510ed2c_3.subject = .yes ∧
      ∀ v ∈ check_f02bc510ed2c_3.verbs, e.measure v check_f02bc510ed2c_3.subject = .yes) ∧
    review check_f02bc510ed2c_3 {e with outcome := f} = ((review check_f02bc510ed2c_3 e).1, f check_f02bc510ed2c_3.subject) :=
  ⟨recorded_iff check_f02bc510ed2c_3 e, outcome_independent check_f02bc510ed2c_3 e f⟩
example : tests check_f02bc510ed2c_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
