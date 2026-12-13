import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十条（节选）　犬只的狂犬病强制免疫费用由养犬人承担。
明示费用与负担人
-/
-- 只核本项费用的负担人。两个编号表示同一犬只的养犬人及被计费人，不涉及医疗操作。
def feePayer_e46247ea50f9_10 (coveredFee : Bool) (keeper billed : Nat) : Bool :=
  coveredFee && keeper == billed
theorem rule_e46247ea50f9_10 : feePayer_e46247ea50f9_10 true 3 3 = true ∧ feePayer_e46247ea50f9_10 true 3 2 = false := by decide
example : feePayer_e46247ea50f9_10 true 3 3 = true := by decide
example : feePayer_e46247ea50f9_10 true 3 2 = false := by decide
example : feePayer_e46247ea50f9_10 false 3 3 = false := by decide

end LocalLaw.Supplement
