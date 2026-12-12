import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第十五条　物业管理区域内车位、车库不足，需要增设的，在不占用消防通道、城镇公共道路、城市园林绿地等市政设施以及公共配套设施的前提下，召开业主大会会议，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意，按照规定办理相关手续后，方可增设。
业主参与及四分之三同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_03e880ae9453_15 := meets true
theorem rule_03e880ae9453_15 (a v y : Count) (h : check_03e880ae9453_15 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout true a v y h
example : check_03e880ae9453_15 ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_03e880ae9453_15 ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_03e880ae9453_15 ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_03e880ae9453_15 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_03e880ae9453_15 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
