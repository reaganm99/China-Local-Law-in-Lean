import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第十八条（节选）　养犬管理服务费用于养犬登记、收容救助等相关工作，收取和使用情况应当定期向社会公布，
周期办理
-/
def check_87a1d7fc743c_18 : Rule := ⟨.period, "养犬管理服务费用于养犬登记、收容救助等相关工作，收取和使用情况", "定期", "向社会公布"⟩
theorem rule_87a1d7fc743c_18 (e : Evidence) :
    review check_87a1d7fc743c_18 e = .complete ↔ fulfilled check_87a1d7fc743c_18 e :=
  complete_iff check_87a1d7fc743c_18 e
example : tests check_87a1d7fc743c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第二十二条（节选）　犬只伤害他人的，养犬人应当立即将伤者送至医疗机构诊治，
立即办理
-/
def check_87a1d7fc743c_22 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将伤者送至医疗机构诊治"⟩
theorem rule_87a1d7fc743c_22 (e : Evidence) :
    review check_87a1d7fc743c_22 e = .complete ↔ fulfilled check_87a1d7fc743c_22 e :=
  complete_iff check_87a1d7fc743c_22 e
example : tests check_87a1d7fc743c_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第十条（节选）　农贸市场实行星级管理制度，市场监督管理部门应当会同有关部门制定星级农贸市场创建标准和考核评估奖励制度，
会同办理
-/
def check_1ceda34ac6d6_10 : Rule := ⟨.joint, "农贸市场实行星级管理制度，市场监督管理部门", "会同有关部门", "制定星级农贸市场创建标准和考核评估奖励制度"⟩
theorem rule_1ceda34ac6d6_10 (e : Evidence) :
    review check_1ceda34ac6d6_10 e = .complete ↔ fulfilled check_1ceda34ac6d6_10 e :=
  complete_iff check_1ceda34ac6d6_10 e
example : tests check_1ceda34ac6d6_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第八条（节选）　接到投诉或者举报的部门应当及时对投诉举报的问题调查处理，
及时办理
-/
def check_1a2c3b94b74e_8 : Rule := ⟨.time, "接到投诉或者举报的部门", "及时", "对投诉举报的问题调查处理"⟩
theorem rule_1a2c3b94b74e_8 (e : Evidence) :
    review check_1a2c3b94b74e_8 e = .complete ↔ fulfilled check_1a2c3b94b74e_8 e :=
  complete_iff check_1a2c3b94b74e_8 e
example : tests check_1a2c3b94b74e_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第八条（节选）　市、县（区）人民政府矿产资源行政主管部门应当按照有关规定编制高岭土、石英砂等本地区特色矿种的专项规划，
依指定依据办理
-/
def check_acc68d3d4573_8 : Rule := ⟨.basis, "市、县（区）人民政府矿产资源行政主管部门", "按照有关规定", "编制高岭土、石英砂等本地区特色矿种的专项规划"⟩
theorem rule_acc68d3d4573_8 (e : Evidence) :
    review check_acc68d3d4573_8 e = .complete ↔ fulfilled check_acc68d3d4573_8 e :=
  complete_iff check_acc68d3d4573_8 e
example : tests check_acc68d3d4573_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十八条（节选）　不能按时提请审议的，提案人应当书面说明理由。
书面方式
-/
def check_321b9ca12ad7_18 : Rule := ⟨.written, "不能按时提请审议的，提案人", "书面", "说明理由"⟩
theorem rule_321b9ca12ad7_18 (e : Evidence) :
    review check_321b9ca12ad7_18 e = .complete ↔ fulfilled check_321b9ca12ad7_18 e :=
  complete_iff check_321b9ca12ad7_18 e
example : tests check_321b9ca12ad7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第六十九条（节选）　已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
及时办理
-/
def check_321b9ca12ad7_69 : Rule := ⟨.time, "已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，", "及时", "予以修改或者废止"⟩
theorem rule_321b9ca12ad7_69 (e : Evidence) :
    review check_321b9ca12ad7_69 e = .complete ↔ fulfilled check_321b9ca12ad7_69 e :=
  complete_iff check_321b9ca12ad7_69 e
example : tests check_321b9ca12ad7_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6
原文节选
第二十一条（节选）　网格化服务管理机构对可能发生的重大矛盾纠纷、群体性事件、突发事件以及其他重大紧急情况，应当及时按照有关规定报告。
及时办理
-/
def check_bd1c3c02e585_21 : Rule := ⟨.time, "网格化服务管理机构对可能发生的重大矛盾纠纷、群体性事件、突发事件以及其他重大紧急情况，", "及时", "按照有关规定报告"⟩
theorem rule_bd1c3c02e585_21 (e : Evidence) :
    review check_bd1c3c02e585_21 e = .complete ↔ fulfilled check_bd1c3c02e585_21 e :=
  complete_iff check_bd1c3c02e585_21 e
example : tests check_bd1c3c02e585_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十一条（节选）　对存续状态受到威胁、濒临消失的非物质文化遗产代表性项目，文化和旅游主管部门应当会同有关部门制定抢救保护方案，
会同办理
-/
def check_167d3175d0d2_11 : Rule := ⟨.joint, "对存续状态受到威胁、濒临消失的非物质文化遗产代表性项目，文化和旅游主管部门", "会同有关部门", "制定抢救保护方案"⟩
theorem rule_167d3175d0d2_11 (e : Evidence) :
    review check_167d3175d0d2_11 e = .complete ↔ fulfilled check_167d3175d0d2_11 e :=
  complete_iff check_167d3175d0d2_11 e
example : tests check_167d3175d0d2_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十二条（节选）　对丧失传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，文化和旅游主管部门应当及时开展调查，
及时办理
-/
def check_167d3175d0d2_12 : Rule := ⟨.time, "对丧失传承人、客观存续条件已经消失或者基本消失的非物质文化遗产代表性项目，文化和旅游主管部门", "及时", "开展调查"⟩
theorem rule_167d3175d0d2_12 (e : Evidence) :
    review check_167d3175d0d2_12 e = .complete ↔ fulfilled check_167d3175d0d2_12 e :=
  complete_iff check_167d3175d0d2_12 e
example : tests check_167d3175d0d2_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
