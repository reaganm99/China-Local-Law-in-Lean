import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十二条（节选）　对《矿山安全法》第四十三条规定的违法行为，除责令停止生产、吊销采矿许可证和营业执照外，需要处以罚款的，数额为50000元至100000元。
矿山违法行为罚款区间
-/
-- 矿山违法行为罚款区间。是否符合所引第四十三条且需要罚款由外部核实，不判断其他措施。
def minePenalty_f641ea2e23fc_52 (articleFortyThree fineRequired : Bool) (yuan : Nat) : Bool :=
  articleFortyThree && fineRequired && decide (50000 ≤ yuan) && decide (yuan ≤ 100000)
theorem rule_f641ea2e23fc_52 : minePenalty_f641ea2e23fc_52 true true 50000 = true ∧ minePenalty_f641ea2e23fc_52 true true 49999 = false := by decide
example : minePenalty_f641ea2e23fc_52 true true 50000 = true := by decide
example : minePenalty_f641ea2e23fc_52 true true 100000 = true := by decide
example : minePenalty_f641ea2e23fc_52 true true 49999 = false := by decide
example : minePenalty_f641ea2e23fc_52 true true 100001 = false := by decide
example : minePenalty_f641ea2e23fc_52 true false 50000 = false := by decide

end LocalLaw.Supplement
