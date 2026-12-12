import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二十一条　一个物业管理区域成立一个业主大会。业主大会由物业管理区域内全体业主组成，应当代表和维护全体业主在物业管理活动中的合法权益。
只有一个业主的、或者业主人数较少且经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，决定不成立业主大会的，由业主共同履行业主大会、业主委员会职责。
业主因故不能参加业主大会会议的，可以依法书面委托代理人参加。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_e18d872fbe8c_21 := meets false
theorem rule_e18d872fbe8c_21 (a v y : Count) (h : check_e18d872fbe8c_21 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_e18d872fbe8c_21 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_e18d872fbe8c_21 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_e18d872fbe8c_21 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_e18d872fbe8c_21 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_e18d872fbe8c_21 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二十二条　下列事项由业主共同决定:
（一）制定和修改业主大会议事规则及管理规约；
（二）选举业主委员会或者更换业主委员会成员；
（三）确定或者调整物业服务方式、服务内容、服务标准和服务价格；
（四）选聘和解聘物业服务人；
（五）使用建筑物及其附属设施的维修资金；
（六）筹集建筑物及其附属设施的维修资金；
（七）改建、重建建筑物及其附属设施；
（八）改变共有部分的用途或者利用共有部分从事经营活动；
（九）有关共有和共同管理权利的其他重大事项。
业主共同决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_e18d872fbe8c_22 := meets
theorem rule_e18d872fbe8c_22 (a v y : Count) (h : check_e18d872fbe8c_22 true a v y = true) :
    check_e18d872fbe8c_22 false a v y = true := weaker a v y h
example : check_e18d872fbe8c_22 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_e18d872fbe8c_22 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_e18d872fbe8c_22 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_e18d872fbe8c_22 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_e18d872fbe8c_22 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_e18d872fbe8c_22 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_e18d872fbe8c_22 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
