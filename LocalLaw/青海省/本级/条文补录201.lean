import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文
第二十六条　业主大会讨论决定下列事项：
（一）制定和修改业主大会议事规则、业主委员会议事规则、管理规约；
（二）选举业主委员会或者更换业主委员会成员；
（三）选定物业服务内容、标准以及物业服务收费方案；
（四）选聘和解聘物业服务企业；
（五）使用专项维修资金；
（六）筹集专项维修资金；
（七）改建和重建建筑物及其附属设施；
（八）改变共有部分的用途或者利用共有部分从事经营活动；
（九）法律、法规或者管理规约确定应由业主共同决定的其他事项。
业主大会讨论决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_e5747f0801cf_26 := meets
theorem rule_e5747f0801cf_26 (a v y : Count) (h : check_e5747f0801cf_26 true a v y = true) :
    check_e5747f0801cf_26 false a v y = true := weaker a v y h
example : check_e5747f0801cf_26 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_e5747f0801cf_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_e5747f0801cf_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_e5747f0801cf_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_e5747f0801cf_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_e5747f0801cf_26 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_e5747f0801cf_26 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
