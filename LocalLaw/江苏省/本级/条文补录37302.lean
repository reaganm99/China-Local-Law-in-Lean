import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百六十五条（节选）　本条例所称的“五日”“十日”均指工作日。
工作日期限用语
-/
-- 给定期限词与是否按工作日计算，核对两项术语的口径。未列明项不作扩大推断。
def workingDays_9058c6e11002_165 (countsBusinessDays : Bool) (item : String) : Bool :=
  countsBusinessDays && (["五日", "十日"] : List String).contains item
theorem rule_9058c6e11002_165 : workingDays_9058c6e11002_165 true "五日" = true ∧ workingDays_9058c6e11002_165 false "五日" = false := by decide
example : workingDays_9058c6e11002_165 true "五日" = true := by decide
example : workingDays_9058c6e11002_165 true "十日" = true := by decide
example : workingDays_9058c6e11002_165 false "五日" = false := by decide
example : workingDays_9058c6e11002_165 true "未列项目" = false := by decide

end LocalLaw.Supplement
