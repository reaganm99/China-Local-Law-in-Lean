import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第二十六条　业主大会会议应当有物业管理区域内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定第二十五条第七项至第九项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定第二十五条其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。业主因故不能参加业主大会会议的，可以书面委托代理人参加业主大会会议。
业主大会会议可以采用集体讨论、书面征求意见的形式，也可以采用信息化方式。专有部分面积、业主人数以及表决效力的认定，依照《辽宁省物业管理条例》有关规定执行。
市人民政府应当逐步推进业主决策电子投票系统的建设。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定第二十五条第七项至第九项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定第二十五条其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_588eaf6617b7_26 := meets
theorem rule_588eaf6617b7_26 (a v y : Count) (h : check_588eaf6617b7_26 true a v y = true) :
    check_588eaf6617b7_26 false a v y = true := weaker a v y h
example : check_588eaf6617b7_26 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_588eaf6617b7_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_588eaf6617b7_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_588eaf6617b7_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_588eaf6617b7_26 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_588eaf6617b7_26 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_588eaf6617b7_26 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第四十七条　物业服务人不得在物业服务合同履行期限内擅自调整物业服务收费标准。确需调整的，应当在物业管理区域内按幢公示拟调价方案、拟调价理由、成本变动情况等相关资料，由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意后，与建设单位或者业主委员会签订补充协议。
物业服务人违反规定或者物业服务合同约定，擅自扩大收费范围、提高收费标准、重复收费的，业主有权拒绝。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_588eaf6617b7_47 := meets false
theorem rule_588eaf6617b7_47 (a v y : Count) (h : check_588eaf6617b7_47 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_588eaf6617b7_47 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_588eaf6617b7_47 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_588eaf6617b7_47 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_588eaf6617b7_47 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_588eaf6617b7_47 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文
第五十四条　物业管理区域内占用业主共有道路、场地划定车位停放车辆的，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。建设单位或者物业服务人不得销售或者变相销售。
物业管理区域内行驶、停放车辆等行为，应当遵守相关规定或者管理规约，不得占用消防通道或者影响其他车辆及行人正常通行。
业主参与及四分之三同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_588eaf6617b7_54 := meets true
theorem rule_588eaf6617b7_54 (a v y : Count) (h : check_588eaf6617b7_54 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout true a v y h
example : check_588eaf6617b7_54 ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_588eaf6617b7_54 ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_588eaf6617b7_54 ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_588eaf6617b7_54 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_588eaf6617b7_54 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
