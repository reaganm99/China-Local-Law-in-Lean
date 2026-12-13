import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第十一条（节选）　除依照法定职权外，任何单位和个人不得
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_c5560bdb8e23_11 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_c5560bdb8e23_11 (holder : String) (a s x d : Bool) :
    (check_c5560bdb8e23_11 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_c5560bdb8e23_11
  split <;> simp_all
example : check_c5560bdb8e23_11 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_c5560bdb8e23_11 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_c5560bdb8e23_11 "不属列明类别" true true false true = none := by decide
example : check_c5560bdb8e23_11 "个人" false true false true = none := by decide
example : check_c5560bdb8e23_11 "单位" true true true true = none := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十六条（节选）　铁路、交通、民航、邮政及其他从事运输的单位或个人必须
组织与个人的义务适用及履行
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_1dfc8830a085_16 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "已履行该义务" else "未履行该义务")
  else none
theorem rule_1dfc8830a085_16 (holder : String) (a s x d : Bool) :
    (check_1dfc8830a085_16 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_1dfc8830a085_16
  split <;> simp_all
example : check_1dfc8830a085_16 "单位" true true false true = some "已履行该义务" := by decide
example : check_1dfc8830a085_16 "个人" true true false false = some "未履行该义务" := by decide
example : check_1dfc8830a085_16 "不属列明类别" true true false true = none := by decide
example : check_1dfc8830a085_16 "个人" false true false true = none := by decide
example : check_1dfc8830a085_16 "单位" true true true true = none := by decide

end LocalLaw.Supplement
