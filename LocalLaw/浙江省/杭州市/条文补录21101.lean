import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第三十七条（节选）　制定并实施国际化示范社区建设计划，完善社区周边教育、医疗、休闲、文化等配套设施，建设具有本市特色的国际化街区和社区。
地方治理明确措施的记录
-/
def check_b7fbb9fe4361_37 : Rule :=
  ⟨"制定并实施国际化示范社区建设计划，", ["完善"], "社区周边教育、医疗、休闲、文化等配套设施"⟩
theorem rule_b7fbb9fe4361_37 (e : Evidence) (f : String → Fact) :
    ((review check_b7fbb9fe4361_37 e).1 = .recorded ↔
      check_b7fbb9fe4361_37.verbs ≠ [] ∧ e.scope check_b7fbb9fe4361_37.context = .yes ∧
      e.sameSubject check_b7fbb9fe4361_37.subject = .yes ∧
      ∀ v ∈ check_b7fbb9fe4361_37.verbs, e.measure v check_b7fbb9fe4361_37.subject = .yes) ∧
    review check_b7fbb9fe4361_37 {e with outcome := f} = ((review check_b7fbb9fe4361_37 e).1, f check_b7fbb9fe4361_37.subject) :=
  ⟨recorded_iff check_b7fbb9fe4361_37 e, outcome_independent check_b7fbb9fe4361_37 e f⟩
example : tests check_b7fbb9fe4361_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第六条（节选）　本市鼓励与大型群众性活动安全管理有关的从业单位组织成立行业协会，实施行业自律管理，在相关部门指导下组织制定行业规范，开展安全教育培训活动，指导会员建立安全责任制度，提高大型群众性活动安全管理水平。
地方治理明确措施的记录
-/
def check_0c25d030c634_6 : Rule :=
  ⟨"本市鼓励与大型群众性活动安全管理有关的从业单位组织成立行业协会，", ["实施"], "行业自律管理"⟩
theorem rule_0c25d030c634_6 (e : Evidence) (f : String → Fact) :
    ((review check_0c25d030c634_6 e).1 = .recorded ↔
      check_0c25d030c634_6.verbs ≠ [] ∧ e.scope check_0c25d030c634_6.context = .yes ∧
      e.sameSubject check_0c25d030c634_6.subject = .yes ∧
      ∀ v ∈ check_0c25d030c634_6.verbs, e.measure v check_0c25d030c634_6.subject = .yes) ∧
    review check_0c25d030c634_6 {e with outcome := f} = ((review check_0c25d030c634_6 e).1, f check_0c25d030c634_6.subject) :=
  ⟨recorded_iff check_0c25d030c634_6 e, outcome_independent check_0c25d030c634_6 e f⟩
example : tests check_0c25d030c634_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第四条（节选）　大运河遗产实施整体性保护，并发挥大运河水工设施遗存的功能价值，保护大运河附属遗存、相关遗产与大运河河道的有机联系，保持大运河沿线传统格局、历史风貌和空间尺度，维护大运河两岸自然生态和景观环境。
地方治理明确措施的记录
-/
def check_51c721a75d5f_4 : Rule :=
  ⟨"大运河遗产实施整体性保护，并发挥大运河水工设施遗存的功能价值，", ["保护"], "大运河附属遗存、相关遗产与大运河河道的有机联系"⟩
theorem rule_51c721a75d5f_4 (e : Evidence) (f : String → Fact) :
    ((review check_51c721a75d5f_4 e).1 = .recorded ↔
      check_51c721a75d5f_4.verbs ≠ [] ∧ e.scope check_51c721a75d5f_4.context = .yes ∧
      e.sameSubject check_51c721a75d5f_4.subject = .yes ∧
      ∀ v ∈ check_51c721a75d5f_4.verbs, e.measure v check_51c721a75d5f_4.subject = .yes) ∧
    review check_51c721a75d5f_4 {e with outcome := f} = ((review check_51c721a75d5f_4 e).1, f check_51c721a75d5f_4.subject) :=
  ⟨recorded_iff check_51c721a75d5f_4 e, outcome_independent check_51c721a75d5f_4 e f⟩
