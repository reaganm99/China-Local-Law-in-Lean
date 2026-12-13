import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第九条（节选）　实验动物生产环境设施应当符合不同等级实验动物标准要求。
分项核对（标准适用）
-/
-- 仅译首句规定的环境设施未满足所属等级适用标准的情形，等级和标准符合性由外部判定，不涉及技术操作。
def appliesTo_2128ffcf33db_9 (coveredFacility applicableStandardMet : Bool) : Bool :=
  coveredFacility && !applicableStandardMet
theorem rule_2128ffcf33db_9 (coveredFacility applicableStandardMet : Bool) :
    appliesTo_2128ffcf33db_9 coveredFacility applicableStandardMet = true ↔ coveredFacility = true ∧ applicableStandardMet = false := by
  simp [appliesTo_2128ffcf33db_9]
example : appliesTo_2128ffcf33db_9 true false = true := by decide
example : appliesTo_2128ffcf33db_9 true true = false := by decide
example : appliesTo_2128ffcf33db_9 false true = false := by decide
example : appliesTo_2128ffcf33db_9 false false = false := by decide

end LocalLaw.Supplement
