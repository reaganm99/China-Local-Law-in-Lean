import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第四十三条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_84f422e01734_43 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_84f422e01734_43 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_84f422e01734_43 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_84f422e01734_43]
example : bound_84f422e01734_43 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_84f422e01734_43 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_84f422e01734_43 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_84f422e01734_43 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第三十四条（节选）　参照本条例规定执行
本法规的直接适用与参照
-/
def bound_d7cc887e46a1_34 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "参照" "执行" = some true)
theorem rule_d7cc887e46a1_34 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_d7cc887e46a1_34 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "参照" "执行" = some true := by simp [bound_d7cc887e46a1_34]
example : bound_d7cc887e46a1_34 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_d7cc887e46a1_34 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_d7cc887e46a1_34 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_d7cc887e46a1_34 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第六条（节选）　符合本条例规定
本法规的直接适用与参照
-/
def bound_c7178334f4ab_6 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "符合" "所引事项" = some true)
theorem rule_c7178334f4ab_6 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_c7178334f4ab_6 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "符合" "所引事项" = some true := by simp [bound_c7178334f4ab_6]
example : bound_c7178334f4ab_6 true (fun _ => true) (fun _ _ r _ => if r == "符合" then some true else none) = true := by decide
example : bound_c7178334f4ab_6 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_c7178334f4ab_6 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_c7178334f4ab_6 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二十三条（节选）　参照本规定办理
本法规的直接适用与参照
-/
def bound_9fd599223f74_23 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "参照" "办理" = some true)
theorem rule_9fd599223f74_23 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_9fd599223f74_23 applies version review = true ↔ applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "参照" "办理" = some true := by simp [bound_9fd599223f74_23]
example : bound_9fd599223f74_23 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_9fd599223f74_23 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_9fd599223f74_23 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_9fd599223f74_23 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