example : tests check_51c721a75d5f_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十六条（节选）　实施包容审慎的数字贸易监管政策，采取沙盒监管等方式建立与国际通行规则接轨的数字贸易监管模式。
地方治理明确措施的记录
-/
def check_eb661f87f076_26 : Rule :=
  ⟨"实施包容审慎的数字贸易监管政策，", ["采取"], "沙盒监管等方式建立与国际通行规则接轨的数字贸易监管模式"⟩
theorem rule_eb661f87f076_26 (e : Evidence) (f : String → Fact) :
    ((review check_eb661f87f076_26 e).1 = .recorded ↔
      check_eb661f87f076_26.verbs ≠ [] ∧ e.scope check_eb661f87f076_26.context = .yes ∧
      e.sameSubject check_eb661f87f076_26.subject = .yes ∧
      ∀ v ∈ check_eb661f87f076_26.verbs, e.measure v check_eb661f87f076_26.subject = .yes) ∧
    review check_eb661f87f076_26 {e with outcome := f} = ((review check_eb661f87f076_26 e).1, f check_eb661f87f076_26.subject) :=
  ⟨recorded_iff check_eb661f87f076_26 e, outcome_independent check_eb661f87f076_26 e f⟩
example : tests check_eb661f87f076_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第九条（节选）　本市依法保障数据来源者享有获取或者复制转移由其促成产生数据的权益。
地方治理明确措施的记录
-/
def check_920313a43a78_9 : Rule :=
  ⟨"本市依法", ["保障"], "数据来源者享有获取或者复制转移由其促成产生数据的权益"⟩
theorem rule_920313a43a78_9 (e : Evidence) (f : String → Fact) :
    ((review check_920313a43a78_9 e).1 = .recorded ↔
      check_920313a43a78_9.verbs ≠ [] ∧ e.scope check_920313a43a78_9.context = .yes ∧
      e.sameSubject check_920313a43a78_9.subject = .yes ∧
      ∀ v ∈ check_920313a43a78_9.verbs, e.measure v check_920313a43a78_9.subject = .yes) ∧
    review check_920313a43a78_9 {e with outcome := f} = ((review check_920313a43a78_9 e).1, f check_920313a43a78_9.subject) :=
  ⟨recorded_iff check_920313a43a78_9 e, outcome_independent check_920313a43a78_9 e f⟩
example : tests check_920313a43a78_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《杭州市数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a53f2c10bf0
原文节选
第十九条（节选）　按照“谁投入、谁贡献、谁受益”原则保护数据要素各参与方的投入产出收益，鼓励通过分红、提成等多种方式共享收益，平衡数据采集、加工、流通、应用等不同环节主体之间的收益分配。
鼓励和支持措施的记录
-/
def check_920313a43a78_19 : Rule :=
  ⟨"按照“谁投入、谁贡献、谁受益”原则保护数据要素各参与方的投入产出收益，", ["鼓励"], "通过分红、提成等多种方式共享收益"⟩
theorem rule_920313a43a78_19 (e : Evidence) (f : String → Fact) :
    ((review check_920313a43a78_19 e).1 = .recorded ↔
      check_920313a43a78_19.verbs ≠ [] ∧ e.scope check_920313a43a78_19.context = .yes ∧
      e.sameSubject check_920313a43a78_19.subject = .yes ∧
      ∀ v ∈ check_920313a43a78_19.verbs, e.measure v check_920313a43a78_19.subject = .yes) ∧
    review check_920313a43a78_19 {e with outcome := f} = ((review check_920313a43a78_19 e).1, f check_920313a43a78_19.subject) :=
  ⟨recorded_iff check_920313a43a78_19 e, outcome_independent check_920313a43a78_19 e f⟩
example : tests check_920313a43a78_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
