import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第二十六条（节选）　新建、改建、扩建入河排污口，应当按照有关规定报有管辖权的生态环境行政部门批准。
依指定依据办理
-/
def check_48c4a5102875_26 : Rule := ⟨.basis, "新建、改建、扩建入河排污口，", "按照有关规定", "报有管辖权的生态环境行政部门批准"⟩
theorem rule_48c4a5102875_26 (e : Evidence) :
    review check_48c4a5102875_26 e = .complete ↔ fulfilled check_48c4a5102875_26 e :=
  complete_iff check_48c4a5102875_26 e
example : tests check_48c4a5102875_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第七条（节选）　市、县（区）自然资源规划行政主管部门应当会同城市绿化行政主管部门编制城市绿地系统规划，
会同办理
-/
def check_977cd93c1be2_7 : Rule := ⟨.joint, "市、县（区）自然资源规划行政主管部门", "会同城市绿化行政主管部门", "编制城市绿地系统规划"⟩
theorem rule_977cd93c1be2_7 (e : Evidence) :
    review check_977cd93c1be2_7 e = .complete ↔ fulfilled check_977cd93c1be2_7 e :=
  complete_iff check_977cd93c1be2_7 e
example : tests check_977cd93c1be2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十二条（节选）　自然资源规划行政主管部门组织工程建设项目规划方案审查时，应当会同城市绿化行政主管部门对工程建设项目的绿化规划方案进行审查，
会同办理
-/
def check_977cd93c1be2_12 : Rule := ⟨.joint, "自然资源规划行政主管部门组织工程建设项目规划方案审查时，", "会同城市绿化行政主管部门", "对工程建设项目的绿化规划方案进行审查"⟩
theorem rule_977cd93c1be2_12 (e : Evidence) :
    review check_977cd93c1be2_12 e = .complete ↔ fulfilled check_977cd93c1be2_12 e :=
  complete_iff check_977cd93c1be2_12 e
example : tests check_977cd93c1be2_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沧市网络餐饮服务食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7bd8ce237c6
原文节选
第八条（节选）　第三方平台提供者发现入网餐饮服务提供者存在食品安全违法行为的，应当及时制止并立即报告所在地县（区）市场监督管理部门，
及时办理
-/
def check_15836e2851bd_8 : Rule := ⟨.time, "第三方平台提供者发现入网餐饮服务提供者存在食品安全违法行为的，", "及时", "制止并立即报告所在地县（区）市场监督管理部门"⟩
theorem rule_15836e2851bd_8 (e : Evidence) :
    review check_15836e2851bd_8 e = .complete ↔ fulfilled check_15836e2851bd_8 e :=
  complete_iff check_15836e2851bd_8 e
example : tests check_15836e2851bd_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第二十三条（节选）　市、县（区）人民政府应当定期组织生态环境、水行政、卫生健康等部门，
周期办理
-/
def check_4911e91e39dc_23 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "组织生态环境、水行政、卫生健康等部门"⟩
theorem rule_4911e91e39dc_23 (e : Evidence) :
    review check_4911e91e39dc_23 e = .complete ↔ fulfilled check_4911e91e39dc_23 e :=
  complete_iff check_4911e91e39dc_23 e
example : tests check_4911e91e39dc_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
