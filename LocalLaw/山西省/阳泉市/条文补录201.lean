import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第十三条　业主大会自行管理住宅专项维修资金的，应当建立资金管理规约，包括账目管理、资金使用、续筹方案及应急使用预案等内容，并接受物业所在地市、县（区）人民政府住房和城乡建设行政主管部门的指导和监督。
业主大会讨论通过资金管理规约，应当经住宅专项维修资金列支范围内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_28d1f0f418bf_13 := meets false
theorem rule_28d1f0f418bf_13 (a v y : Count) (h : check_28d1f0f418bf_13 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_28d1f0f418bf_13 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_28d1f0f418bf_13 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_28d1f0f418bf_13 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_28d1f0f418bf_13 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_28d1f0f418bf_13 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第十六条　住房和城乡建设行政主管部门在保证住宅专项维修资金正常使用的前提下，可以通过定期活期组合存款、购买一级市场新发行的国债等方式，实现住宅专项维修资金的保值增值。
业主大会使用自行管理的住宅专项维修资金购买国债的，应当经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_28d1f0f418bf_16 := meets false
theorem rule_28d1f0f418bf_16 (a v y : Count) (h : check_28d1f0f418bf_16 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_28d1f0f418bf_16 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_28d1f0f418bf_16 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_28d1f0f418bf_16 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_28d1f0f418bf_16 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_28d1f0f418bf_16 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第二十六条　住宅专项维修资金划转业主大会管理前，需要使用住宅专项维修资金的，按照以下程序办理：
（一）物业服务企业、相关业主根据维修和更新、改造项目提出使用建议；
（二）住宅专项维修资金列支范围内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，讨论通过使用建议；
（三）物业服务企业或者居（村）民委员会协助相关业主组织实施使用方案；
（四）物业服务企业或者居（村）民委员会协助相关业主持有关材料，向所在地市、县（区）人民政府住房和城乡建设行政主管部门申请列支；
（五）市、县（区）人民政府住房和城乡建设行政主管部门审核同意后，向专户管理银行发出划转住宅专项维修资金的通知；
（六）专户管理银行将所需住宅专项维修资金划转至维修单位。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_28d1f0f418bf_26 := meets false
theorem rule_28d1f0f418bf_26 (a v y : Count) (h : check_28d1f0f418bf_26 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_28d1f0f418bf_26 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_28d1f0f418bf_26 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_28d1f0f418bf_26 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_28d1f0f418bf_26 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_28d1f0f418bf_26 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文
第二十七条　住宅专项维修资金划转业主大会管理后，需要使用住宅专项维修资金的，按照以下程序办理：
（一）物业服务企业应当提出使用方案，使用方案包括拟维修和更新、改造的项目、工程费用预算、列支范围、组织实施方式、发生危及房屋安全等紧急情况以及其他需要临时使用住宅专项维修资金情况的处置办法等内容；
（二）住宅专项维修资金列支范围内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，讨论通过使用方案；
（三）物业服务企业组织实施使用方案；
（四）物业服务企业持有关材料向业主委员会提出列支住宅专项维修资金的申请；
（五）业主委员会依据使用方案审核同意，并报市、县（区）人民政府住房和城乡建设行政主管部门备案；
（六）业主委员会向专户管理银行发出划转住宅专项维修资金的通知；
（七）专户管理银行将所需住宅专项维修资金划转至维修单位。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_28d1f0f418bf_27 := meets false
theorem rule_28d1f0f418bf_27 (a v y : Count) (h : check_28d1f0f418bf_27 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_28d1f0f418bf_27 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_28d1f0f418bf_27 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_28d1f0f418bf_27 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_28d1f0f418bf_27 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_28d1f0f418bf_27 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文
第十五条　下列事项由业主大会决定：
（一）制定和修改管理规约、业主大会议事规则；
（二）选举业主委员会或者更换业主委员会成员；
（三）确定和调整物业服务方式、服务事项、服务费用标准；
（四）选聘和解聘物业服务人；
（五）使用建筑物及其附属设施的维修资金；
（六）筹集建筑物及其附属设施的维修资金；
（七）改建、重建建筑物及其附属设施；
（八）改变共有部分的用途或者利用共有部分从事经营活动；
（九）公共收益等共有资金的管理和使用；
（十）改变或者撤销业主委员会作出的与业主大会决定相抵触的决议；
（十一）有关共有和共同管理权利的其他重大事项。
前款规定的事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。其中，决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。其中，决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_464a96bedbd1_15 := meets
theorem rule_464a96bedbd1_15 (a v y : Count) (h : check_464a96bedbd1_15 true a v y = true) :
    check_464a96bedbd1_15 false a v y = true := weaker a v y h
example : check_464a96bedbd1_15 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_464a96bedbd1_15 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_464a96bedbd1_15 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_464a96bedbd1_15 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_464a96bedbd1_15 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_464a96bedbd1_15 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_464a96bedbd1_15 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
