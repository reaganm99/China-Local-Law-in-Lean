import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三十五条（节选）　任何单位和个人不得侵占、哄抢、私分、截留、破坏广播电视设施
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_a6fb4b4326b4_35 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_a6fb4b4326b4_35 (holder : String) (a s x d : Bool) :
    (check_a6fb4b4326b4_35 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_a6fb4b4326b4_35
  split <;> simp_all
example : check_a6fb4b4326b4_35 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_a6fb4b4326b4_35 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_a6fb4b4326b4_35 "不属列明类别" true true false true = none := by decide
example : check_a6fb4b4326b4_35 "个人" false true false true = none := by decide
example : check_a6fb4b4326b4_35 "单位" true true true true = none := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十六条（节选）　任何单位和个人不得改装、制造国家明令禁止使用和以欺骗消费者为目的的计量器具
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_e8ba5ef856ed_26 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_e8ba5ef856ed_26 (holder : String) (a s x d : Bool) :
    (check_e8ba5ef856ed_26 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_e8ba5ef856ed_26
  split <;> simp_all
example : check_e8ba5ef856ed_26 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_e8ba5ef856ed_26 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_e8ba5ef856ed_26 "不属列明类别" true true false true = none := by decide
example : check_e8ba5ef856ed_26 "个人" false true false true = none := by decide
example : check_e8ba5ef856ed_26 "单位" true true true true = none := by decide

end LocalLaw.Supplement
