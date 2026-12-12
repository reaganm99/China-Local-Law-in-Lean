import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第十七条（节选）　打捞清运责任单位对影响嘉陵江水域环境的漂浮物、水生植物、有害藻类等应当及时组织打捞清运，
及时办理
-/
def check_ca9bca9bef45_17 : Rule := ⟨.time, "打捞清运责任单位对影响嘉陵江水域环境的漂浮物、水生植物、有害藻类等", "及时", "组织打捞清运"⟩
theorem rule_ca9bca9bef45_17 (e : Evidence) :
    review check_ca9bca9bef45_17 e = .complete ↔ fulfilled check_ca9bca9bef45_17 e :=
  complete_iff check_ca9bca9bef45_17 e
example : tests check_ca9bca9bef45_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二十三条（节选）　畜禽以及水产养殖场（小区）、养殖专业户应当按照国家和省级相关畜禽水产养殖规定进行污染防治设施标准化改造和建设，
依指定依据办理
-/
def check_ca9bca9bef45_23 : Rule := ⟨.basis, "畜禽以及水产养殖场（小区）、养殖专业户", "按照国家和省级相关畜禽水产养殖规定", "进行污染防治设施标准化改造和建设"⟩
theorem rule_ca9bca9bef45_23 (e : Evidence) :
    review check_ca9bca9bef45_23 e = .complete ↔ fulfilled check_ca9bca9bef45_23 e :=
  complete_iff check_ca9bca9bef45_23 e
example : tests check_ca9bca9bef45_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十九条（节选）　对遭到破坏的山体或者存在地质灾害隐患的山体，应当及时修复治理，
及时办理
-/
def check_cff42ec3936d_29 : Rule := ⟨.time, "对遭到破坏的山体或者存在地质灾害隐患的山体，", "及时", "修复治理"⟩
theorem rule_cff42ec3936d_29 (e : Evidence) :
    review check_cff42ec3936d_29 e = .complete ↔ fulfilled check_cff42ec3936d_29 e :=
  complete_iff check_cff42ec3936d_29 e
example : tests check_cff42ec3936d_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十条（节选）　化粪池和储粪池的产权人或者管理者应当定期对其进行疏通、掏挖和消毒。
周期办理
-/
def check_421bb1e539e8_30 : Rule := ⟨.period, "化粪池和储粪池的产权人或者管理者", "定期", "对其进行疏通、掏挖和消毒"⟩
theorem rule_421bb1e539e8_30 (e : Evidence) :
    review check_421bb1e539e8_30 e = .complete ↔ fulfilled check_421bb1e539e8_30 e :=
  complete_iff check_421bb1e539e8_30 e
example : tests check_421bb1e539e8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第二十六条（节选）　公共场所应当按照有关规定设置盲道、坡道、电梯等无障碍设施，
依指定依据办理
-/
def check_8d200477b451_26 : Rule := ⟨.basis, "公共场所", "按照有关规定", "设置盲道、坡道、电梯等无障碍设施"⟩
theorem rule_8d200477b451_26 (e : Evidence) :
    review check_8d200477b451_26 e = .complete ↔ fulfilled check_8d200477b451_26 e :=
  complete_iff check_8d200477b451_26 e
example : tests check_8d200477b451_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十七条（节选）　物业服务人更换项目负责人的，应当及时告知业主、业主委员会并说明原因，
及时办理
-/
def check_9f4dbcbcf9e2_17 : Rule := ⟨.time, "物业服务人更换项目负责人的，", "及时", "告知业主、业主委员会并说明原因"⟩
theorem rule_9f4dbcbcf9e2_17 (e : Evidence) :
    review check_9f4dbcbcf9e2_17 e = .complete ↔ fulfilled check_9f4dbcbcf9e2_17 e :=
  complete_iff check_9f4dbcbcf9e2_17 e
example : tests check_9f4dbcbcf9e2_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第二十四条（节选）　对物业服务区域内的违法建设行为，物业服务人应当及时采取合理措施制止，
及时办理
-/
def check_9f4dbcbcf9e2_24 : Rule := ⟨.time, "对物业服务区域内的违法建设行为，物业服务人", "及时", "采取合理措施制止"⟩
theorem rule_9f4dbcbcf9e2_24 (e : Evidence) :
    review check_9f4dbcbcf9e2_24 e = .complete ↔ fulfilled check_9f4dbcbcf9e2_24 e :=
  complete_iff check_9f4dbcbcf9e2_24 e
example : tests check_9f4dbcbcf9e2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第十一条（节选）　市、县（市、区）有关部门应当定期组织开展红色资源调查工作，
周期办理
-/
def check_fc50e20508c1_11 : Rule := ⟨.period, "市、县（市、区）有关部门", "定期", "组织开展红色资源调查工作"⟩
theorem rule_fc50e20508c1_11 (e : Evidence) :
    review check_fc50e20508c1_11 e = .complete ↔ fulfilled check_fc50e20508c1_11 e :=
  complete_iff check_fc50e20508c1_11 e
example : tests check_fc50e20508c1_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
