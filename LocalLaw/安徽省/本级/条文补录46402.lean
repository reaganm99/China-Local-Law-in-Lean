import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第十三条（节选）　典当业经营者应当将视频监控录像资料留存两个月以上，前款规定的其他特种行业经营者应当将视频监控录像资料留存一个月以上。
特种行业录像留存期限分档
-/
-- 限前款已列明的经营者，真为典当业，假为前款所列其他特种行业。按已留存的完整月数比较，不决定具体起算日期。
def retentionMonths_87282fd196db_13 (pawnshop : Bool) (monthsKept : Nat) : Bool :=
  decide ((if pawnshop then 2 else 1) ≤ monthsKept)
theorem rule_87282fd196db_13 : retentionMonths_87282fd196db_13 true 2 = true ∧ retentionMonths_87282fd196db_13 true 1 = false := by decide
example : retentionMonths_87282fd196db_13 true 2 = true := by decide
example : retentionMonths_87282fd196db_13 false 1 = true := by decide
example : retentionMonths_87282fd196db_13 true 3 = true := by decide
example : retentionMonths_87282fd196db_13 true 1 = false := by decide
example : retentionMonths_87282fd196db_13 false 0 = false := by decide

end LocalLaw.Supplement
