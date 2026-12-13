import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十四条（节选）　乡、民族乡、镇人民代表大会代表任期从每届人民代表大会举行第一次会议开始，到下一届人民代表大会举行第一次会议为止。补选代表的任期，从其代表资格被确认开始，到下一届人民代表大会举行第一次会议为止。
补选、选区与表决期间
-/
-- 比较本届首次会议、补选资格确认、下届首次会议与拟定的两个任期端点。
def delegateTerm_4e7888ee4e7a_24 (replacement : Bool) (first confirmed nextFirst proposedStart proposedEnd : Nat) : Bool :=
  (if replacement then confirmed else first) == proposedStart && nextFirst == proposedEnd
theorem rule_4e7888ee4e7a_24 : delegateTerm_4e7888ee4e7a_24 true 1 6 12 6 12 = true ∧ delegateTerm_4e7888ee4e7a_24 true 1 6 12 1 12 = false := by decide
example : delegateTerm_4e7888ee4e7a_24 true 1 6 12 6 12 = true := by decide
example : delegateTerm_4e7888ee4e7a_24 false 1 6 12 1 12 = true := by decide
example : delegateTerm_4e7888ee4e7a_24 true 1 6 12 1 12 = false := by decide
example : delegateTerm_4e7888ee4e7a_24 false 1 6 12 1 11 = false := by decide

end LocalLaw.Supplement
