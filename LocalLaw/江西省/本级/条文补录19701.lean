import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第十一条（节选）　政府举办的中医医疗机构应当控制非卫生技术人员进入，卫生技术人员的比例不得低于国家规定的标准，中医药人员占卫生技术人员比例应当超过百分之六十。
分句前提与独立义务核查
-/
def check_6d8b49744c72_11 : Rule :=
  ⟨"本条适用范围与共同条件", "政府举办的中医医疗机构", "", "控制非卫生技术人员进入", .duty⟩
theorem rule_6d8b49744c72_11 (e : Evidence) :
    review check_6d8b49744c72_11 e = outcome check_6d8b49744c72_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_11.context = .yes ∧ e.party check_6d8b49744c72_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_11.action = .yes ∧ qualification check_6d8b49744c72_11 e = .yes :=
  review_iff check_6d8b49744c72_11 e
example : tests check_6d8b49744c72_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第十九条（节选）　各设区的市和县（市）的城市规划区应当禁止使用粘土砖。
分句前提与独立义务核查
-/
def check_5d2f0703a737_19 : Rule :=
  ⟨"各设区的市和县（市）的城市规划区", "本分句依上下文确定的适用主体", "", "禁止使用粘土砖", .duty⟩
theorem rule_5d2f0703a737_19 (e : Evidence) :
    review check_5d2f0703a737_19 e = outcome check_5d2f0703a737_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d2f0703a737_19.context = .yes ∧ e.party check_5d2f0703a737_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d2f0703a737_19.action = .yes ∧ qualification check_5d2f0703a737_19 e = .yes :=
  review_iff check_5d2f0703a737_19 e
example : tests check_5d2f0703a737_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十四条（节选）　设区的市、县（市、区）人民政府应当根据国家规定和当地实际情况采取划定限制或者禁止通行区域、经济补偿等措施逐步淘汰排放标准较低的机动车。
分句前提与独立义务核查
-/
def check_22c0a992b1de_34 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市、区）人民政府", "", "根据国家规定和当地实际情况采取划定限制或者禁止通行区域、经济补偿等措施逐步淘汰排放标准较低的机动车", .duty⟩
theorem rule_22c0a992b1de_34 (e : Evidence) :
    review check_22c0a992b1de_34 e = outcome check_22c0a992b1de_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c0a992b1de_34.context = .yes ∧ e.party check_22c0a992b1de_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c0a992b1de_34.action = .yes ∧ qualification check_22c0a992b1de_34 e = .yes :=
  review_iff check_22c0a992b1de_34 e
example : tests check_22c0a992b1de_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三条（节选）　气象工作应当把公益性气象服务放在首位，气象台站应当主动为各级人民政府决策、防御和减轻气象灾害、国防建设提供公益服务；
分句前提与独立义务核查
-/
def check_f9cd050fb1b9_3 : Rule :=
  ⟨"本条适用范围与共同条件", "气象工作", "", "把公益性气象服务放在首位", .duty⟩
theorem rule_f9cd050fb1b9_3 (e : Evidence) :
    review check_f9cd050fb1b9_3 e = outcome check_f9cd050fb1b9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9cd050fb1b9_3.context = .yes ∧ e.party check_f9cd050fb1b9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9cd050fb1b9_3.action = .yes ∧ qualification check_f9cd050fb1b9_3 e = .yes :=
  review_iff check_f9cd050fb1b9_3 e
example : tests check_f9cd050fb1b9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第六条（节选）　户外广告内容应当真实、合法，符合社会主义精神文明建设的要求，不得以任何形式欺骗和误导消费者，不得贬低其他生产经营者的商品或者服务。
分句前提与独立义务核查
-/
def check_c1007b3c4dc5_6 : Rule :=
  ⟨"本条适用范围与共同条件", "户外广告内容", "", "真实、合法", .duty⟩
theorem rule_c1007b3c4dc5_6 (e : Evidence) :
    review check_c1007b3c4dc5_6 e = outcome check_c1007b3c4dc5_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1007b3c4dc5_6.context = .yes ∧ e.party check_c1007b3c4dc5_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1007b3c4dc5_6.action = .yes ∧ qualification check_c1007b3c4dc5_6 e = .yes :=
  review_iff check_c1007b3c4dc5_6 e
example : tests check_c1007b3c4dc5_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二十七条（节选）　登记参加选举的村民对选票上所列的候选人可以投赞成票，可以投反对票，可以另选本村其他有选举权的村民，也可以弃权。
分句前提与独立选择许可核查
-/
def check_996a48c15d98_27 : Rule :=
  ⟨"登记参加选举的村民对选票上所列的候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_996a48c15d98_27 (e : Evidence) :
    review check_996a48c15d98_27 e = outcome check_996a48c15d98_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_996a48c15d98_27.context = .yes ∧ e.party check_996a48c15d98_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_996a48c15d98_27.action = .yes ∧ qualification check_996a48c15d98_27 e = .yes :=
  review_iff check_996a48c15d98_27 e
example : tests check_996a48c15d98_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文节选
第四十六条（节选）　被解除强制隔离戒毒人员的家属、所在单位、户籍所在地或者现居住地公安派出所应当将其领回。
分句前提与独立义务核查
-/
def check_e7b1b9dea823_46 : Rule :=
  ⟨"被解除强制隔离戒毒人员的家属、所在单位、户籍所在地或者现居住地公安派出所", "本分句依上下文确定的适用主体", "", "将其领回", .duty⟩
theorem rule_e7b1b9dea823_46 (e : Evidence) :
    review check_e7b1b9dea823_46 e = outcome check_e7b1b9dea823_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7b1b9dea823_46.context = .yes ∧ e.party check_e7b1b9dea823_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7b1b9dea823_46.action = .yes ∧ qualification check_e7b1b9dea823_46 e = .yes :=
  review_iff check_e7b1b9dea823_46 e
example : tests check_e7b1b9dea823_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
