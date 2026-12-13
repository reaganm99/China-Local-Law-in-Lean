import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第十八条（节选）　对侮辱、殴打、虐待、残害妇女等侵犯人身权利的行为，任何单位和个人均有权举报
组织与个人的权利适用及行使
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_41c4ef9adeeb_18 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "行使本项权利" else "未行使本项权利")
  else none
theorem rule_41c4ef9adeeb_18 (holder : String) (a s x d : Bool) :
    (check_41c4ef9adeeb_18 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_41c4ef9adeeb_18
  split <;> simp_all
example : check_41c4ef9adeeb_18 "单位" true true false true = some "行使本项权利" := by decide
example : check_41c4ef9adeeb_18 "个人" true true false false = some "未行使本项权利" := by decide
example : check_41c4ef9adeeb_18 "不属列明类别" true true false true = none := by decide
example : check_41c4ef9adeeb_18 "个人" false true false true = none := by decide
example : check_41c4ef9adeeb_18 "单位" true true true true = none := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十六条（节选）　任何单位和个人不得改装、制造国家明令禁止使用和以欺骗消费者为目的的计量器具
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_f7b27afeea21_16 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_f7b27afeea21_16 (holder : String) (a s x d : Bool) :
    (check_f7b27afeea21_16 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_f7b27afeea21_16
  split <;> simp_all
example : check_f7b27afeea21_16 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_f7b27afeea21_16 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_f7b27afeea21_16 "不属列明类别" true true false true = none := by decide
example : check_f7b27afeea21_16 "个人" false true false true = none := by decide
example : check_f7b27afeea21_16 "单位" true true true true = none := by decide

end LocalLaw.Supplement
