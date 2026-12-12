import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第二十条　业主大会会议可以采用集体讨论的形式，也可以采用书面征求意见的形式；但应当有物业管理区域内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。
业主大会会议决定事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意；其中，决定筹集建筑物及其附属设施的专项维修资金，改建、重建建筑物及其附属设施，或者改变共有部分的用途、利用共有部分从事经营活动的，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
业主可以委托代理人参加业主大会会议。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。业主大会会议决定事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意；其中，决定筹集建筑物及其附属设施的专项维修资金，改建、重建建筑物及其附属设施，或者改变共有部分的用途、利用共有部分从事经营活动的，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_d020bc3e5b24_20 := meets
theorem rule_d020bc3e5b24_20 (a v y : Count) (h : check_d020bc3e5b24_20 true a v y = true) :
    check_d020bc3e5b24_20 false a v y = true := weaker a v y h
example : check_d020bc3e5b24_20 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_d020bc3e5b24_20 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_d020bc3e5b24_20 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_d020bc3e5b24_20 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_d020bc3e5b24_20 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_d020bc3e5b24_20 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_d020bc3e5b24_20 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
