import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第二十三条（节选）　乡镇每届人民代表大会第一次会议通过的代表资格审查委员会，行使职权至本届人民代表大会任期届满为止。
补选、选区与表决期间
-/
-- 只核本条特定身份对应本届届满这一终点，不把补选或任职日作为新一届的起点。
def currentTermEnd_f76d631a3164_23 (applies : Bool) (currentExpiry givenEnd : Nat) : Bool :=
  applies && currentExpiry == givenEnd
theorem rule_f76d631a3164_23 : currentTermEnd_f76d631a3164_23 true 11 11 = true ∧ currentTermEnd_f76d631a3164_23 true 11 12 = false := by decide
example : currentTermEnd_f76d631a3164_23 true 11 11 = true := by decide
example : currentTermEnd_f76d631a3164_23 true 11 12 = false := by decide
example : currentTermEnd_f76d631a3164_23 false 11 11 = false := by decide

end LocalLaw.Supplement
