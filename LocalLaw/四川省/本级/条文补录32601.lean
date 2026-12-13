import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十七条（节选）　违反本实施办法规定
本法规的违反与遵守
-/
def bound_605d6b3b40ef_57 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "规定" "遵守" "所引事项" = some false)
theorem rule_605d6b3b40ef_57 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_605d6b3b40ef_57 applies version review = true ↔ applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "规定" "遵守" "所引事项" = some false := by simp [bound_605d6b3b40ef_57]
example : bound_605d6b3b40ef_57 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_605d6b3b40ef_57 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_605d6b3b40ef_57 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_605d6b3b40ef_57 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第三十二条（节选）　违反本办法规定
本法规的违反与遵守
-/
def bound_9fa4ccb2e777_32 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "规定" "遵守" "所引事项" = some false)
theorem rule_9fa4ccb2e777_32 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_9fa4ccb2e777_32 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "规定" "遵守" "所引事项" = some false := by simp [bound_9fa4ccb2e777_32]
example : bound_9fa4ccb2e777_32 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_9fa4ccb2e777_32 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_9fa4ccb2e777_32 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_9fa4ccb2e777_32 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第三十八条（节选）　不遵守本条例规定
本法规的违反与遵守
-/
def bound_9ebfc8ee6000_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_9ebfc8ee6000_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_9ebfc8ee6000_38 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_9ebfc8ee6000_38]
example : bound_9ebfc8ee6000_38 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_9ebfc8ee6000_38 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_9ebfc8ee6000_38 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_9ebfc8ee6000_38 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第七条（节选）　违反本条例
本法规的违反与遵守
-/
def bound_1da57659e7a6_7 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "遵守" "所引事项" = some false)
theorem rule_1da57659e7a6_7 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_1da57659e7a6_7 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "遵守" "所引事项" = some false := by simp [bound_1da57659e7a6_7]
example : bound_1da57659e7a6_7 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_1da57659e7a6_7 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_1da57659e7a6_7 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_1da57659e7a6_7 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
