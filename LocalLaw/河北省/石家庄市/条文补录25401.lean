import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第五十条（节选）　供热管网及其附属设施安全防护范围内，任何单位和个人不得
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_9320edbd03ef_50 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_9320edbd03ef_50 (holder : String) (a s x d : Bool) :
    (check_9320edbd03ef_50 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_9320edbd03ef_50
  split <;> simp_all
example : check_9320edbd03ef_50 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_9320edbd03ef_50 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_9320edbd03ef_50 "不属列明类别" true true false true = none := by decide
example : check_9320edbd03ef_50 "个人" false true false true = none := by decide
example : check_9320edbd03ef_50 "单位" true true true true = none := by decide

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第三十七条（节选）　任何单位和个人不得擅自引用园区水体
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_89b2e074d9b3_37 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_89b2e074d9b3_37 (holder : String) (a s x d : Bool) :
    (check_89b2e074d9b3_37 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_89b2e074d9b3_37
  split <;> simp_all
example : check_89b2e074d9b3_37 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_89b2e074d9b3_37 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_89b2e074d9b3_37 "不属列明类别" true true false true = none := by decide
example : check_89b2e074d9b3_37 "个人" false true false true = none := by decide
example : check_89b2e074d9b3_37 "单位" true true true true = none := by decide

end LocalLaw.Supplement
