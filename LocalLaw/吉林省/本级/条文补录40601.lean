import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二十五条（节选）　本条例自公布之日起施行。
公布即施行的起算边界
-/
-- 公布即施行的起算边界。以经核对的公布日和待判断日连续日序为输入，不据此判定当前效力。
def onPublication_a52e78b2d8da_25 (publicationDay evaluationDay : Nat) : Bool :=
  decide (publicationDay ≤ evaluationDay)
theorem rule_a52e78b2d8da_25 : onPublication_a52e78b2d8da_25 100 100 = true ∧ onPublication_a52e78b2d8da_25 100 99 = false := by decide
example : onPublication_a52e78b2d8da_25 100 100 = true := by decide
example : onPublication_a52e78b2d8da_25 100 101 = true := by decide
example : onPublication_a52e78b2d8da_25 100 99 = false := by decide

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第三十四条（节选）　本条例自公布之日起施行。
公布即施行的起算边界
-/
-- 公布即施行的起算边界。以经核对的公布日和待判断日连续日序为输入，不据此判定当前效力。
def onPublication_97747815740f_34 (publicationDay evaluationDay : Nat) : Bool :=
  decide (publicationDay ≤ evaluationDay)
theorem rule_97747815740f_34 : onPublication_97747815740f_34 100 100 = true ∧ onPublication_97747815740f_34 100 99 = false := by decide
example : onPublication_97747815740f_34 100 100 = true := by decide
example : onPublication_97747815740f_34 100 101 = true := by decide
example : onPublication_97747815740f_34 100 99 = false := by decide

end LocalLaw.Supplement
