import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第六条（节选）　除国家依法征用和合法的产权交易外,任何组织和个人不得截留、挪用、平调、私分农村集体资产
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_1673aa77b109_6 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "组织" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_1673aa77b109_6 (holder : String) (a s x d : Bool) :
    (check_1673aa77b109_6 holder a s x d).isSome = true ↔
    (holder = "组织" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_1673aa77b109_6
  split <;> simp_all
example : check_1673aa77b109_6 "组织" true true false true = some "命中本项禁止行为" := by decide
example : check_1673aa77b109_6 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_1673aa77b109_6 "不属列明类别" true true false true = none := by decide
example : check_1673aa77b109_6 "个人" false true false true = none := by decide
example : check_1673aa77b109_6 "组织" true true true true = none := by decide

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第十二条（节选）　前款规定的森林防火设施、设备，任何单位和个人不得破坏或者非法占用
组织与个人的行为限制及命中
-/
-- 主体前提和行为分别按本条完整分句确认。
def check_2dab0be2905e_12 (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "单位" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "命中本项禁止行为" else "未见本项禁止行为")
  else none
theorem rule_2dab0be2905e_12 (holder : String) (a s x d : Bool) :
    (check_2dab0be2905e_12 holder a s x d).isSome = true ↔
    (holder = "单位" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_2dab0be2905e_12
  split <;> simp_all
example : check_2dab0be2905e_12 "单位" true true false true = some "命中本项禁止行为" := by decide
example : check_2dab0be2905e_12 "个人" true true false false = some "未见本项禁止行为" := by decide
example : check_2dab0be2905e_12 "不属列明类别" true true false true = none := by decide
example : check_2dab0be2905e_12 "个人" false true false true = none := by decide
example : check_2dab0be2905e_12 "单位" true true true true = none := by decide

end LocalLaw.Supplement
