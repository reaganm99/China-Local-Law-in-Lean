import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第二十八条（节选）　省、省辖市、县（市）每四年举办一届综合性体育运动会。
综合性运动会举办周期
-/
-- 综合性运动会举办周期。只判断本条省、省辖市、县市级综合运动会的相邻届次间隔。
def sportsCycle_4568346432a9_28 (listedLevel generalGames : Bool) (years : Nat) : Bool :=
  listedLevel && generalGames && years == 4
theorem rule_4568346432a9_28 : sportsCycle_4568346432a9_28 true true 4 = true ∧ sportsCycle_4568346432a9_28 true true 3 = false := by decide
example : sportsCycle_4568346432a9_28 true true 4 = true := by decide
example : sportsCycle_4568346432a9_28 true true 3 = false := by decide
example : sportsCycle_4568346432a9_28 true true 5 = false := by decide
example : sportsCycle_4568346432a9_28 false true 4 = false := by decide

end LocalLaw.Supplement
