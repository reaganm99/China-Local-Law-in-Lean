import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八十四条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_ebc060a6c84f_84 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_ebc060a6c84f_84 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_ebc060a6c84f_84 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_ebc060a6c84f_84]
example : bound_ebc060a6c84f_84 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_ebc060a6c84f_84 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_ebc060a6c84f_84 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_ebc060a6c84f_84 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十九条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_cec54cbf2876_79 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_cec54cbf2876_79 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_cec54cbf2876_79 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_cec54cbf2876_79]
example : bound_cec54cbf2876_79 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_cec54cbf2876_79 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_cec54cbf2876_79 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_cec54cbf2876_79 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第四十四条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_9e25e61ea8fc_44 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_9e25e61ea8fc_44 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_9e25e61ea8fc_44 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_9e25e61ea8fc_44]
example : bound_9e25e61ea8fc_44 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_9e25e61ea8fc_44 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_9e25e61ea8fc_44 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_9e25e61ea8fc_44 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
