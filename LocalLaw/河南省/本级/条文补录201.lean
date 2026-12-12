import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第二十四条　业主大会履行下列职责：
（一）制定和修改业主公约或者管理规约、业主大会议事规则；
（二）制定和修改业主大会会议表决规则；
（三）选举、罢免或者更换业主委员会成员；
（四）确定物业管理方式，选聘和解聘物业服务企业；
（五）确定物业服务内容、标准以及物业服务收费方案；
听取和审查业主委员会工作报告、收支预算决算报告；
（七）使用物业专项维修资金；
（八）筹集物业专项维修资金；
（九）改建、重建建筑物及其附属设施；
（十）改变共有部分的用途或者利用共有部分从事经营活动；
（十一）决定业主大会、业主委员会工作经费的筹集、管理和使用，决定业主委员会成员补贴的来源、支付标准；
（十二）改变或者撤销业主委员会不适当的决定；
（十三）决定有关业主共有和共同管理权利的其他重大事项。
以上共同决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第八项至第十项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第八项至第十项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_f97e84ca3def_24 := meets
theorem rule_f97e84ca3def_24 (a v y : Count) (h : check_f97e84ca3def_24 true a v y = true) :
    check_f97e84ca3def_24 false a v y = true := weaker a v y h
example : check_f97e84ca3def_24 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_f97e84ca3def_24 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_f97e84ca3def_24 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_f97e84ca3def_24 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_f97e84ca3def_24 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_f97e84ca3def_24 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_f97e84ca3def_24 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第五十二条　物业服务收费应当遵循质价相符、公平公开、合理诚信的原则。物业服务企业不得向业主收取服务合同以外的任何未予标明的费用。物业服务收费应当保持相对稳定。确需调整的，物业服务企业应当与业主委员会协商，并经业主大会同意；没有成立业主大会的，需由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_f97e84ca3def_52 := meets false
theorem rule_f97e84ca3def_52 (a v y : Count) (h : check_f97e84ca3def_52 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_f97e84ca3def_52 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_f97e84ca3def_52 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_f97e84ca3def_52 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_f97e84ca3def_52 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_f97e84ca3def_52 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第六十六条　物业管理区域内划定车位、停放车辆，不得占用、堵塞、封闭疏散通道、公共出入口等，不得影响其他车辆和行人的正常通行。
利用物业管理区域内公共道路、场地划定车位停放车辆的，车位划定、分配方式、服务费、收益分配方式等，在业主大会成立前，需由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意；业主大会成立后，由业主大会按照法律、法规、管理规约等要求决定。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_f97e84ca3def_66 := meets false
theorem rule_f97e84ca3def_66 (a v y : Count) (h : check_f97e84ca3def_66 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_f97e84ca3def_66 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_f97e84ca3def_66 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_f97e84ca3def_66 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_f97e84ca3def_66 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_f97e84ca3def_66 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
