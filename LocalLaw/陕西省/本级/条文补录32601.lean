import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第三十五条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_e3da6f85d14c_35 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_e3da6f85d14c_35 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_e3da6f85d14c_35 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_e3da6f85d14c_35]
example : bound_e3da6f85d14c_35 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_e3da6f85d14c_35 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_e3da6f85d14c_35 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_e3da6f85d14c_35 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十三条（节选）　按照本条例规定
本法规的直接适用与参照
-/
def bound_dc5012fa6e24_23 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true)
theorem rule_dc5012fa6e24_23 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_dc5012fa6e24_23 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true := by simp [bound_dc5012fa6e24_23]
example : bound_dc5012fa6e24_23 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_dc5012fa6e24_23 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_dc5012fa6e24_23 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_dc5012fa6e24_23 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第三十八条（节选）　参照本办法执行
本法规的直接适用与参照
-/
def bound_ca61f025824a_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "参照" "执行" = some true)
theorem rule_ca61f025824a_38 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_ca61f025824a_38 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "本文" "参照" "执行" = some true := by simp [bound_ca61f025824a_38]
example : bound_ca61f025824a_38 true (fun _ => true) (fun _ _ r _ => if r == "参照" then some true else none) = true := by decide
example : bound_ca61f025824a_38 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_ca61f025824a_38 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_ca61f025824a_38 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第四十六条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_bdb3d05b3392_46 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_bdb3d05b3392_46 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_bdb3d05b3392_46 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_bdb3d05b3392_46]
example : bound_bdb3d05b3392_46 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_bdb3d05b3392_46 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_bdb3d05b3392_46 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_bdb3d05b3392_46 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
