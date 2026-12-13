import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十八条（节选）　支持创新创业优秀人才到高等院校、职业学校（含技工学校）担任创新创业导师、产业兼职教师，鼓励高等院校、职业学校（含技工学校）、科研机构的科研人员或者教师到企业兼职创新、在职创业。
地方行动与政策成效分开记录
-/
def check_ca920355f6b8_18 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["支持"], "创新创业优秀人才到高等院校、职业学校（含技工学校）担任创新创业导师、产业兼职教师，鼓励高等院校、职业学校（含技工学校）、科研机构的科研人员或者教师到企业兼职创新、在职创业"⟩
theorem rule_ca920355f6b8_18 (e : Evidence) (f : String → Fact) :
    ((review check_ca920355f6b8_18 e).1 = .recorded ↔
      check_ca920355f6b8_18.verbs ≠ [] ∧ e.scope check_ca920355f6b8_18.context = .yes ∧
      e.sameSubject check_ca920355f6b8_18.subject = .yes ∧
      ∀ v ∈ check_ca920355f6b8_18.verbs, e.measure v check_ca920355f6b8_18.subject = .yes) ∧
    review check_ca920355f6b8_18 {e with outcome := f} = ((review check_ca920355f6b8_18 e).1, f check_ca920355f6b8_18.subject) :=
  ⟨recorded_iff check_ca920355f6b8_18 e, outcome_independent check_ca920355f6b8_18 e f⟩
example : tests check_ca920355f6b8_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第二十八条（节选）　建立市、县、镇三级防御暴雨灾害物资储备体系，实行分级储备、分级管理和分级负担制度，完善物资收储仓库和调度体系建设。
地方行动与政策成效分开记录
-/
def check_4ea2c4fcaf04_28 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["建立"], "市、县、镇三级防御暴雨灾害物资储备体系，实行分级储备、分级管理和分级负担制度，完善物资收储仓库和调度体系建设"⟩
theorem rule_4ea2c4fcaf04_28 (e : Evidence) (f : String → Fact) :
    ((review check_4ea2c4fcaf04_28 e).1 = .recorded ↔
      check_4ea2c4fcaf04_28.verbs ≠ [] ∧ e.scope check_4ea2c4fcaf04_28.context = .yes ∧
      e.sameSubject check_4ea2c4fcaf04_28.subject = .yes ∧
      ∀ v ∈ check_4ea2c4fcaf04_28.verbs, e.measure v check_4ea2c4fcaf04_28.subject = .yes) ∧
    review check_4ea2c4fcaf04_28 {e with outcome := f} = ((review check_4ea2c4fcaf04_28 e).1, f check_4ea2c4fcaf04_28.subject) :=
  ⟨recorded_iff check_4ea2c4fcaf04_28 e, outcome_independent check_4ea2c4fcaf04_28 e f⟩
example : tests check_4ea2c4fcaf04_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十五条（节选）　鼓励和支持社会资本参与红色资源的保护与利用，投资建设红色资源保护设施，打造红色文化多元传播平台，与扶贫开发、乡村振兴和旅游发展相结合，培育、设计和推广红色文化特色的旅游景区、旅游线路和旅游服务产品，推进红色资源与旅游产业融合发展。
同一事项的两项地方行动记录
-/
def check_dc5c40e35aa3_35 : Rule :=
  ⟨"本分句适用的主体和语境，由原条文核定", ["鼓励", "支持"], "社会资本参与红色资源的保护与利用，投资建设红色资源保护设施，打造红色文化多元传播平台，与扶贫开发、乡村振兴和旅游发展相结合，培育、设计和推广红色文化特色的旅游景区、旅游线路和旅游服务产品，推进红色资源与旅游产业融合发展"⟩
theorem rule_dc5c40e35aa3_35 (e : Evidence) (f : String → Fact) :
    ((review check_dc5c40e35aa3_35 e).1 = .recorded ↔
      check_dc5c40e35aa3_35.verbs ≠ [] ∧ e.scope check_dc5c40e35aa3_35.context = .yes ∧
      e.sameSubject check_dc5c40e35aa3_35.subject = .yes ∧
      ∀ v ∈ check_dc5c40e35aa3_35.verbs, e.measure v check_dc5c40e35aa3_35.subject = .yes) ∧
    review check_dc5c40e35aa3_35 {e with outcome := f} = ((review check_dc5c40e35aa3_35 e).1, f check_dc5c40e35aa3_35.subject) :=
  ⟨recorded_iff check_dc5c40e35aa3_35 e, outcome_independent check_dc5c40e35aa3_35 e f⟩
example : tests check_dc5c40e35aa3_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十一条（节选）　体育、教育行政部门引导幼儿园将足球体验与启蒙作为特色课程融入幼儿园教学内容，推进幼儿足球的启蒙和普及。
地方行动与政策成效分开记录
-/
def check_3a98f472df22_11 : Rule :=
  ⟨"体育、教育行政部门", ["引导"], "幼儿园将足球体验与启蒙作为特色课程融入幼儿园教学内容，推进幼儿足球的启蒙和普及"⟩
theorem rule_3a98f472df22_11 (e : Evidence) (f : String → Fact) :
    ((review check_3a98f472df22_11 e).1 = .recorded ↔
      check_3a98f472df22_11.verbs ≠ [] ∧ e.scope check_3a98f472df22_11.context = .yes ∧
      e.sameSubject check_3a98f472df22_11.subject = .yes ∧
      ∀ v ∈ check_3a98f472df22_11.verbs, e.measure v check_3a98f472df22_11.subject = .yes) ∧
    review check_3a98f472df22_11 {e with outcome := f} = ((review check_3a98f472df22_11 e).1, f check_3a98f472df22_11.subject) :=
  ⟨recorded_iff check_3a98f472df22_11 e, outcome_independent check_3a98f472df22_11 e f⟩
example : tests check_3a98f472df22_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
