import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十一条（节选）　生产经营主体应当科学合理使用化学肥料、农药和农用薄膜等农业投入品，
首项明确行为的履行义务
-/
def check_d2e50ce4c58f_11 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营主体", "", "科学合理使用化学肥料、农药和农用薄膜等农业投入品", .duty⟩
theorem rule_d2e50ce4c58f_11 (e : Evidence) :
    review check_d2e50ce4c58f_11 e = outcome check_d2e50ce4c58f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e50ce4c58f_11.context = .yes ∧ e.party check_d2e50ce4c58f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e50ce4c58f_11.action = .yes ∧ qualification check_d2e50ce4c58f_11 e = .yes :=
  review_iff check_d2e50ce4c58f_11 e
example : tests check_d2e50ce4c58f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第二十三条（节选）　取水单位或者个人申请新装或者增加用电时，应当取得取水申请批准文件，
首项明确行为的履行义务
-/
def check_793c0398bb33_23 : Rule :=
  ⟨"取水单位或者个人申请新装或者增加用电时，", "本分句依上下文确定的适用主体", "", "取得取水申请批准文件", .duty⟩
theorem rule_793c0398bb33_23 (e : Evidence) :
    review check_793c0398bb33_23 e = outcome check_793c0398bb33_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_793c0398bb33_23.context = .yes ∧ e.party check_793c0398bb33_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793c0398bb33_23.action = .yes ∧ qualification check_793c0398bb33_23 e = .yes :=
  review_iff check_793c0398bb33_23 e
example : tests check_793c0398bb33_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第二十六条（节选）　文化和旅游、公安、生态环境、交通运输、水行政、卫生健康、应急管理、市场监督管理、体育、林业和草原、气象、消防救援等部门和单位，应当依法履行旅游安全监督管理职责，
首项明确行为的履行义务
-/
def check_d778c271d5ab_26 : Rule :=
  ⟨"文化和旅游、公安、生态环境、交通运输、水行政、卫生健康、应急管理、市场监督管理、体育、林业和草原、气象、消防救援等部门和单位，", "本分句依上下文确定的适用主体", "依法", "履行旅游安全监督管理职责", .duty⟩
theorem rule_d778c271d5ab_26 (e : Evidence) :
    review check_d778c271d5ab_26 e = outcome check_d778c271d5ab_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d778c271d5ab_26.context = .yes ∧ e.party check_d778c271d5ab_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d778c271d5ab_26.action = .yes ∧ qualification check_d778c271d5ab_26 e = .yes :=
  review_iff check_d778c271d5ab_26 e
example : tests check_d778c271d5ab_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十六条（节选）　防火期内，经自治区人民政府批准，可以设立临时防火检查站，
首项明确行为的选择办理
-/
def check_467676a4929c_16 : Rule :=
  ⟨"防火期内，经自治区人民政府批准，", "本分句依上下文确定的适用主体", "", "设立临时防火检查站", .choice⟩
theorem rule_467676a4929c_16 (e : Evidence) :
    review check_467676a4929c_16 e = outcome check_467676a4929c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_467676a4929c_16.context = .yes ∧ e.party check_467676a4929c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467676a4929c_16.action = .yes ∧ qualification check_467676a4929c_16 e = .yes :=
  review_iff check_467676a4929c_16 e
example : tests check_467676a4929c_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
