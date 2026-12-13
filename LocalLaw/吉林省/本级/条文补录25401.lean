import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十九条（节选）　从事性病诊治业务的单位和个人，必须
组织与个人的义务适用及履行
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_6af593f55ae3_19 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "已履行该义务" else "未履行该义务")
  else none
theorem rule_6af593f55ae3_19 (holder : String) (a s x d : Bool) :
    (check_6af593f55ae3_19 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_6af593f55ae3_19
  split <;> simp_all
example : check_6af593f55ae3_19 "单位" true true false true = some "已履行该义务" := by decide
example : check_6af593f55ae3_19 "个人" true true false false = some "未履行该义务" := by decide
example : check_6af593f55ae3_19 "不属列明类别" true true false true = none := by decide
example : check_6af593f55ae3_19 "个人" false true false true = none := by decide
example : check_6af593f55ae3_19 "单位" true true true true = none := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十九条（节选）　任何单位和个人有权举报统计中弄虚作假等违法行为
组织与个人的权利适用及行使
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_b0296096f321_39 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "行使本项权利" else "未行使本项权利")
  else none
theorem rule_b0296096f321_39 (holder : String) (a s x d : Bool) :
    (check_b0296096f321_39 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_b0296096f321_39
  split <;> simp_all
example : check_b0296096f321_39 "单位" true true false true = some "行使本项权利" := by decide
example : check_b0296096f321_39 "个人" true true false false = some "未行使本项权利" := by decide
example : check_b0296096f321_39 "不属列明类别" true true false true = none := by decide
example : check_b0296096f321_39 "个人" false true false true = none := by decide
example : check_b0296096f321_39 "单位" true true true true = none := by decide

end LocalLaw.Supplement
