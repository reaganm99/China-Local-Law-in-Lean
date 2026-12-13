import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第一条（节选）　为使市人民代表大会会议工作规范化、制度化，保障市人民代表大会依法行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律的规定，结合市人民代表大会的实践，制定本规则。
地方治理明确措施的记录
-/
def check_04048ecbfdd0_1 : Rule :=
  ⟨"为使市人民代表大会会议工作规范化、制度化，", ["保障"], "市人民代表大会依法行使职权"⟩
theorem rule_04048ecbfdd0_1 (e : Evidence) (f : String → Fact) :
    ((review check_04048ecbfdd0_1 e).1 = .recorded ↔
      check_04048ecbfdd0_1.verbs ≠ [] ∧ e.scope check_04048ecbfdd0_1.context = .yes ∧
      e.sameSubject check_04048ecbfdd0_1.subject = .yes ∧
      ∀ v ∈ check_04048ecbfdd0_1.verbs, e.measure v check_04048ecbfdd0_1.subject = .yes) ∧
    review check_04048ecbfdd0_1 {e with outcome := f} = ((review check_04048ecbfdd0_1 e).1, f check_04048ecbfdd0_1.subject) :=
  ⟨recorded_iff check_04048ecbfdd0_1 e, outcome_independent check_04048ecbfdd0_1 e f⟩
example : tests check_04048ecbfdd0_1 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第九条（节选）　工会依法组织从业人员参加本单位安全生产工作的民主管理，对执行安全生产法律、法规等情况进行民主监督，依法参加生产安全事故调查，维护从业人员在安全生产方面的合法权益。
地方治理明确措施的记录
-/
def check_4731334622b0_9 : Rule :=
  ⟨"工会依法组织从业人员参加本单位安全生产工作的民主管理，对执行安全生产法律、法规等情况进行民主监督，依法参加生产安全事故调查，", ["维护"], "从业人员在安全生产方面的合法权益"⟩
theorem rule_4731334622b0_9 (e : Evidence) (f : String → Fact) :
    ((review check_4731334622b0_9 e).1 = .recorded ↔
      check_4731334622b0_9.verbs ≠ [] ∧ e.scope check_4731334622b0_9.context = .yes ∧
      e.sameSubject check_4731334622b0_9.subject = .yes ∧
      ∀ v ∈ check_4731334622b0_9.verbs, e.measure v check_4731334622b0_9.subject = .yes) ∧
    review check_4731334622b0_9 {e with outcome := f} = ((review check_4731334622b0_9 e).1, f check_4731334622b0_9.subject) :=
  ⟨recorded_iff check_4731334622b0_9 e, outcome_independent check_4731334622b0_9 e f⟩
example : tests check_4731334622b0_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第八条（节选）　本市加强与长三角、粤港澳大湾区、长江中游城市群在数字经济领域的交流合作，推动大南昌都市圈数字经济协同发展。
地方治理明确措施的记录
-/
def check_807617607413_8 : Rule :=
  ⟨"本市加强与长三角、粤港澳大湾区、长江中游城市群在数字经济领域的交流合作，", ["推动"], "大南昌都市圈数字经济协同发展"⟩
theorem rule_807617607413_8 (e : Evidence) (f : String → Fact) :
    ((review check_807617607413_8 e).1 = .recorded ↔
      check_807617607413_8.verbs ≠ [] ∧ e.scope check_807617607413_8.context = .yes ∧
      e.sameSubject check_807617607413_8.subject = .yes ∧
      ∀ v ∈ check_807617607413_8.verbs, e.measure v check_807617607413_8.subject = .yes) ∧
    review check_807617607413_8 {e with outcome := f} = ((review check_807617607413_8 e).1, f check_807617607413_8.subject) :=
  ⟨recorded_iff check_807617607413_8 e, outcome_independent check_807617607413_8 e f⟩
example : tests check_807617607413_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第十九条（节选）　依法保护科学技术投入单位、组织和个人的合法权益。
地方治理明确措施的记录
-/
def check_6314b74d9d4b_19 : Rule :=
  ⟨"依法", ["保护"], "科学技术投入单位、组织和个人的合法权益"⟩
theorem rule_6314b74d9d4b_19 (e : Evidence) (f : String → Fact) :
    ((review check_6314b74d9d4b_19 e).1 = .recorded ↔
      check_6314b74d9d4b_19.verbs ≠ [] ∧ e.scope check_6314b74d9d4b_19.context = .yes ∧
      e.sameSubject check_6314b74d9d4b_19.subject = .yes ∧
      ∀ v ∈ check_6314b74d9d4b_19.verbs, e.measure v check_6314b74d9d4b_19.subject = .yes) ∧
    review check_6314b74d9d4b_19 {e with outcome := f} = ((review check_6314b74d9d4b_19 e).1, f check_6314b74d9d4b_19.subject) :=
  ⟨recorded_iff check_6314b74d9d4b_19 e, outcome_independent check_6314b74d9d4b_19 e f⟩
example : tests check_6314b74d9d4b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第四十一条（节选）　各级人民政府及其有关行政管理部门应当依法行政，行政行为应当符合法定职权和法定程序，维护高新区市场主体的合法权益。
地方治理明确措施的记录
-/
def check_047e107cf487_41 : Rule :=
  ⟨"各级人民政府及其有关行政管理部门应当依法行政，行政行为应当符合法定职权和法定程序，", ["维护"], "高新区市场主体的合法权益"⟩
theorem rule_047e107cf487_41 (e : Evidence) (f : String → Fact) :
    ((review check_047e107cf487_41 e).1 = .recorded ↔
      check_047e107cf487_41.verbs ≠ [] ∧ e.scope check_047e107cf487_41.context = .yes ∧
      e.sameSubject check_047e107cf487_41.subject = .yes ∧
      ∀ v ∈ check_047e107cf487_41.verbs, e.measure v check_047e107cf487_41.subject = .yes) ∧
    review check_047e107cf487_41 {e with outcome := f} = ((review check_047e107cf487_41 e).1, f check_047e107cf487_41.subject) :=
  ⟨recorded_iff check_047e107cf487_41 e, outcome_independent check_047e107cf487_41 e f⟩
example : tests check_047e107cf487_41 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
