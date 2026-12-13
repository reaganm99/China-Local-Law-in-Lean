import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第七条（节选）　专门委员会设主任委员一人，副主任委员三至五人，委员若干人。
专门委员会正副主任委员人数
-/
-- 专门委员会正副主任委员人数。不对普通委员数量作额外限制。
def committeeHeads_0637f9d1bc83_7 (chairs deputies : Nat) : Bool :=
  chairs == 1 && decide (3 ≤ deputies) && decide (deputies ≤ 5)
theorem rule_0637f9d1bc83_7 : committeeHeads_0637f9d1bc83_7 1 3 = true ∧ committeeHeads_0637f9d1bc83_7 0 3 = false := by decide
example : committeeHeads_0637f9d1bc83_7 1 3 = true := by decide
example : committeeHeads_0637f9d1bc83_7 1 5 = true := by decide
example : committeeHeads_0637f9d1bc83_7 0 3 = false := by decide
example : committeeHeads_0637f9d1bc83_7 2 4 = false := by decide
example : committeeHeads_0637f9d1bc83_7 1 2 = false := by decide
example : committeeHeads_0637f9d1bc83_7 1 6 = false := by decide

end LocalLaw.Supplement
