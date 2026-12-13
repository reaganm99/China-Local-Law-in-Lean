import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第五十条（节选）　参照本办法执行
本法规的直接适用与参照
-/
def bound_ff32757226c4_50 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "参照" "执行" = some true)
theorem rule_ff32757226c4_50 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_ff32757226c4_50 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "参照" "执行" = some true := by simp [bound_ff32757226c4_50]
example : bound_ff32757226c4_50 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_ff32757226c4_50 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_ff32757226c4_50 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_ff32757226c4_50 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第七十四条（节选）　适用本条例的规定
本法规的直接适用与参照
-/
def bound_655d09f74285_74 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "适用" "所引事项" = some true)
theorem rule_655d09f74285_74 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_655d09f74285_74 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "适用" "所引事项" = some true := by simp [bound_655d09f74285_74]
example : bound_655d09f74285_74 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_655d09f74285_74 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_655d09f74285_74 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_655d09f74285_74 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第六十五条（节选）　参照本条例执行
本法规的直接适用与参照
-/
def bound_c351da1cef2c_65 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true)
theorem rule_c351da1cef2c_65 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_c351da1cef2c_65 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "参照" "执行" = some true := by simp [bound_c351da1cef2c_65]
example : bound_c351da1cef2c_65 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_c351da1cef2c_65 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_c351da1cef2c_65 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_c351da1cef2c_65 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
