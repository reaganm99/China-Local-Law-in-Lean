import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十六条（节选）　检测结果应当登记归档，在当日及时向消费者公示并报送市场监督管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e8259f8f749_16 : Rule :=
  ⟨"检测结果", "检测结果", "", "登记归档，在当日及时向消费者公示并报送市场监督管理部门", .duty⟩
theorem rule_9e8259f8f749_16 (e : Evidence) :
    review check_9e8259f8f749_16 e = outcome check_9e8259f8f749_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e8259f8f749_16.context = .yes ∧ e.party check_9e8259f8f749_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e8259f8f749_16.action = .yes ∧ qualification check_9e8259f8f749_16 e = .yes :=
  review_iff check_9e8259f8f749_16 e
example : tests check_9e8259f8f749_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十九条（节选）　开展防火检查，保障疏散通道、消防车通道、安全出口畅通，督促经营者、消费者等按消防技术标准和管理规定规范电动自行车充电行为，不得占用和堵塞消防通道；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e8259f8f749_19 : Rule :=
  ⟨"开展防火检查，保障疏散通道、消防车通道、安全出口畅通，督促经营者、消费者等按消防技术标准和管理规定规范电动自行车充电行为，", "本分句依上下文确定的适用主体", "", "占用和堵塞消防通道", .ban⟩
theorem rule_9e8259f8f749_19 (e : Evidence) :
    review check_9e8259f8f749_19 e = outcome check_9e8259f8f749_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e8259f8f749_19.context = .yes ∧ e.party check_9e8259f8f749_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e8259f8f749_19.action = .yes ∧ qualification check_9e8259f8f749_19 e = .yes :=
  review_iff check_9e8259f8f749_19 e
example : tests check_9e8259f8f749_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第七条（节选）　规定本市特别重大事项的地方性法规，应当由人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43791976b6d3_7 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由人民代表大会通过", .duty⟩
theorem rule_43791976b6d3_7 (e : Evidence) :
    review check_43791976b6d3_7 e = outcome check_43791976b6d3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_43791976b6d3_7.context = .yes ∧ e.party check_43791976b6d3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43791976b6d3_7.action = .yes ∧ qualification check_43791976b6d3_7 e = .yes :=
  review_iff check_43791976b6d3_7 e
example : tests check_43791976b6d3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第六条（节选）　市、县（区）人民政府发展改革、公安、财政、国土资源、交通运输、农业、林业、旅游、安监、海洋、水产、畜牧等有关主管部门和海事管理机构，应当按照各自职责做好饮用水水源保护的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f5d7de4f754_6 : Rule :=
  ⟨"市、县（区）人民政府发展改革、公安、财政、国土资源、交通运输、农业、林业、旅游、安监、海洋、水产、畜牧等有关主管部门和海事管理机构，", "本分句依上下文确定的适用主体", "", "按照各自职责做好饮用水水源保护的相关工作", .duty⟩
theorem rule_6f5d7de4f754_6 (e : Evidence) :
    review check_6f5d7de4f754_6 e = outcome check_6f5d7de4f754_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f5d7de4f754_6.context = .yes ∧ e.party check_6f5d7de4f754_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f5d7de4f754_6.action = .yes ∧ qualification check_6f5d7de4f754_6 e = .yes :=
  review_iff check_6f5d7de4f754_6 e
example : tests check_6f5d7de4f754_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
