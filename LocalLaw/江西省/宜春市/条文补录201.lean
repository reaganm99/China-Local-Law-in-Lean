import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第二十七条　业主大会依照法律、法规的规定召开，决定以下事项：
（一）制定和修改业主大会议事规则；
（二）制定和修改管理规约；
（三）选举业主委员会或者更换业主委员会成员；
（四）选聘和解聘物业服务企业或者其他物业管理人；
（五）使用建筑物及其附属设施的维修资金；
（六）筹集建筑物及其附属设施的维修资金；
（七）改建、重建建筑物及其附属设施；
（八）改变共有部分的用途、利用共有部分从事经营活动以及所得收益的分配和使用；
（九）调整物业服务项目、服务费标准；
（十）有关共有和共同管理权利的其他重大事项。
业主大会决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主大会不得授权、委托业主委员会、物业管理委员会等其他主体决定第一款规定的事项。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_a7d2d527fada_27 := meets
theorem rule_a7d2d527fada_27 (a v y : Count) (h : check_a7d2d527fada_27 true a v y = true) :
    check_a7d2d527fada_27 false a v y = true := weaker a v y h
example : check_a7d2d527fada_27 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_a7d2d527fada_27 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_a7d2d527fada_27 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_a7d2d527fada_27 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_a7d2d527fada_27 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_a7d2d527fada_27 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_a7d2d527fada_27 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
