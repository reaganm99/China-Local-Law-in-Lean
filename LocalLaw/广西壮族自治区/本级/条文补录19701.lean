import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十一条（节选）　承办单位收到代表建议、批评和意见后，认为不属于本单位职责范围的，应当自收到交办文之日起十个工作日内向交办机构说明情况，由交办机构重新确定承办单位。
分句前提与独立义务核查
-/
def check_0dc394c97bb9_21 : Rule :=
  ⟨"承办单位收到代表建议、批评和意见后，认为不属于本单位职责范围的，", "本分句依上下文确定的适用主体", "", "自收到交办文之日起十个工作日内向交办机构说明情况", .duty⟩
theorem rule_0dc394c97bb9_21 (e : Evidence) :
    review check_0dc394c97bb9_21 e = outcome check_0dc394c97bb9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dc394c97bb9_21.context = .yes ∧ e.party check_0dc394c97bb9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dc394c97bb9_21.action = .yes ∧ qualification check_0dc394c97bb9_21 e = .yes :=
  review_iff check_0dc394c97bb9_21 e
example : tests check_0dc394c97bb9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十一条（节选）　选区内可以划分若干选民小组，由选民推选正副组长，负责本选民小组的选举事宜。
分句前提与独立选择许可核查
-/
def check_d618a471594d_11 : Rule :=
  ⟨"选区内", "本分句依上下文确定的适用主体", "", "划分若干选民小组", .choice⟩
theorem rule_d618a471594d_11 (e : Evidence) :
    review check_d618a471594d_11 e = outcome check_d618a471594d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d618a471594d_11.context = .yes ∧ e.party check_d618a471594d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d618a471594d_11.action = .yes ∧ qualification check_d618a471594d_11 e = .yes :=
  review_iff check_d618a471594d_11 e
example : tests check_d618a471594d_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第七条（节选）　人口少的村的村民委员会可以不设下属委员会，由村民委员会成员分工负责有关工作。
分句前提与独立选择许可核查
-/
def check_3eb5c590b56d_7 : Rule :=
  ⟨"本条适用范围与共同条件", "人口少的村的村民委员会", "", "不设下属委员会", .choice⟩
theorem rule_3eb5c590b56d_7 (e : Evidence) :
    review check_3eb5c590b56d_7 e = outcome check_3eb5c590b56d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3eb5c590b56d_7.context = .yes ∧ e.party check_3eb5c590b56d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3eb5c590b56d_7.action = .yes ∧ qualification check_3eb5c590b56d_7 e = .yes :=
  review_iff check_3eb5c590b56d_7 e
example : tests check_3eb5c590b56d_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第十四条（节选）　实施罚款和没收违法所得，必须使用罚没款收据。
分句前提与独立义务核查
-/
def check_a4b86dedb239_14 : Rule :=
  ⟨"实施罚款和没收违法所得，", "本分句依上下文确定的适用主体", "", "使用罚没款收据", .duty⟩
theorem rule_a4b86dedb239_14 (e : Evidence) :
    review check_a4b86dedb239_14 e = outcome check_a4b86dedb239_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4b86dedb239_14.context = .yes ∧ e.party check_a4b86dedb239_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4b86dedb239_14.action = .yes ∧ qualification check_a4b86dedb239_14 e = .yes :=
  review_iff check_a4b86dedb239_14 e
example : tests check_a4b86dedb239_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十三条（节选）　汽车租赁企业应当按照有关规定如实登记承租人身份信息、联系方式等，并保存相应信息不得少于一年；
分句前提与独立义务核查
-/
def check_fc4f32a08667_33 : Rule :=
  ⟨"本条适用范围与共同条件", "汽车租赁企业", "", "按照有关规定如实登记承租人身份信息、联系方式等", .duty⟩
theorem rule_fc4f32a08667_33 (e : Evidence) :
    review check_fc4f32a08667_33 e = outcome check_fc4f32a08667_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_33.context = .yes ∧ e.party check_fc4f32a08667_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_33.action = .yes ∧ qualification check_fc4f32a08667_33 e = .yes :=
  review_iff check_fc4f32a08667_33 e
example : tests check_fc4f32a08667_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十条（节选）　其中，未获得自治区人民代表大会通过的法规案，应当提请自治区人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_0c4bde179be1_80 : Rule :=
  ⟨"其中，未获得自治区人民代表大会通过的法规案，", "本分句依上下文确定的适用主体", "", "提请自治区人民代表大会审议决定", .duty⟩
theorem rule_0c4bde179be1_80 (e : Evidence) :
    review check_0c4bde179be1_80 e = outcome check_0c4bde179be1_80.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c4bde179be1_80.context = .yes ∧ e.party check_0c4bde179be1_80.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c4bde179be1_80.action = .yes ∧ qualification check_0c4bde179be1_80 e = .yes :=
  review_iff check_0c4bde179be1_80 e
example : tests check_0c4bde179be1_80 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十六条（节选）　邮政企业应当建立健全并严格执行邮件收寄验视、邮件保管保存、禁止和限制寄递物品、突发事件应急措施等安全保障制度，并加强内部治安管理。
分句前提与独立义务核查
-/
def check_395b168e7eb3_16 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政企业", "", "建立健全并严格执行邮件收寄验视、邮件保管保存、禁止和限制寄递物品、突发事件应急措施等安全保障制度", .duty⟩
theorem rule_395b168e7eb3_16 (e : Evidence) :
    review check_395b168e7eb3_16 e = outcome check_395b168e7eb3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_16.context = .yes ∧ e.party check_395b168e7eb3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_16.action = .yes ∧ qualification check_395b168e7eb3_16 e = .yes :=
  review_iff check_395b168e7eb3_16 e
example : tests check_395b168e7eb3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十三条（节选）　强制隔离戒毒所应当对接受戒毒的未成年人与成年人实行分别管理。
分句前提与独立义务核查
-/
def check_7fb4ee274020_33 : Rule :=
  ⟨"强制隔离戒毒所", "本分句依上下文确定的适用主体", "", "对接受戒毒的未成年人与成年人实行分别管理", .duty⟩
theorem rule_7fb4ee274020_33 (e : Evidence) :
    review check_7fb4ee274020_33 e = outcome check_7fb4ee274020_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_33.context = .yes ∧ e.party check_7fb4ee274020_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_33.action = .yes ∧ qualification check_7fb4ee274020_33 e = .yes :=
  review_iff check_7fb4ee274020_33 e
example : tests check_7fb4ee274020_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
