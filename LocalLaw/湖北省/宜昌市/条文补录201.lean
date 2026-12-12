import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第十四条　业主大会会议讨论决定下列事项：
（一）制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；
（二）选举业主委员会，更换业主委员会委员、候补委员或者撤销业主委员会委员职务；
（三）选聘、续聘和解聘物业服务人或者决定自行管理物业；
（四）审议业主委员会提交的物业服务合同草案，确定或者调整物业服务方式、内容、标准和价格；
（五）管理、使用住宅专项维修资金；
（六）筹集住宅专项维修资金；
（七）改建、重建建筑物及其附属设施；
（八）利用业主共有部分从事经营活动或者改变业主共有部分的用途；
（九）改变或者撤销业主委员会作出的决定；
（十）法律、法规规定的其他事项。
业主大会决定前款事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主大会会议可以采用集体讨论、书面征求意见和电子投票等形式，其表决方式应当如实反映业主意愿。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定前款第六项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定前款其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_e2d60c21cc54_14 := meets
theorem rule_e2d60c21cc54_14 (a v y : Count) (h : check_e2d60c21cc54_14 true a v y = true) :
    check_e2d60c21cc54_14 false a v y = true := weaker a v y h
example : check_e2d60c21cc54_14 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_e2d60c21cc54_14 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_e2d60c21cc54_14 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_e2d60c21cc54_14 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_e2d60c21cc54_14 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_e2d60c21cc54_14 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_e2d60c21cc54_14 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第四十九条　支持业主为既有住宅增设电梯，改善居住条件。
经本单元专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意，可以申请为既有住宅增设电梯。
县级以上人民政府应当简化审批程序、制定扶持政策，为既有住宅增设电梯提供便利。
业主参与及四分之三同意 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意」
-/
def check_e2d60c21cc54_49 := meets true
theorem rule_e2d60c21cc54_49 (a v y : Count) (h : check_e2d60c21cc54_49 a v y = true) :
    2 * a.people ≤ 3 * v.people ∧ 2 * a.area ≤ 3 * v.area :=
  minimum_turnout true a v y h
example : check_e2d60c21cc54_49 ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_e2d60c21cc54_49 ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_e2d60c21cc54_49 ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_e2d60c21cc54_49 ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_e2d60c21cc54_49 ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
