import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第四十条　住宅小区内共有设施设备竣工验收后，依法属于全体业主共有的变压器、二次供水等设施设备，经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意的，业主委员会应当与供电、供水等相关专业单位办理移交手续，相关专业单位应当依照有关规定接收，并承担维修、更新、养护责任。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_40bd46e35bce_40 := meets false
theorem rule_40bd46e35bce_40 (a v y : Count) (h : check_40bd46e35bce_40 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_40bd46e35bce_40 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_40bd46e35bce_40 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_40bd46e35bce_40 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_40bd46e35bce_40 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_40bd46e35bce_40 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文
第四十三条　物业服务用房出租的，应当采用公开招租的方式，经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意采用其他方式的除外。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_40bd46e35bce_43 := meets false
theorem rule_40bd46e35bce_43 (a v y : Count) (h : check_40bd46e35bce_43 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_40bd46e35bce_43 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_40bd46e35bce_43 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_40bd46e35bce_43 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_40bd46e35bce_43 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_40bd46e35bce_43 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
