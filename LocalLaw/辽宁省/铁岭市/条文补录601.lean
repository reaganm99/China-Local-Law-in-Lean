import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第十八条（节选）　路面出现坑槽、碎裂隆起、溢水以及水毁、塌陷等情形的，管理单位应当在规定的期限内修复；
分句条件义务
-/
def check_833ce8ac83b0_18 : Branch := ⟨.d, "路面出现坑槽、碎裂隆起、溢水以及水毁、塌陷等情形的", "管理单位", "在规定的期限内修复", ""⟩
theorem rule_833ce8ac83b0_18 (e) :
    evaluate check_833ce8ac83b0_18 e = .opposed ↔ Violated check_833ce8ac83b0_18 e :=
  conflict_iff _ _
example : tests check_833ce8ac83b0_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第二十七条（节选）　经验收不合格的，建设单位应当在规定的期限内改正。
分句条件义务
-/
def check_833ce8ac83b0_27 : Branch := ⟨.d, "经验收不合格的", "建设单位", "在规定的期限内改正", ""⟩
theorem rule_833ce8ac83b0_27 (e) :
    evaluate check_833ce8ac83b0_27 e = .opposed ↔ Violated check_833ce8ac83b0_27 e :=
  conflict_iff _ _
example : tests check_833ce8ac83b0_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第二十条（节选）　对违法占用消防通道停车的，停车场经营者或者管理者应当予以劝阻或者制止；
分句条件义务
-/
def check_b2fa615ae99b_20 : Branch := ⟨.d, "对违法占用消防通道停车的", "停车场经营者或者管理者", "予以劝阻或者制止", ""⟩
theorem rule_b2fa615ae99b_20 (e) :
    evaluate check_b2fa615ae99b_20 e = .opposed ↔ Violated check_b2fa615ae99b_20 e :=
  conflict_iff _ _
example : tests check_b2fa615ae99b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门在编制新能源发展相关规划过程中，应当依法组织进行环境影响评价和气候可行性论证，并征求有关单位、专家和公众的意见。
条件下的两项义务
-/
def check_4799a4c8793f_12 : Branch := ⟨.dd, "市、县（市、区）人民政府及其有关部门在编制新能源发展相关规划过程中", "", "依法组织进行环境影响评价和气候可行性论证", "征求有关单位、专家和公众的意见"⟩
theorem rule_4799a4c8793f_12 (e) :
    evaluate check_4799a4c8793f_12 e = .opposed ↔ Violated check_4799a4c8793f_12 e :=
  conflict_iff _ _
example : tests check_4799a4c8793f_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十二条（节选）　市、县（市、区）发展改革部门会同有关部门编制充（换）电基础设施建设规划时，应当将光储充充电设施建设纳入规划，推进光伏发电、储能、充电一体化建设。
分句条件义务
-/
def check_4799a4c8793f_22 : Branch := ⟨.d, "市、县（市、区）发展改革部门会同有关部门编制充（换）电基础设施建设规划时", "", "将光储充充电设施建设纳入规划，推进光伏发电、储能、充电一体化建设", ""⟩
theorem rule_4799a4c8793f_22 (e) :
    evaluate check_4799a4c8793f_22 e = .opposed ↔ Violated check_4799a4c8793f_22 e :=
  conflict_iff _ _
example : tests check_4799a4c8793f_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第二十条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供气象灾害有关情况，不得隐瞒、谎报或者授意他人隐瞒、谎报气象灾害信息和灾情。
义务与禁止
-/
def check_fb081004fcea_20 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供气象灾害有关情况", "隐瞒、谎报或者授意他人隐瞒、谎报气象灾害信息和灾情"⟩
theorem rule_fb081004fcea_20 (e) :
    evaluate check_fb081004fcea_20 e = .opposed ↔ Violated check_fb081004fcea_20 e :=
  conflict_iff _ _
example : tests check_fb081004fcea_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第四十九条（节选）　物业管理区域内依法配建的人民防空工程平时用作停车位的，应当按照设计文件在实地标注，并向全体业主开放。
条件下的两项义务
-/
def check_834934156f6d_49 : Branch := ⟨.dd, "物业管理区域内依法配建的人民防空工程平时用作停车位的", "", "按照设计文件在实地标注", "向全体业主开放"⟩
theorem rule_834934156f6d_49 (e) :
    evaluate check_834934156f6d_49 e = .opposed ↔ Violated check_834934156f6d_49 e :=
  conflict_iff _ _
example : tests check_834934156f6d_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第五十六条（节选）　公布内容发生变化的，应当及时更新；
分句条件义务
-/
def check_834934156f6d_56 : Branch := ⟨.d, "公布内容发生变化的", "", "及时更新", ""⟩
theorem rule_834934156f6d_56 (e) :
    evaluate check_834934156f6d_56 e = .opposed ↔ Violated check_834934156f6d_56 e :=
  conflict_iff _ _
example : tests check_834934156f6d_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第五十九条（节选）　造成业主损失的，应当赔偿损失。
分句条件义务
-/
def check_834934156f6d_59 : Branch := ⟨.d, "造成业主损失的", "", "赔偿损失", ""⟩
theorem rule_834934156f6d_59 (e) :
    evaluate check_834934156f6d_59 e = .opposed ↔ Violated check_834934156f6d_59 e :=
  conflict_iff _ _
example : tests check_834934156f6d_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六十七条（节选）　选择自行管理的，应当在银行设立住宅专项维修资金专户，接受物业管理行政主管部门的监督。
分句条件义务
-/
def check_834934156f6d_67 : Branch := ⟨.d, "选择自行管理的", "", "在银行设立住宅专项维修资金专户，接受物业管理行政主管部门的监督", ""⟩
theorem rule_834934156f6d_67 (e) :
    evaluate check_834934156f6d_67 e = .opposed ↔ Violated check_834934156f6d_67 e :=
  conflict_iff _ _
example : tests check_834934156f6d_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第六十九条（节选）　业主自建充电基础设施的，物业服务企业应当与其签订服务协议，并协助管理。
条件下的两项义务
-/
def check_834934156f6d_69 : Branch := ⟨.dd, "业主自建充电基础设施的", "物业服务企业", "与其签订服务协议", "协助管理"⟩
theorem rule_834934156f6d_69 (e) :
    evaluate check_834934156f6d_69 e = .opposed ↔ Violated check_834934156f6d_69 e :=
  conflict_iff _ _
example : tests check_834934156f6d_69 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七十三条（节选）　决定实施自行管理的，应当就管理负责人、管理事项、管理实施方式、管理责任的承担人、人员雇佣等事项作出决定。
分句条件义务
-/
def check_834934156f6d_73 : Branch := ⟨.d, "决定实施自行管理的", "", "就管理负责人、管理事项、管理实施方式、管理责任的承担人、人员雇佣等事项作出决定", ""⟩
theorem rule_834934156f6d_73 (e) :
    evaluate check_834934156f6d_73 e = .opposed ↔ Violated check_834934156f6d_73 e :=
  conflict_iff _ _
example : tests check_834934156f6d_73 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第十八条（节选）　举办其他群众性活动的，应当经市林业行政主管部门批准。
分句条件义务
-/
def check_09a088c37066_18 : Branch := ⟨.d, "举办其他群众性活动的", "", "经市林业行政主管部门批准", ""⟩
theorem rule_09a088c37066_18 (e) :
    evaluate check_09a088c37066_18 e = .opposed ↔ Violated check_09a088c37066_18 e :=
  conflict_iff _ _
example : tests check_09a088c37066_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
