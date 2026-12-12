import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文
第十八条　业主大会会议可以采用集体讨论的形式，也可以采用书面征求意见的形式，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。业主委托其他业主代理参加业主大会会议的，应当出具书面委托书，载明委托事项、权限和期限。
业主大会决定本条例第十七条第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定本条例第十七条规定的其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
在业主身份确认的前提下，可以采用短信、微信和电子邮件等信息化技术手段改进业主大会表决方式。
市（地）、县（市）物业行政主管部门应当在物业管理信息平台中设定业主议事功能，供业主、业主委员会或者物业管理委员会、业主大会免费使用，并提供指导。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。业主委托其他业主代理参加业主大会会议的，应当出具书面委托书，载明委托事项、权限和期限。业主大会决定本条例第十七条第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定本条例第十七条规定的其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_e2ed5c52b1e0_18 := meets
theorem rule_e2ed5c52b1e0_18 (a v y : Count) (h : check_e2ed5c52b1e0_18 true a v y = true) :
    check_e2ed5c52b1e0_18 false a v y = true := weaker a v y h
example : check_e2ed5c52b1e0_18 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_e2ed5c52b1e0_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_e2ed5c52b1e0_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_e2ed5c52b1e0_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_e2ed5c52b1e0_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_e2ed5c52b1e0_18 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_e2ed5c52b1e0_18 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
