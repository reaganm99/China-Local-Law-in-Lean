import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第十二条　下列事项由业主共同决定：
（一）制定和修改业主大会议事规则；
（二）制定和修改管理规约；
（三）选举、更换业主委员会成员；
（四）选聘、解聘物业服务人；
（五）使用建筑物及其附属设施的维修资金；
（六）筹集建筑物及其附属设施的维修资金；
（七）改建、重建建筑物及其附属设施；
（八）改变共有部分的用途或者利用共有部分从事经营活动；
（九）有关共有和共同管理权利的其他重大事项。
业主共同决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
召开业主大会会议，可以采取集体讨论的形式，也可以采用信息技术征求意见的方式。
业主可以委托代理人参加业主大会会议。
召开业主大会会议，应当于会议召开十五日前予以公告，同时告知居（村）民委员会。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_a9ee6ca36ba4_12 := meets
theorem rule_a9ee6ca36ba4_12 (a v y : Count) (h : check_a9ee6ca36ba4_12 true a v y = true) :
    check_a9ee6ca36ba4_12 false a v y = true := weaker a v y h
example : check_a9ee6ca36ba4_12 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_a9ee6ca36ba4_12 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_a9ee6ca36ba4_12 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_a9ee6ca36ba4_12 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_a9ee6ca36ba4_12 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_a9ee6ca36ba4_12 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_a9ee6ca36ba4_12 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
