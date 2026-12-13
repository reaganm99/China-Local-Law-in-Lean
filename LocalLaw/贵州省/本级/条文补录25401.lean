import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十一条（节选）　任何单位和个人不得在知道或者应当知道他人正在实施违反本条例第九条、第十条规定的行为时，为其提供证明、执照、印章、凭证等便利条件
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_a9fce0a19e17_11 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_a9fce0a19e17_11 (holder : String) (a s x d : Bool) :
    (check_a9fce0a19e17_11 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_a9fce0a19e17_11
  split <;> simp_all
example : check_a9fce0a19e17_11 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_a9fce0a19e17_11 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_a9fce0a19e17_11 "不属列明类别" true true false true = none := by decide
example : check_a9fce0a19e17_11 "个人" false true false true = none := by decide
example : check_a9fce0a19e17_11 "单位" true true true true = none := by decide

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第八条（节选）　单位和个人均有义务维护乡村清洁
组织与个人的义务适用及履行
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_11dd5901e280_8 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "已履行该义务" else "未履行该义务")
  else none
theorem rule_11dd5901e280_8 (holder : String) (a s x d : Bool) :
    (check_11dd5901e280_8 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_11dd5901e280_8
  split <;> simp_all
example : check_11dd5901e280_8 "单位" true true false true = some "已履行该义务" := by decide
example : check_11dd5901e280_8 "个人" true true false false = some "未履行该义务" := by decide
example : check_11dd5901e280_8 "不属列明类别" true true false true = none := by decide
example : check_11dd5901e280_8 "个人" false true false true = none := by decide
example : check_11dd5901e280_8 "单位" true true true true = none := by decide

end LocalLaw.Supplement
