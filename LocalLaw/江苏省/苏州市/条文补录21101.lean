import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三条（节选）　保障学生人身安全，预防学生伤害事故的发生，是各级人民政府及其有关部门、学校举办者、学校、学生及其父母或者其他监护人和社会的共同责任。
地方治理明确措施的记录
-/
def check_a34320c337fa_3 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["保障"], "学生人身安全"⟩
theorem rule_a34320c337fa_3 (e : Evidence) (f : String → Fact) :
    ((review check_a34320c337fa_3 e).1 = .recorded ↔
      check_a34320c337fa_3.verbs ≠ [] ∧ e.scope check_a34320c337fa_3.context = .yes ∧
      e.sameSubject check_a34320c337fa_3.subject = .yes ∧
      ∀ v ∈ check_a34320c337fa_3.verbs, e.measure v check_a34320c337fa_3.subject = .yes) ∧
    review check_a34320c337fa_3 {e with outcome := f} = ((review check_a34320c337fa_3 e).1, f check_a34320c337fa_3.subject) :=
  ⟨recorded_iff check_a34320c337fa_3 e, outcome_independent check_a34320c337fa_3 e f⟩
example : tests check_a34320c337fa_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第六条（节选）　加强与长三角区域相关城市优化营商环境的交流合作，以长三角区域一体化发展规划为统领，以建设长三角生态绿色一体化发展示范区、推进沪苏同城化发展为重点，推动市场规则衔接和政务服务协作，加快实现政务服务标准统一、资质互认、区域通办，促进市场要素自由流动，推进立法、执法、司法工作合作协同。
地方治理明确措施的记录
-/
def check_2395f509a9ed_6 : Rule :=
  ⟨"加强与长三角区域相关城市优化营商环境的交流合作，以长三角区域一体化发展规划为统领，以建设长三角生态绿色一体化发展示范区、推进沪苏同城化发展为重点，", ["推动"], "市场规则衔接和政务服务协作"⟩
theorem rule_2395f509a9ed_6 (e : Evidence) (f : String → Fact) :
    ((review check_2395f509a9ed_6 e).1 = .recorded ↔
      check_2395f509a9ed_6.verbs ≠ [] ∧ e.scope check_2395f509a9ed_6.context = .yes ∧
      e.sameSubject check_2395f509a9ed_6.subject = .yes ∧
      ∀ v ∈ check_2395f509a9ed_6.verbs, e.measure v check_2395f509a9ed_6.subject = .yes) ∧
    review check_2395f509a9ed_6 {e with outcome := f} = ((review check_2395f509a9ed_6 e).1, f check_2395f509a9ed_6.subject) :=
  ⟨recorded_iff check_2395f509a9ed_6 e, outcome_independent check_2395f509a9ed_6 e f⟩
example : tests check_2395f509a9ed_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第六条（节选）　统筹客运出租汽车市域一体化运营，推进全市客运出租汽车运营区域、运价政策、车辆技术标准等运营管理的一体化发展。
地方治理明确措施的记录
-/
def check_b777bb285ffe_6 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["统筹"], "客运出租汽车市域一体化运营"⟩
theorem rule_b777bb285ffe_6 (e : Evidence) (f : String → Fact) :
    ((review check_b777bb285ffe_6 e).1 = .recorded ↔
      check_b777bb285ffe_6.verbs ≠ [] ∧ e.scope check_b777bb285ffe_6.context = .yes ∧
      e.sameSubject check_b777bb285ffe_6.subject = .yes ∧
      ∀ v ∈ check_b777bb285ffe_6.verbs, e.measure v check_b777bb285ffe_6.subject = .yes) ∧
    review check_b777bb285ffe_6 {e with outcome := f} = ((review check_b777bb285ffe_6 e).1, f check_b777bb285ffe_6.subject) :=
  ⟨recorded_iff check_b777bb285ffe_6 e, outcome_independent check_b777bb285ffe_6 e f⟩
example : tests check_b777bb285ffe_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第十二条（节选）　加强与长三角区域其他城市平安建设工作的合作交流，建立健全区域联动协同机制，推进跨区域重大灾害事故和突发公共卫生事件等公共安全领域联防联控，促进区域平安一体化建设。
地方治理明确措施的记录
-/
def check_9dab65973c46_12 : Rule :=
  ⟨"加强与长三角区域其他城市平安建设工作的合作交流，", ["建立"], "健全区域联动协同机制"⟩
theorem rule_9dab65973c46_12 (e : Evidence) (f : String → Fact) :
    ((review check_9dab65973c46_12 e).1 = .recorded ↔
      check_9dab65973c46_12.verbs ≠ [] ∧ e.scope check_9dab65973c46_12.context = .yes ∧
      e.sameSubject check_9dab65973c46_12.subject = .yes ∧
      ∀ v ∈ check_9dab65973c46_12.verbs, e.measure v check_9dab65973c46_12.subject = .yes) ∧
    review check_9dab65973c46_12 {e with outcome := f} = ((review check_9dab65973c46_12 e).1, f check_9dab65973c46_12.subject) :=
  ⟨recorded_iff check_9dab65973c46_12 e, outcome_independent check_9dab65973c46_12 e f⟩
example : tests check_9dab65973c46_12 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十条（节选）　本市构建数字技术创新生态，提高数字技术基础研发能力和关键软硬件供给能力，聚焦高端芯片、操作系统、人工智能算法、传感器等领域开展关键核心技术攻关，推进数字技术、应用场景和商业模式融合创新，加快数字产业化发展和产业数字化转型。
地方治理明确措施的记录
-/
def check_89dce6e46fe9_10 : Rule :=
  ⟨"本市构建数字技术创新生态，提高数字技术基础研发能力和关键软硬件供给能力，聚焦高端芯片、操作系统、人工智能算法、传感器等领域开展关键核心技术攻关，", ["推进"], "数字技术、应用场景和商业模式融合创新"⟩
theorem rule_89dce6e46fe9_10 (e : Evidence) (f : String → Fact) :
    ((review check_89dce6e46fe9_10 e).1 = .recorded ↔
      check_89dce6e46fe9_10.verbs ≠ [] ∧ e.scope check_89dce6e46fe9_10.context = .yes ∧
      e.sameSubject check_89dce6e46fe9_10.subject = .yes ∧
      ∀ v ∈ check_89dce6e46fe9_10.verbs, e.measure v check_89dce6e46fe9_10.subject = .yes) ∧
    review check_89dce6e46fe9_10 {e with outcome := f} = ((review check_89dce6e46fe9_10 e).1, f check_89dce6e46fe9_10.subject) :=
  ⟨recorded_iff check_89dce6e46fe9_10 e, outcome_independent check_89dce6e46fe9_10 e f⟩
example : tests check_89dce6e46fe9_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
