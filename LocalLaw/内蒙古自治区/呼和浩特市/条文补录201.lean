import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文
第四十七条　支持城镇老旧小区既有多层住宅加装电梯。既有多层住宅加装电梯应当坚持业主自愿、社区引导、公平合理、充分协商、保障安全、依法监管的原则。
既有多层住宅加装电梯应当征求所在单元全体业主意见。业主就加装电梯不能达成一致意见的，可以按照有关法律法规的规定进行表决。经本单元建筑物专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意，方可实施加装电梯。
业主参与及四分之三同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_09efb66b2d87_47 := meets true
theorem rule_09efb66b2d87_47 (a v y : Count) (h : check_09efb66b2d87_47 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout true a v y h
example : check_09efb66b2d87_47 ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_09efb66b2d87_47 ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_09efb66b2d87_47 ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_09efb66b2d87_47 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_09efb66b2d87_47 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
