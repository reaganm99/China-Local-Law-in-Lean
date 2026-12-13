import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第二十一条（节选）　农民合作社不得弄虚作假骗取国家财政补助资金，其经营管理人员不得侵占、挪用、私分农民合作社的财产，不得侵犯其他成员的合法权益。
分句前提与独立禁止事项核查
-/
def check_93c79d4d222c_21 : Rule :=
  ⟨"农民合作社", "本分句依上下文确定的适用主体", "", "弄虚作假骗取国家财政补助资金", .ban⟩
theorem rule_93c79d4d222c_21 (e : Evidence) :
    review check_93c79d4d222c_21 e = outcome check_93c79d4d222c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_93c79d4d222c_21.context = .yes ∧ e.party check_93c79d4d222c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93c79d4d222c_21.action = .yes ∧ qualification check_93c79d4d222c_21 e = .yes :=
  review_iff check_93c79d4d222c_21 e
example : tests check_93c79d4d222c_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十一条（节选）　工会可以依法兴办为职工服务的企业、事业单位，其隶属关系不得随意改变。
分句前提与独立选择许可核查
-/
def check_a3679e52960b_41 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "依法", "兴办为职工服务的企业、事业单位", .choice⟩
theorem rule_a3679e52960b_41 (e : Evidence) :
    review check_a3679e52960b_41 e = outcome check_a3679e52960b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3679e52960b_41.context = .yes ∧ e.party check_a3679e52960b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3679e52960b_41.action = .yes ∧ qualification check_a3679e52960b_41 e = .yes :=
  review_iff check_a3679e52960b_41 e
example : tests check_a3679e52960b_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二十六条（节选）　民用机场运营人发现前款所列行为，应当予以制止，并及时告知有关部门依法处理。
分句前提与独立义务核查
-/
def check_31b9e74b77e8_26 : Rule :=
  ⟨"民用机场运营人发现前款所列行为，", "本分句依上下文确定的适用主体", "", "予以制止", .duty⟩
theorem rule_31b9e74b77e8_26 (e : Evidence) :
    review check_31b9e74b77e8_26 e = outcome check_31b9e74b77e8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_31b9e74b77e8_26.context = .yes ∧ e.party check_31b9e74b77e8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31b9e74b77e8_26.action = .yes ∧ qualification check_31b9e74b77e8_26 e = .yes :=
  review_iff check_31b9e74b77e8_26 e
example : tests check_31b9e74b77e8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第十六条（节选）　申请使用海域时，下列项目用海的海域使用申请人，应当提交海域使用论证报告书；
分句前提与独立义务核查
-/
def check_67c069c82dd8_16 : Rule :=
  ⟨"申请使用海域时，下列项目用海的海域使用申请人，", "本分句依上下文确定的适用主体", "", "提交海域使用论证报告书", .duty⟩
theorem rule_67c069c82dd8_16 (e : Evidence) :
    review check_67c069c82dd8_16 e = outcome check_67c069c82dd8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c069c82dd8_16.context = .yes ∧ e.party check_67c069c82dd8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c069c82dd8_16.action = .yes ∧ qualification check_67c069c82dd8_16 e = .yes :=
  review_iff check_67c069c82dd8_16 e
example : tests check_67c069c82dd8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十六条（节选）　从事修理、加工业的经营者，应当事先告知消费者待修商品的故障以及修理、加工所需要的零部件、材料、期限、费用等真实情况，经消费者同意后，再作修理、加工，并保证修理、加工质量。
分句前提与独立义务核查
-/
def check_e832468b6ebf_36 : Rule :=
  ⟨"从事修理、加工业的经营者，", "本分句依上下文确定的适用主体", "事先", "告知消费者待修商品的故障以及修理、加工所需要的零部件、材料、期限、费用等真实情况", .duty⟩
theorem rule_e832468b6ebf_36 (e : Evidence) :
    review check_e832468b6ebf_36 e = outcome check_e832468b6ebf_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e832468b6ebf_36.context = .yes ∧ e.party check_e832468b6ebf_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e832468b6ebf_36.action = .yes ∧ qualification check_e832468b6ebf_36 e = .yes :=
  review_iff check_e832468b6ebf_36 e
