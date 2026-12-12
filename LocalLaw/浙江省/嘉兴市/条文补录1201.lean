import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第二十六条（节选）　物业服务人应当每年三月底前在物业管理区域内显著位置公告上一年度物业服务合同的履行情况、由物业服务人负责实施的维修项目中物业专项维修资金的使用情况和业主共有部分的经营与收益情况，
逐年办理
-/
def check_1a4ffbbdf7ea_26 : Rule := ⟨.period, "物业服务人", "每年", "三月底前在物业管理区域内显著位置公告上一年度物业服务合同的履行情况、由物业服务人负责实施的维修项目中物业专项维修资金的使用情况和业主共有部分的经营与收益情况"⟩
theorem rule_1a4ffbbdf7ea_26 (e : Evidence) :
    review check_1a4ffbbdf7ea_26 e = .complete ↔ fulfilled check_1a4ffbbdf7ea_26 e :=
  complete_iff check_1a4ffbbdf7ea_26 e
example : tests check_1a4ffbbdf7ea_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉兴市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
原文节选
第九条（节选）　化工园区（集聚区）应当定期开展整体性安全风险评估。
周期办理
-/
def check_7077e3a24dc4_9 : Rule := ⟨.period, "化工园区（集聚区）", "定期", "开展整体性安全风险评估"⟩
theorem rule_7077e3a24dc4_9 (e : Evidence) :
    review check_7077e3a24dc4_9 e = .complete ↔ fulfilled check_7077e3a24dc4_9 e :=
  complete_iff check_7077e3a24dc4_9 e
example : tests check_7077e3a24dc4_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第四条（节选）　市、县（市）建设主管部门应当会同自然资源和规划部门编制绿地系统规划，
会同办理
-/
def check_410af4dcbffe_4 : Rule := ⟨.joint, "市、县（市）建设主管部门", "会同自然资源和规划部门", "编制绿地系统规划"⟩
theorem rule_410af4dcbffe_4 (e : Evidence) :
    review check_410af4dcbffe_4 e = .complete ↔ fulfilled check_410af4dcbffe_4 e :=
  complete_iff check_410af4dcbffe_4 e
example : tests check_410af4dcbffe_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第七条（节选）　县（市、区）人民政府应当向社会公布开展智能网联车辆道路测试与应用的项目、时段、路段或者区域，
社会公开
-/
def check_2a059e1b9798_7 : Rule := ⟨.publicNotice, "县（市、区）人民政府", "向社会", "公布开展智能网联车辆道路测试与应用的项目、时段、路段或者区域"⟩
theorem rule_2a059e1b9798_7 (e : Evidence) :
    review check_2a059e1b9798_7 e = .complete ↔ fulfilled check_2a059e1b9798_7 e :=
  complete_iff check_2a059e1b9798_7 e
example : tests check_2a059e1b9798_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第八条（节选）　开展智能网联车辆道路测试、应用活动的，测试与应用主体应当按照国家和省有关规定向市经济和信息化部门提交智能网联车辆安全性自我声明和相关证明材料，
依指定依据办理
-/
def check_2a059e1b9798_8 : Rule := ⟨.basis, "开展智能网联车辆道路测试、应用活动的，测试与应用主体", "按照国家和省有关规定", "向市经济和信息化部门提交智能网联车辆安全性自我声明和相关证明材料"⟩
theorem rule_2a059e1b9798_8 (e : Evidence) :
    review check_2a059e1b9798_8 e = .complete ↔ fulfilled check_2a059e1b9798_8 e :=
  complete_iff check_2a059e1b9798_8 e
example : tests check_2a059e1b9798_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第二十条（节选）　发生或者可能发生涉及国家安全、个人信息等数据泄露、损毁、丢失等情况时，智能网联车辆道路测试与应用主体应当立即采取补救措施，
立即办理
-/
def check_2a059e1b9798_20 : Rule := ⟨.time, "发生或者可能发生涉及国家安全、个人信息等数据泄露、损毁、丢失等情况时，智能网联车辆道路测试与应用主体", "立即", "采取补救措施"⟩
theorem rule_2a059e1b9798_20 (e : Evidence) :
    review check_2a059e1b9798_20 e = .complete ↔ fulfilled check_2a059e1b9798_20 e :=
  complete_iff check_2a059e1b9798_20 e
example : tests check_2a059e1b9798_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第九条（节选）　从事种植业的承包农户、专业大户、家庭农场、农民合作社、农业企业等农业经营主体应当及时收集、处置秸秆。
及时办理
-/
def check_29dd184984ab_9 : Rule := ⟨.time, "从事种植业的承包农户、专业大户、家庭农场、农民合作社、农业企业等农业经营主体", "及时", "收集、处置秸秆"⟩
theorem rule_29dd184984ab_9 (e : Evidence) :
    review check_29dd184984ab_9 e = .complete ↔ fulfilled check_29dd184984ab_9 e :=
  complete_iff check_29dd184984ab_9 e
example : tests check_29dd184984ab_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
