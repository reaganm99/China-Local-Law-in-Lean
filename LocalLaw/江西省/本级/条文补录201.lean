import LocalLaw.Owners

/- 仅计算人数与专有部分面积两项比例。输入依次为全体、参与者、同意者的 ⟨人数, 面积⟩。
参与量以全体为分母，同意量以参与者为分母。面积须先按同一精度换成整数。
适用事项、业主资格、面积核定、票的效力、程序及例外均由外部核实。
同时列出两种同意门槛时，参数 true 选用四分之三以上，false 选用过半数。
下列结果仅涉及所选门槛，未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Owners

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第十六条　业主大会会议可以采用集体讨论的形式，也可以采用书面征求意见的形式。业主共同决定事项，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。
业主大会会议采用书面征求意见形式的，应当将征求意见书送交每一位业主；无法送达的，应当在物业管理区域内公告。
业主大会决定本条例第十五条第七项至第九项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定本条例第十五条规定的其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主参与及分类表决 · 「专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决。业主大会会议采用书面征求意见形式的，应当将征求意见书送交每一位业主；无法送达的，应当在物业管理区域内公告。业主大会决定本条例第十五条第七项至第九项规定的事项，应当经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。决定本条例第十五条规定的其他事项，应当经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意」
-/
def check_6f620ce6e5e2_16 := meets
theorem rule_6f620ce6e5e2_16 (a v y : Count) (h : check_6f620ce6e5e2_16 true a v y = true) :
    check_6f620ce6e5e2_16 false a v y = true := weaker a v y h
example : check_6f620ce6e5e2_16 false ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = true := by decide
example : check_6f620ce6e5e2_16 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,41⟩ = false := by decide
example : check_6f620ce6e5e2_16 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,60⟩ = true := by decide
example : check_6f620ce6e5e2_16 true ⟨12,120⟩ ⟨8,80⟩ ⟨5,60⟩ = false := by decide
example : check_6f620ce6e5e2_16 true ⟨12,120⟩ ⟨8,80⟩ ⟨6,59⟩ = false := by decide
example : check_6f620ce6e5e2_16 true ⟨12,120⟩ ⟨7,80⟩ ⟨7,80⟩ = false := by decide
example : check_6f620ce6e5e2_16 true ⟨12,120⟩ ⟨8,79⟩ ⟨8,79⟩ = false := by decide

end LocalLaw.Supplement
