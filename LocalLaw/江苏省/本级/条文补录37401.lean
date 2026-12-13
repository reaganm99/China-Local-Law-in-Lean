import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第四十九条（节选）　期间以时、日、月、年计算，期间开始的时或者日不计算在内。期间届满的最后一日为法定节假日的，以法定节假日后的第一日为期间届满的日期。期间不包括在途时间。期间从行政决定公布或者送达之日起计算，但行政决定载明起算时间的除外。
行政决定规定起算时刻的例外
-/
-- 仅核起算依据。公布或送达的适用日期先核定，与载明的特殊起算时间按同一时间轴比较。计期间规则另核。
def decisionStart_9058c6e11002_49 (explicitTime : Bool) (specified applicableNotice selected : Nat) : Bool :=
  selected == (if explicitTime then specified else applicableNotice)
theorem rule_9058c6e11002_49 : decisionStart_9058c6e11002_49 true 8 3 8 = true ∧ decisionStart_9058c6e11002_49 true 8 3 3 = false := by decide
example : decisionStart_9058c6e11002_49 true 8 3 8 = true := by decide
example : decisionStart_9058c6e11002_49 false 8 3 3 = true := by decide
example : decisionStart_9058c6e11002_49 true 8 3 3 = false := by decide
example : decisionStart_9058c6e11002_49 false 8 3 8 = false := by decide

end LocalLaw.Supplement
