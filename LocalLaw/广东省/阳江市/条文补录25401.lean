import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第三十三条（节选）　单位和个人有权对不文明行为进行劝阻、投诉和举报，对不履行文明行为促进工作职责的情况予以投诉和举报
组织与个人的权利适用及行使
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_f9df0532b0de_33 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "行使本项权利" else "未行使本项权利")
  else none
theorem rule_f9df0532b0de_33 (holder : String) (a s x d : Bool) :
    (check_f9df0532b0de_33 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_f9df0532b0de_33
  split <;> simp_all
example : check_f9df0532b0de_33 "单位" true true false true = some "行使本项权利" := by decide
example : check_f9df0532b0de_33 "个人" true true false false = some "未行使本项权利" := by decide
example : check_f9df0532b0de_33 "不属列明类别" true true false true = none := by decide
example : check_f9df0532b0de_33 "个人" false true false true = none := by decide
example : check_f9df0532b0de_33 "单位" true true true true = none := by decide

end LocalLaw.Supplement
