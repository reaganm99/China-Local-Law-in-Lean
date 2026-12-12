import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第十条　尚未划分或者需要调整物业管理区域的，区房屋行政管理部门应当会同乡、镇人民政府或者街道办事处，按照第八条的规定，结合当地居民委员会、村民委员会的布局划分物业管理区域。调整物业管理区域的，还应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
物业管理区域调整后，区房屋行政管理部门应当在相关物业管理区域内公告。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_8951bc663b8b_10 := meets false
theorem rule_8951bc663b8b_10 (a v y : Count) (h : check_8951bc663b8b_10 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_8951bc663b8b_10 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_8951bc663b8b_10 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_8951bc663b8b_10 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_8951bc663b8b_10 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_8951bc663b8b_10 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第十八条　业主大会会议可以采用集体讨论形式，也可以采用书面征求意见的形式。业主大会会议应当由物业管理区域内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。
业主大会作出决定，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。业主大会决定筹集建筑物及其附属设施的专项维修资金，改建、重建建筑物及其附属设施，或者改变共有部分的用途、利用共有部分从事经营活动的，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
业主可以委托代理人参加业主大会会议，代理人应当持业主书面委托书并依据委托人对所议事项的意见进行投票表决。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。业主大会作出决定，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。业主大会决定筹集建筑物及其附属设施的专项维修资金，改建、重建建筑物及其附属设施，或者改变共有部分的用途、利用共有部分从事经营活动的，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_8951bc663b8b_18 := meets
theorem rule_8951bc663b8b_18 (a v y : Count) (h : check_8951bc663b8b_18 true a v y = true) :
    check_8951bc663b8b_18 false a v y = true := weaker a v y h
example : check_8951bc663b8b_18 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_8951bc663b8b_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_8951bc663b8b_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_8951bc663b8b_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_8951bc663b8b_18 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_8951bc663b8b_18 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_8951bc663b8b_18 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第五十三条　经物业管理区域内专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意，业主可以自行管理物业，并对下列事项作出决定：
（一）自行管理的执行机构以及负责人；
（二）自行管理的内容、标准、费用和期限；
（三）聘请专业机构的方案；
（四）其他有关自行管理的内容。
电梯、消防、技防等涉及人身、财产安全以及其他有特定要求的设施设备管理，应当委托专业机构进行维修和养护。
业主大会聘请单位或者自然人提供保洁、保安、绿化养护、设施设备保养等服务的，应当与其签订服务合同；聘请自然人的，被聘用人员可以根据约定自行购买意外伤害等保险，费用由业主大会承担。
业主自行管理物业需要开具收费票据的，业主委员会可以持房管机构的证明材料，向物业所在地的税务部门申请领取。
业主大会可以委托具有资质的中介机构对管理费用、专项维修资金、公共收益等进行财务管理，根据委托财务管理合同开通专项维修资金账户，并应当向业主每季度公布一次自行管理账目。
业主参与及过半同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_8951bc663b8b_53 := meets false
theorem rule_8951bc663b8b_53 (a v y : Count) (h : check_8951bc663b8b_53 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout false a v y h
example : check_8951bc663b8b_53 ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_8951bc663b8b_53 ⟨12,120⟩ ⟨8,80⟩ ⟨4,41⟩ = false := by decide
example : check_8951bc663b8b_53 ⟨12,120⟩ ⟨8,80⟩ ⟨5,40⟩ = false := by decide
example : check_8951bc663b8b_53 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_8951bc663b8b_53 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第六十九条　物业部分共用部分的维修、更新和改造，应当由部分共用的业主决定，由部分共用部分专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，其中，涉及筹集专项维修资金或者改建、重建建筑物及其附属设施的，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意；其他决定事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
前款决定不得与业主大会对全体共用部分作出的决定相抵触；对上述决定，业主委员会应当执行。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，其中，涉及筹集专项维修资金或者改建、重建建筑物及其附属设施的，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意；其他决定事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_8951bc663b8b_69 := meets
theorem rule_8951bc663b8b_69 (a v y : Count) (h : check_8951bc663b8b_69 true a v y = true) :
    check_8951bc663b8b_69 false a v y = true := weaker a v y h
example : check_8951bc663b8b_69 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_8951bc663b8b_69 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_8951bc663b8b_69 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_8951bc663b8b_69 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_8951bc663b8b_69 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_8951bc663b8b_69 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_8951bc663b8b_69 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
