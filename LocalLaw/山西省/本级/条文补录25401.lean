import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第二十条（节选）　经营动物的单位和个人不得
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_3a8f10ad27ae_20 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_3a8f10ad27ae_20 (holder : String) (a s x d : Bool) :
    (check_3a8f10ad27ae_20 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_3a8f10ad27ae_20
  split <;> simp_all
example : check_3a8f10ad27ae_20 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_3a8f10ad27ae_20 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_3a8f10ad27ae_20 "不属列明类别" true true false true = none := by decide
example : check_3a8f10ad27ae_20 "个人" false true false true = none := by decide
example : check_3a8f10ad27ae_20 "单位" true true true true = none := by decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第十七条（节选）　从事废弃电子产品、报废机动车、废电池、废轮胎、废塑料等再生利用的单位和个人，不得采用国家明令淘汰或者禁止使用的技术、工艺
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_a3f3f8843a0e_17 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_a3f3f8843a0e_17 (holder : String) (a s x d : Bool) :
    (check_a3f3f8843a0e_17 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_a3f3f8843a0e_17
  split <;> simp_all
example : check_a3f3f8843a0e_17 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_a3f3f8843a0e_17 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_a3f3f8843a0e_17 "不属列明类别" true true false true = none := by decide
example : check_a3f3f8843a0e_17 "个人" false true false true = none := by decide
example : check_a3f3f8843a0e_17 "单位" true true true true = none := by decide

end LocalLaw.Supplement
