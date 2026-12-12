import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第十七条　业主委员会应当对工作经费及其所管理的公共收益的收支情况建立财务管理制度，妥善保管收支原始凭证以及相关会计资料，至少每半年公布一次工作经费、公共收益的使用情况。
由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，或者存在管理规约、业主大会议事规则约定的其他情形，业主大会或者业主委员会应当委托专业机构对业主大会、业主委员会工作经费、公共收益等进行审计。
业主委员会拒绝按照前款规定进行审计的，街道办事处（镇人民政府）可以督促审计。
审计结果应当向全体业主公示，审计费用可以在公共收益中列支。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_0ff0fc08b1af_17 := meets false
theorem rule_0ff0fc08b1af_17 (a v y : Count) (h : check_0ff0fc08b1af_17 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_0ff0fc08b1af_17 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_0ff0fc08b1af_17 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_0ff0fc08b1af_17 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_0ff0fc08b1af_17 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_0ff0fc08b1af_17 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
