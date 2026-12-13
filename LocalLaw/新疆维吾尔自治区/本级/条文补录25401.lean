import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第六十四条（节选）　发生火灾的单位或者个人有义务保护火灾现场，如实提供火灾情况，协助消防救援机构进行火灾调查
组织与个人的义务适用及履行
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_a2e0db76f97d_64 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "已履行该义务" else "未履行该义务")
  else none
theorem rule_a2e0db76f97d_64 (holder : String) (a s x d : Bool) :
    (check_a2e0db76f97d_64 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_a2e0db76f97d_64
  split <;> simp_all
example : check_a2e0db76f97d_64 "单位" true true false true = some "已履行该义务" := by decide
example : check_a2e0db76f97d_64 "个人" true true false false = some "未履行该义务" := by decide
example : check_a2e0db76f97d_64 "不属列明类别" true true false true = none := by decide
example : check_a2e0db76f97d_64 "个人" false true false true = none := by decide
example : check_a2e0db76f97d_64 "单位" true true true true = none := by decide

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第五条（节选）　开发区内的任何单位和个人，必须
组织与个人的义务适用及履行
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_a07bc7351f03_5 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "已履行该义务" else "未履行该义务")
  else none
theorem rule_a07bc7351f03_5 (holder : String) (a s x d : Bool) :
    (check_a07bc7351f03_5 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_a07bc7351f03_5
  split <;> simp_all
example : check_a07bc7351f03_5 "单位" true true false true = some "已履行该义务" := by decide
example : check_a07bc7351f03_5 "个人" true true false false = some "未履行该义务" := by decide
example : check_a07bc7351f03_5 "不属列明类别" true true false true = none := by decide
example : check_a07bc7351f03_5 "个人" false true false true = none := by decide
example : check_a07bc7351f03_5 "单位" true true true true = none := by decide

end LocalLaw.Supplement
