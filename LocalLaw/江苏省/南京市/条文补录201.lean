import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第六十三条　住宅专项维修资金的使用，应当遵循安全可靠、方便快捷、公开透明、受益人和负担人相一致的原则。
需要动用住宅专项维修资金的，业主委员会、物业管理委员会、业主、物业服务企业、居（村）民委员会应当提出维修实施方案，组织征询业主意见，由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意后，由物业管理行政主管部门划转核准的资金。仅涉及部分共用部位的，可提交涉及共用部位的业主依法共同决定使用。
超过一定额度的维修资金使用项目，应当采取招标投标、审价、监理等方式，保障资金安全。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_0d36b2fd5de1_63 := meets false
theorem rule_0d36b2fd5de1_63 (a v y : Count) (h : check_0d36b2fd5de1_63 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_0d36b2fd5de1_63 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_0d36b2fd5de1_63 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_0d36b2fd5de1_63 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_0d36b2fd5de1_63 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_0d36b2fd5de1_63 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文
第六十四条　住宅专项维修资金的增值收益，除去业主房屋分户滚存资金（利息）和必要管理费用外，剩余部分纳入相应物业管理区域住宅专项维修资金统筹分账。符合下列情形的可以优先使用：
（一）受益人为全体业主的维修项目；
（二）无法界定受益人的维修项目；
（三）物业管理区域内房屋共用部位和共用设施设备无法正常使用的项目。
由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，可以授权业主委员会将住宅专项维修资金统筹分账在规定的额度内，统筹用于物业管理区域内房屋共用部位和共用设施设备的维修、更新和改造。
住宅专项维修资金统筹分账的使用额度，应当在管理规约中明确。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_0d36b2fd5de1_64 := meets false
theorem rule_0d36b2fd5de1_64 (a v y : Count) (h : check_0d36b2fd5de1_64 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_0d36b2fd5de1_64 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_0d36b2fd5de1_64 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_0d36b2fd5de1_64 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_0d36b2fd5de1_64 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_0d36b2fd5de1_64 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
