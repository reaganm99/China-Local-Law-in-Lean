import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第三十四条（节选）　少数民族人员参加就业文化考试、报考技工学校的照顾二十分；参加招聘干部文化考试的照顾十分。
少数民族人员考试照顾分值
-/
-- 少数民族人员考试照顾分值。真指招聘干部文化考试，假限就业文化考试或报考技工学校。
def examAdjustment_07f843d22685_34 (minority cadreRecruitment : Bool) (points : Nat) : Bool :=
  minority && points == (if cadreRecruitment then 10 else 20)
theorem rule_07f843d22685_34 : examAdjustment_07f843d22685_34 true true 10 = true ∧ examAdjustment_07f843d22685_34 true true 20 = false := by decide
example : examAdjustment_07f843d22685_34 true true 10 = true := by decide
example : examAdjustment_07f843d22685_34 true false 20 = true := by decide
example : examAdjustment_07f843d22685_34 true true 20 = false := by decide
example : examAdjustment_07f843d22685_34 true false 10 = false := by decide
example : examAdjustment_07f843d22685_34 false true 10 = false := by decide

end LocalLaw.Supplement
