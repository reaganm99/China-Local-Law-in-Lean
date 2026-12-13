import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第二十一条（节选）　农业农村主管部门任命的兽医应当检查待宰畜禽健康状况，回收进入畜禽定点屠宰厂（点）待宰畜禽附有的动物检疫证明，并将有关信息上传至动物检疫管理信息化系统。回收的动物检疫证明保存期限不得少于十二个月。
回收证明的最低保存期
-/
-- 回收证明的最低保存期。只译动物检疫证明回收后保存满十二个月这一项，月份按已届满的完整月计。
def recordRetention_66b50374a6d6_21 (recoveredCertificate : Bool) (monthsKept : Nat) : Bool :=
  recoveredCertificate && decide (12 ≤ monthsKept)
theorem rule_66b50374a6d6_21 : recordRetention_66b50374a6d6_21 true 12 = true ∧ recordRetention_66b50374a6d6_21 true 11 = false := by decide
example : recordRetention_66b50374a6d6_21 true 12 = true := by decide
example : recordRetention_66b50374a6d6_21 true 13 = true := by decide
example : recordRetention_66b50374a6d6_21 true 11 = false := by decide
example : recordRetention_66b50374a6d6_21 false 20 = false := by decide

end LocalLaw.Supplement
