import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十一条（节选）　以在建工程设定抵押权的，其担保的债务以该房地产项目已完工部分的价值为限，但应扣除依法已预售部分和已设定抵押部分的价值。
在建工程抵押债务限额
-/
-- 在建工程抵押债务限额。各项为同一货币单位，限预售与已有抵押无重复且合计不超完工部分价值的情形。
def securedDebt_f9c337ff9d6b_31 (completed presold priorMortgaged debt : Nat) : Bool :=
  decide (debt + presold + priorMortgaged ≤ completed)
theorem rule_f9c337ff9d6b_31 : securedDebt_f9c337ff9d6b_31 100 20 10 70 = true ∧ securedDebt_f9c337ff9d6b_31 100 20 10 71 = false := by decide
example : securedDebt_f9c337ff9d6b_31 100 20 10 70 = true := by decide
example : securedDebt_f9c337ff9d6b_31 100 0 0 100 = true := by decide
example : securedDebt_f9c337ff9d6b_31 100 20 10 71 = false := by decide
example : securedDebt_f9c337ff9d6b_31 100 0 0 101 = false := by decide

end LocalLaw.Supplement
