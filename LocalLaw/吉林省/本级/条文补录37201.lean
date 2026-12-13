import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十六条（节选）　在禁渔期禁止一切捕捞活动，人工养殖的除外。
禁渔期捕捞的一般禁止与例外
-/
-- 只判定本条一般禁止是否覆盖该活动，排除人工养殖不等于获得其他许可。
def closedSeason_bed2be018281_16 (inSeason fishing artificialCulture : Bool) : Bool :=
  inSeason && fishing && !artificialCulture
theorem rule_bed2be018281_16 : closedSeason_bed2be018281_16 true true false = true ∧ closedSeason_bed2be018281_16 true true true = false := by decide
example : closedSeason_bed2be018281_16 true true false = true := by decide
example : closedSeason_bed2be018281_16 true true true = false := by decide
example : closedSeason_bed2be018281_16 false true false = false := by decide
example : closedSeason_bed2be018281_16 true false false = false := by decide

end LocalLaw.Supplement
