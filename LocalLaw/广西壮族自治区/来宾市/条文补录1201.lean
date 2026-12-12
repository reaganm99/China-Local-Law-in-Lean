import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第十五条（节选）　公共文化体育设施应当按照国家、自治区的有关规定向公众开放，
依指定依据办理
-/
def check_95eacf9f6f5d_15 : Rule := ⟨.basis, "公共文化体育设施", "按照国家、自治区的有关规定", "向公众开放"⟩
theorem rule_95eacf9f6f5d_15 (e : Evidence) :
    review check_95eacf9f6f5d_15 e = .complete ↔ fulfilled check_95eacf9f6f5d_15 e :=
  complete_iff check_95eacf9f6f5d_15 e
example : tests check_95eacf9f6f5d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第十四条（节选）　农贸市场实行星级管理制度，市人民政府商务主管部门应当会同市场监督管理、城市管理等有关部门制定星级农贸市场创建标准和考核评估奖励制度，
会同办理
-/
def check_114f15131365_14 : Rule := ⟨.joint, "农贸市场实行星级管理制度，市人民政府商务主管部门", "会同市场监督管理、城市管理等有关部门", "制定星级农贸市场创建标准和考核评估奖励制度"⟩
theorem rule_114f15131365_14 (e : Evidence) :
    review check_114f15131365_14 e = .complete ↔ fulfilled check_114f15131365_14 e :=
  complete_iff check_114f15131365_14 e
example : tests check_114f15131365_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十六条（节选）　有关单位和个人在北之江流域内进行水资源开发利用、废水和污水排放、旅游以及河道管理范围内项目建设等可能对水功能区有影响的涉水活动，应当按照有关规定进行专项评价或者论证。
依指定依据办理
-/
def check_657404751534_16 : Rule := ⟨.basis, "有关单位和个人在北之江流域内进行水资源开发利用、废水和污水排放、旅游以及河道管理范围内项目建设等可能对水功能区有影响的涉水活动，", "按照有关规定", "进行专项评价或者论证"⟩
theorem rule_657404751534_16 (e : Evidence) :
    review check_657404751534_16 e = .complete ↔ fulfilled check_657404751534_16 e :=
  complete_iff check_657404751534_16 e
example : tests check_657404751534_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第四十条（节选）　对存在安全、污染隐患或者无法正常发挥效能的水项目，应当及时督促有关单位或者个人进行维修，
及时办理
-/
def check_657404751534_40 : Rule := ⟨.time, "对存在安全、污染隐患或者无法正常发挥效能的水项目，", "及时", "督促有关单位或者个人进行维修"⟩
theorem rule_657404751534_40 (e : Evidence) :
    review check_657404751534_40 e = .complete ↔ fulfilled check_657404751534_40 e :=
  complete_iff check_657404751534_40 e
example : tests check_657404751534_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第二十一条（节选）　莫土司衙署保护范围和建设控制地带内原有的建筑物、构筑物，危害衙署文物安全或者破坏衙署建筑群历史风貌的，应当及时报自治区人民政府调查处理。
及时办理
-/
def check_d6eb366b492e_21 : Rule := ⟨.time, "莫土司衙署保护范围和建设控制地带内原有的建筑物、构筑物，危害衙署文物安全或者破坏衙署建筑群历史风貌的，", "及时", "报自治区人民政府调查处理"⟩
theorem rule_d6eb366b492e_21 (e : Evidence) :
    review check_d6eb366b492e_21 e = .complete ↔ fulfilled check_d6eb366b492e_21 e :=
  complete_iff check_d6eb366b492e_21 e
example : tests check_d6eb366b492e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
