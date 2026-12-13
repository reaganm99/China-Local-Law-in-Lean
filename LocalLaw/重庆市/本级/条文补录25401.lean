import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第七条（节选）　对违反本条例的行为，任何单位和个人都有权劝阻
组织与个人的权利适用及行使
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_2ec2ddb23cfc_7 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "行使本项权利" else "未行使本项权利")
  else none
theorem rule_2ec2ddb23cfc_7 (holder : String) (a s x d : Bool) :
    (check_2ec2ddb23cfc_7 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_2ec2ddb23cfc_7
  split <;> simp_all
example : check_2ec2ddb23cfc_7 "单位" true true false true = some "行使本项权利" := by decide
example : check_2ec2ddb23cfc_7 "个人" true true false false = some "未行使本项权利" := by decide
example : check_2ec2ddb23cfc_7 "不属列明类别" true true false true = none := by decide
example : check_2ec2ddb23cfc_7 "个人" false true false true = none := by decide
example : check_2ec2ddb23cfc_7 "单位" true true true true = none := by decide

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第十二条（节选）　接受专门教育、专门矫治教育、社区矫正、被采取戒毒措施和刑满释放的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等的权利，任何单位和个人不得歧视
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_da9d7d22325c_12 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_da9d7d22325c_12 (holder : String) (a s x d : Bool) :
    (check_da9d7d22325c_12 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_da9d7d22325c_12
  split <;> simp_all
example : check_da9d7d22325c_12 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_da9d7d22325c_12 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_da9d7d22325c_12 "不属列明类别" true true false true = none := by decide
example : check_da9d7d22325c_12 "个人" false true false true = none := by decide
example : check_da9d7d22325c_12 "单位" true true true true = none := by decide

end LocalLaw.Supplement
