import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第十九条　业主共同决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定本条例第十八条第五项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定本条例第十八条规定的其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主人数，按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算。
业主委托代理人参加业主大会会议的，应当出具书面委托书，载明委托事项、委托权限及期限。
业主决定共同事项时，可以选择采用现场投票、书面意见、电子投票等形式进行表决。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。决定本条例第十八条第五项至第八项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定本条例第十八条规定的其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_704841aea4cf_19 := meets
theorem rule_704841aea4cf_19 (a v y : Count) (h : check_704841aea4cf_19 true a v y = true) :
    check_704841aea4cf_19 false a v y = true := weaker a v y h
example : check_704841aea4cf_19 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_704841aea4cf_19 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_704841aea4cf_19 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_704841aea4cf_19 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_704841aea4cf_19 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_704841aea4cf_19 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_704841aea4cf_19 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
