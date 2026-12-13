import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第十四条（节选）　基干民兵、预备役部队人员离开户籍所在地超过三十天的，应当将本人的通信联系方式告知所属基层人民武装部或者预备役连，在接到召回通知后必须按时归队。
离开户籍所在地须告知联系方式的期限分支
-/
-- 离开户籍所在地须告知联系方式的期限分支。按离开天数核对，超过三十天才触发，告知对象及召回义务另计。
def contactNoticeDuty_3c2745aeaba3_14 (coreMilitia reserveUnitPersonnel : Bool) (daysAway : Nat) : Bool :=
  (coreMilitia || reserveUnitPersonnel) && decide (30 < daysAway)
theorem rule_3c2745aeaba3_14 : contactNoticeDuty_3c2745aeaba3_14 true false 31 = true ∧ contactNoticeDuty_3c2745aeaba3_14 true false 30 = false := by decide
example : contactNoticeDuty_3c2745aeaba3_14 true false 31 = true := by decide
example : contactNoticeDuty_3c2745aeaba3_14 false true 31 = true := by decide
example : contactNoticeDuty_3c2745aeaba3_14 true false 30 = false := by decide
example : contactNoticeDuty_3c2745aeaba3_14 false true 29 = false := by decide
example : contactNoticeDuty_3c2745aeaba3_14 false false 40 = false := by decide

end LocalLaw.Supplement
