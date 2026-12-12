import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第四十一条　使用建筑物及其附属设施的维修资金，应当符合下列程序：
（一）物业服务人、业主委员会或者业主根据维修和更新、改造项目提出使用建议；
（二）使用方案应当经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意；
（三）使用方案表决通过后，由物业服务人组织实施，并按照国家和省市有关规定向住房和城乡建设主管部门申请列支。
建筑物及其附属设施的维修资金的使用情况应当及时在物业服务区域内显著位置公示，接受业主监督。
发生危及房屋使用安全、电梯停运等紧急情况，需要立即使用建筑物及其附属设施的维修资金进行维修、更新和改造的，可以按照国家和省市有关应急使用程序办理。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_7c74d41aef51_41 := meets false
theorem rule_7c74d41aef51_41 (a v y : Count) (h : check_7c74d41aef51_41 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_7c74d41aef51_41 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_7c74d41aef51_41 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_7c74d41aef51_41 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_7c74d41aef51_41 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_7c74d41aef51_41 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
