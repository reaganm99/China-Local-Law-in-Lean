import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二条（节选）　适用本规定
本法规的直接适用与参照
-/
def bound_0d2d23e4876d_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "适用" "所引事项" = some true)
theorem rule_0d2d23e4876d_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0d2d23e4876d_2 applies version review = true ↔ applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "适用" "所引事项" = some true := by simp [bound_0d2d23e4876d_2]
example : bound_0d2d23e4876d_2 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_0d2d23e4876d_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0d2d23e4876d_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0d2d23e4876d_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第八条（节选）　依照本规定
本法规的直接适用与参照
-/
def bound_0d2d23e4876d_8 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "依照" "所引事项" = some true)
theorem rule_0d2d23e4876d_8 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0d2d23e4876d_8 applies version review = true ↔ applies = true ∧ version "本规定" = true ∧ review "本规定" "本文" "依照" "所引事项" = some true := by simp [bound_0d2d23e4876d_8]
example : bound_0d2d23e4876d_8 true (fun _ => true) (fun _ _ r _ => if r == "依照" then some true else none) = true := by decide
example : bound_0d2d23e4876d_8 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0d2d23e4876d_8 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0d2d23e4876d_8 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第二条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_fe6b5380da82_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_fe6b5380da82_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_fe6b5380da82_2 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_fe6b5380da82_2]
example : bound_fe6b5380da82_2 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_fe6b5380da82_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_fe6b5380da82_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_fe6b5380da82_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第二条（节选）　适用本条例
本法规的直接适用与参照
-/
def bound_0397479e945d_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true)
theorem rule_0397479e945d_2 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0397479e945d_2 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "本文" "适用" "所引事项" = some true := by simp [bound_0397479e945d_2]
example : bound_0397479e945d_2 true (fun _ => true) (fun _ _ r _ => if r == "适用" then some true else none) = true := by decide
example : bound_0397479e945d_2 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0397479e945d_2 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0397479e945d_2 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十二条（节选）　按照本条例规定
本法规的直接适用与参照
-/
def bound_0397479e945d_32 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true)
theorem rule_0397479e945d_32 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0397479e945d_32 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "按照" "所引事项" = some true := by simp [bound_0397479e945d_32]
example : bound_0397479e945d_32 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_0397479e945d_32 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0397479e945d_32 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0397479e945d_32 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
