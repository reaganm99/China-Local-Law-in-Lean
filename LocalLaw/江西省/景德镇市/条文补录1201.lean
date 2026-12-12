import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十条（节选）　市、县（市）自然资源和规划部门应当会同林业、生态环境、住房和城乡建设、水利等部门根据城市山体的现状，
会同办理
-/
def check_01a0ac92ed24_10 : Rule := ⟨.joint, "市、县（市）自然资源和规划部门", "会同林业、生态环境、住房和城乡建设、水利等部门", "根据城市山体的现状"⟩
theorem rule_01a0ac92ed24_10 (e : Evidence) :
    review check_01a0ac92ed24_10 e = .complete ↔ fulfilled check_01a0ac92ed24_10 e :=
  complete_iff check_01a0ac92ed24_10 e
example : tests check_01a0ac92ed24_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第十八条（节选）　市、县（市、区）人民政府市容和环境卫生主管部门应当会同有关部门根据划定的区域组织实施便民市场或者便民摊点的具体设置和日常管理。
会同办理
-/
def check_b059d200837b_18 : Rule := ⟨.joint, "市、县（市、区）人民政府市容和环境卫生主管部门", "会同有关部门", "根据划定的区域组织实施便民市场或者便民摊点的具体设置和日常管理"⟩
theorem rule_b059d200837b_18 (e : Evidence) :
    review check_b059d200837b_18 e = .complete ↔ fulfilled check_b059d200837b_18 e :=
  complete_iff check_b059d200837b_18 e
example : tests check_b059d200837b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十二条（节选）　公共信息栏的管理人应当定期清理、维护。
周期办理
-/
def check_b059d200837b_22 : Rule := ⟨.period, "公共信息栏的管理人", "定期", "清理、维护"⟩
theorem rule_b059d200837b_22 (e : Evidence) :
    review check_b059d200837b_22 e = .complete ↔ fulfilled check_b059d200837b_22 e :=
  complete_iff check_b059d200837b_22 e
example : tests check_b059d200837b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第二十三条（节选）　城市照明管理部门应当及时修复出现故障或者残缺的道路照明设施。
及时办理
-/
def check_b059d200837b_23 : Rule := ⟨.time, "城市照明管理部门", "及时", "修复出现故障或者残缺的道路照明设施"⟩
theorem rule_b059d200837b_23 (e : Evidence) :
    review check_b059d200837b_23 e = .complete ↔ fulfilled check_b059d200837b_23 e :=
  complete_iff check_b059d200837b_23 e
example : tests check_b059d200837b_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三十四条（节选）　生活垃圾收集、运输单位发现投放管理责任人交运的生活垃圾不符合分类要求的，应当及时告知该责任人，
及时办理
-/
def check_b059d200837b_34 : Rule := ⟨.time, "生活垃圾收集、运输单位发现投放管理责任人交运的生活垃圾不符合分类要求的，", "及时", "告知该责任人"⟩
theorem rule_b059d200837b_34 (e : Evidence) :
    review check_b059d200837b_34 e = .complete ↔ fulfilled check_b059d200837b_34 e :=
  complete_iff check_b059d200837b_34 e
example : tests check_b059d200837b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第十六条（节选）　任何单位和个人发现御窑厂遗址保护范围和建设控制地带内的遗迹和出土文物，应当立即报告市文物行政部门或者御窑厂遗址保护管理机构，
立即办理
-/
def check_8e12f0863989_16 : Rule := ⟨.time, "任何单位和个人发现御窑厂遗址保护范围和建设控制地带内的遗迹和出土文物，", "立即", "报告市文物行政部门或者御窑厂遗址保护管理机构"⟩
theorem rule_8e12f0863989_16 (e : Evidence) :
    review check_8e12f0863989_16 e = .complete ↔ fulfilled check_8e12f0863989_16 e :=
  complete_iff check_8e12f0863989_16 e
example : tests check_8e12f0863989_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第七条（节选）　市、县（市、区）人民政府文化旅游主管部门应当会同自然资源和规划、陶瓷产业发展等部门组织编制陶瓷文化保护专项规划，
会同办理
-/
def check_1b8a3df69929_7 : Rule := ⟨.joint, "市、县（市、区）人民政府文化旅游主管部门", "会同自然资源和规划、陶瓷产业发展等部门", "组织编制陶瓷文化保护专项规划"⟩
theorem rule_1b8a3df69929_7 (e : Evidence) :
    review check_1b8a3df69929_7 e = .complete ↔ fulfilled check_1b8a3df69929_7 e :=
  complete_iff check_1b8a3df69929_7 e
example : tests check_1b8a3df69929_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十九条（节选）　列入名录的陶瓷文化资源濒临消失或者活态传承较为困难的，市、县（市、区）人民政府文化旅游主管部门应当会同有关主管部门制定专项抢救保护方案，
会同办理
-/
def check_1b8a3df69929_19 : Rule := ⟨.joint, "列入名录的陶瓷文化资源濒临消失或者活态传承较为困难的，市、县（市、区）人民政府文化旅游主管部门", "会同有关主管部门", "制定专项抢救保护方案"⟩
theorem rule_1b8a3df69929_19 (e : Evidence) :
    review check_1b8a3df69929_19 e = .complete ↔ fulfilled check_1b8a3df69929_19 e :=
  complete_iff check_1b8a3df69929_19 e
example : tests check_1b8a3df69929_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
