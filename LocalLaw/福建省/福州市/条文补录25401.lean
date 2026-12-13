import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十二条（节选）　除福州市人民政府批准的温泉水厂外，其他任何单位和个人不得以任何形式经营温泉
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_dd06532b5e90_12 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_dd06532b5e90_12 (holder : String) (a s x d : Bool) :
    (check_dd06532b5e90_12 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_dd06532b5e90_12
  split <;> simp_all
example : check_dd06532b5e90_12 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_dd06532b5e90_12 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_dd06532b5e90_12 "不属列明类别" true true false true = none := by decide
example : check_dd06532b5e90_12 "个人" false true false true = none := by decide
example : check_dd06532b5e90_12 "单位" true true true true = none := by decide

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十三条（节选）　开采取用温泉的单位和个人，必须
组织与个人的义务适用及履行
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_dd06532b5e90_23 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "已履行该义务" else "未履行该义务")
  else none
theorem rule_dd06532b5e90_23 (holder : String) (a s x d : Bool) :
    (check_dd06532b5e90_23 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_dd06532b5e90_23
  split <;> simp_all
example : check_dd06532b5e90_23 "单位" true true false true = some "已履行该义务" := by decide
example : check_dd06532b5e90_23 "个人" true true false false = some "未履行该义务" := by decide
example : check_dd06532b5e90_23 "不属列明类别" true true false true = none := by decide
example : check_dd06532b5e90_23 "个人" false true false true = none := by decide
example : check_dd06532b5e90_23 "单位" true true true true = none := by decide

end LocalLaw.Supplement
