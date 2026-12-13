import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第六条（节选）　任何单位和个人不得将依法必须进行招标的项目化整为零或者以其他任何方式规避招标
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_db8c38cd5f79_6 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_db8c38cd5f79_6 (holder : String) (a s x d : Bool) :
    (check_db8c38cd5f79_6 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_db8c38cd5f79_6
  split <;> simp_all
example : check_db8c38cd5f79_6 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_db8c38cd5f79_6 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_db8c38cd5f79_6 "不属列明类别" true true false true = none := by decide
example : check_db8c38cd5f79_6 "个人" false true false true = none := by decide
example : check_db8c38cd5f79_6 "单位" true true true true = none := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第四十九条（节选）　除国家规定的注册登记外，任何单位和个人不得以限制潜在投标人下载资格预审文件或者招标文件为目的，在招标投标活动中设置注册登记、投标报名等前置条件
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_db8c38cd5f79_49 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_db8c38cd5f79_49 (holder : String) (a s x d : Bool) :
    (check_db8c38cd5f79_49 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_db8c38cd5f79_49
  split <;> simp_all
example : check_db8c38cd5f79_49 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_db8c38cd5f79_49 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_db8c38cd5f79_49 "不属列明类别" true true false true = none := by decide
example : check_db8c38cd5f79_49 "个人" false true false true = none := by decide
example : check_db8c38cd5f79_49 "单位" true true true true = none := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十九条（节选）　除法律另有规定外，任何组织或者个人不得检查、扣留邮件、汇款
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_16f0dc247c9c_29 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "组织" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_16f0dc247c9c_29 (holder : String) (a s x d : Bool) :
    (check_16f0dc247c9c_29 holder a s x d).isSome = true ↔
    (holder = "组织" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_16f0dc247c9c_29
  split <;> simp_all
example : check_16f0dc247c9c_29 "组织" true true false true = some "命中本项禁止行为" := by decide
example : check_16f0dc247c9c_29 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_16f0dc247c9c_29 "不属列明类别" true true false true = none := by decide
example : check_16f0dc247c9c_29 "个人" false true false true = none := by decide
example : check_16f0dc247c9c_29 "组织" true true true true = none := by decide

end LocalLaw.Supplement
