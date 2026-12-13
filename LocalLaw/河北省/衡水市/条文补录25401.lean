import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第二十一条（节选）　任何单位和个人不得生产、销售、使用国家规定禁止使用的急性剧毒灭鼠药品和不符合产品安全质量标准的杀虫药品、器械
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_2373aea15ba2_21 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_2373aea15ba2_21 (holder : String) (a s x d : Bool) :
    (check_2373aea15ba2_21 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_2373aea15ba2_21
  split <;> simp_all
example : check_2373aea15ba2_21 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_2373aea15ba2_21 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_2373aea15ba2_21 "不属列明类别" true true false true = none := by decide
example : check_2373aea15ba2_21 "个人" false true false true = none := by decide
example : check_2373aea15ba2_21 "单位" true true true true = none := by decide

end LocalLaw.Supplement