example : tests check_e832468b6ebf_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十条（节选）　渔业船舶制造、改造、维修中，有关航行、作业、人身财产安全和防止污染生态环境的重要设备、部件和材料，应当经渔业船舶检验机构检验合格后方可使用。
分句前提与独立义务核查
-/
def check_aadfa7586b43_20 : Rule :=
  ⟨"渔业船舶制造、改造、维修中，有关航行、作业、人身财产安全和防止污染生态环境的重要设备、部件和材料，", "本分句依上下文确定的适用主体", "", "经渔业船舶检验机构检验合格后方可使用", .duty⟩
theorem rule_aadfa7586b43_20 (e : Evidence) :
    review check_aadfa7586b43_20 e = outcome check_aadfa7586b43_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_aadfa7586b43_20.context = .yes ∧ e.party check_aadfa7586b43_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aadfa7586b43_20.action = .yes ∧ qualification check_aadfa7586b43_20 e = .yes :=
  review_iff check_aadfa7586b43_20 e
example : tests check_aadfa7586b43_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十五条（节选）　城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜，城市市区和县城内禁止饲养大型犬和烈性犬。
分句前提与独立禁止事项核查
-/
def check_b40629d06a8d_15 : Rule :=
  ⟨"城市市区内", "本分句依上下文确定的适用主体", "", "饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", .ban⟩
theorem rule_b40629d06a8d_15 (e : Evidence) :
    review check_b40629d06a8d_15 e = outcome check_b40629d06a8d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b40629d06a8d_15.context = .yes ∧ e.party check_b40629d06a8d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b40629d06a8d_15.action = .yes ∧ qualification check_b40629d06a8d_15 e = .yes :=
  review_iff check_b40629d06a8d_15 e
example : tests check_b40629d06a8d_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十九条（节选）　国家规定由指定单位统一收购的矿产品，必须交售给指定单位，其他单位和个人一律不得收购，开采者不得自行销售或交换。
分句前提与独立义务核查
-/
def check_b5e7776a47e1_39 : Rule :=
  ⟨"国家规定由指定单位统一收购的矿产品，", "本分句依上下文确定的适用主体", "", "交售给指定单位", .duty⟩
theorem rule_b5e7776a47e1_39 (e : Evidence) :
    review check_b5e7776a47e1_39 e = outcome check_b5e7776a47e1_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5e7776a47e1_39.context = .yes ∧ e.party check_b5e7776a47e1_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5e7776a47e1_39.action = .yes ∧ qualification check_b5e7776a47e1_39 e = .yes :=
  review_iff check_b5e7776a47e1_39 e
example : tests check_b5e7776a47e1_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三十六条（节选）　对吸毒成瘾人员，公安机关可以责令其接受社区戒毒，并出具责令社区戒毒决定书，送达本人及其家属，通知本人户籍所在地或者现居住地乡镇人民政府、街道办事处。
分句前提与独立选择许可核查
-/
def check_4797477adf6c_36 : Rule :=
  ⟨"对吸毒成瘾人员", "公安机关", "", "责令其接受社区戒毒", .choice⟩
theorem rule_4797477adf6c_36 (e : Evidence) :
    review check_4797477adf6c_36 e = outcome check_4797477adf6c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4797477adf6c_36.context = .yes ∧ e.party check_4797477adf6c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4797477adf6c_36.action = .yes ∧ qualification check_4797477adf6c_36 e = .yes :=
  review_iff check_4797477adf6c_36 e
example : tests check_4797477adf6c_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十五条（节选）　特定时期经国家邮政管理部门批准，省邮政管理部门可以公布国家禁止寄递物品之外的禁寄物品名录。
分句前提与独立选择许可核查
-/
def check_65ee4754b1f2_35 : Rule :=
  ⟨"特定时期经国家邮政管理部门批准", "省邮政管理部门", "", "公布国家禁止寄递物品之外的禁寄物品名录", .choice⟩
theorem rule_65ee4754b1f2_35 (e : Evidence) :
    review check_65ee4754b1f2_35 e = outcome check_65ee4754b1f2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_65ee4754b1f2_35.context = .yes ∧ e.party check_65ee4754b1f2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65ee4754b1f2_35.action = .yes ∧ qualification check_65ee4754b1f2_35 e = .yes :=
  review_iff check_65ee4754b1f2_35 e
example : tests check_65ee4754b1f2_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
