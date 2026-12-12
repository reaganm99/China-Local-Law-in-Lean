import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文
第六条　既有住宅加装电梯以住宅单元为单位，业主有加装电梯意愿的，应当征询所在住宅单元其他业主的意愿。
加装电梯由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意后实施。
加装电梯需要占用业主专有部分的，应当征得该专有部分的业主同意。
居（村）民委员会、业主委员会、物业服务企业协助做好加装电梯意愿征询和表决有关工作。
业主参与及四分之三同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_d9457914818a_6 := meets true
theorem rule_d9457914818a_6 (a v y : Count) (h : check_d9457914818a_6 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout true a v y h
example : check_d9457914818a_6 ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_d9457914818a_6 ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_d9457914818a_6 ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_d9457914818a_6 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_d9457914818a_6 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
