import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第七条（节选）　市、县人民政府编制国土空间规划时应当为农贸市场建设预留空间，
首项明确行为的履行义务
-/
def check_713f456be461_7 : Rule :=
  ⟨"市、县人民政府编制国土空间规划时", "本分句依上下文确定的适用主体", "", "为农贸市场建设预留空间", .duty⟩
theorem rule_713f456be461_7 (e : Evidence) :
    review check_713f456be461_7 e = outcome check_713f456be461_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_713f456be461_7.context = .yes ∧ e.party check_713f456be461_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_713f456be461_7.action = .yes ∧ qualification check_713f456be461_7 e = .yes :=
  review_iff check_713f456be461_7 e
example : tests check_713f456be461_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第二十三条（节选）　经营活禽的农贸市场应当实行存放区、宰杀区、售卖区相分离的制度，
首项明确行为的履行义务
-/
def check_713f456be461_23 : Rule :=
  ⟨"经营活禽的农贸市场", "本分句依上下文确定的适用主体", "", "实行存放区、宰杀区、售卖区相分离的制度", .duty⟩
theorem rule_713f456be461_23 (e : Evidence) :
    review check_713f456be461_23 e = outcome check_713f456be461_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_713f456be461_23.context = .yes ∧ e.party check_713f456be461_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_713f456be461_23.action = .yes ∧ qualification check_713f456be461_23 e = .yes :=
  review_iff check_713f456be461_23 e
example : tests check_713f456be461_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十九条（节选）　法制委员会根据各代表团和有关专门委员会的审议意见，对列入市人民代表大会会议议程的地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，
首项明确行为的履行义务
-/
def check_293e5007a7be_29 : Rule :=
  ⟨"法制委员会根据各代表团和有关专门委员会的审议意见，对列入市人民代表大会会议议程的地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在审议结果报告中予以说明", .duty⟩
theorem rule_293e5007a7be_29 (e : Evidence) :
    review check_293e5007a7be_29 e = outcome check_293e5007a7be_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_293e5007a7be_29.context = .yes ∧ e.party check_293e5007a7be_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_293e5007a7be_29.action = .yes ∧ qualification check_293e5007a7be_29 e = .yes :=
  review_iff check_293e5007a7be_29 e
example : tests check_293e5007a7be_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第五十九条（节选）　报请批准的地方性法规，省人民代表大会常务委员会要求修改后另行报请批准的，法制委员会可以根据修改意见进行审议、修改，
首项明确行为的选择办理
-/
def check_293e5007a7be_59 : Rule :=
  ⟨"报请批准的地方性法规，省人民代表大会常务委员会要求修改后另行报请批准的", "法制委员会", "", "根据修改意见进行审议、修改", .choice⟩
theorem rule_293e5007a7be_59 (e : Evidence) :
    review check_293e5007a7be_59 e = outcome check_293e5007a7be_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_293e5007a7be_59.context = .yes ∧ e.party check_293e5007a7be_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_293e5007a7be_59.action = .yes ∧ qualification check_293e5007a7be_59 e = .yes :=
  review_iff check_293e5007a7be_59 e
example : tests check_293e5007a7be_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十六条（节选）　化工园区应当建设安全风险智能化管控平台，
首项明确行为的履行义务
-/
def check_e7605cb52c4c_26 : Rule :=
  ⟨"化工园区", "本分句依上下文确定的适用主体", "", "建设安全风险智能化管控平台", .duty⟩
theorem rule_e7605cb52c4c_26 (e : Evidence) :
    review check_e7605cb52c4c_26 e = outcome check_e7605cb52c4c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_26.context = .yes ∧ e.party check_e7605cb52c4c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_26.action = .yes ∧ qualification check_e7605cb52c4c_26 e = .yes :=
  review_iff check_e7605cb52c4c_26 e
example : tests check_e7605cb52c4c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十六条（节选）　利用城乡自建住宅从事家庭生产加工、民宿、农家乐等生产经营活动的，应当落实防火分隔、安全疏散等消防安全措施，
首项明确行为的履行义务
-/
def check_f98c956b8467_26 : Rule :=
  ⟨"利用城乡自建住宅从事家庭生产加工、民宿、农家乐等生产经营活动的，", "本分句依上下文确定的适用主体", "", "落实防火分隔、安全疏散等消防安全措施", .duty⟩
theorem rule_f98c956b8467_26 (e : Evidence) :
    review check_f98c956b8467_26 e = outcome check_f98c956b8467_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f98c956b8467_26.context = .yes ∧ e.party check_f98c956b8467_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f98c956b8467_26.action = .yes ∧ qualification check_f98c956b8467_26 e = .yes :=
  review_iff check_f98c956b8467_26 e
example : tests check_f98c956b8467_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
