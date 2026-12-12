import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第九条　已划定的物业管理区域不得擅自变更。确需变更的，应当由相关物业管理区域专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，由物业所在地县（市、区）人民政府物业管理行政主管部门会同街道办事处或乡镇人民政府重新核定。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_f6cb45b649f8_9 := meets false
theorem rule_f6cb45b649f8_9 (a v y : Count) (h : check_f6cb45b649f8_9 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_f6cb45b649f8_9 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_f6cb45b649f8_9 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_f6cb45b649f8_9 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_f6cb45b649f8_9 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_f6cb45b649f8_9 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第四十条　物业服务费可以采取包干制或者酬金制等方式收取，具体标准和方式由物业服务合同约定；实行政府指导价的，应当在指导价范围内确定。
物业服务企业应当公示物业服务合同约定的收费项目、收费标准、收费依据、收费方式。物业服务企业不得向业主收取任何未经合同约定并经公示的费用。
物业服务合同期内，物业服务企业不得擅自提高物业服务收费标准。如需提高的，物业服务企业应当按幢公示拟调价方案、调价理由、成本变动情况等相关资料，与业主委员会协商，并经业主大会同意；没有成立业主大会的，应当由相关物业管理区域专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，并签订变更协议。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_f6cb45b649f8_40 := meets false
theorem rule_f6cb45b649f8_40 (a v y : Count) (h : check_f6cb45b649f8_40 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_f6cb45b649f8_40 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_f6cb45b649f8_40 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_f6cb45b649f8_40 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_f6cb45b649f8_40 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_f6cb45b649f8_40 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文
第五十四条　在保证专项维修资金正常使用的前提下，可以将专项维修资金用于购买国债。
利用专项维修资金购买国债，应当在银行间债券市场或者商业银行柜台市场购买一级市场新发行的国债。
利用业主交存的专项维修资金购买国债，应当由相关物业管理区域专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
利用专项维修资金购买国债的增值收益应当转入专项维修资金。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_f6cb45b649f8_54 := meets false
theorem rule_f6cb45b649f8_54 (a v y : Count) (h : check_f6cb45b649f8_54 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_f6cb45b649f8_54 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_f6cb45b649f8_54 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_f6cb45b649f8_54 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_f6cb45b649f8_54 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_f6cb45b649f8_54 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
