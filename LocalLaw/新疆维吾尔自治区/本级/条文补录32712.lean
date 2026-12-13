import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十二条（节选）　按照国家和自治区有关规定
本地与国家依据的并列检查
-/
def bound_0c077ca88687_12 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "自治区" = true ∧ review "自治区" "有关规定" "按照" "所引事项" = some true)
theorem rule_0c077ca88687_12 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0c077ca88687_12 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "按照" "所引事项" = some true ∧ version "自治区" = true ∧ review "自治区" "有关规定" "按照" "所引事项" = some true := by simp [bound_0c077ca88687_12]
example : bound_0c077ca88687_12 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_0c077ca88687_12 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_0c077ca88687_12 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0c077ca88687_12 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_0c077ca88687_12 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十四条（节选）　依据国家和自治区有关规定
本地与国家依据的并列检查
-/
def bound_4bcab60e3e1d_24 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "依据" "所引事项" = some true ∧ version "自治区" = true ∧ review "自治区" "有关规定" "依据" "所引事项" = some true)
theorem rule_4bcab60e3e1d_24 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_4bcab60e3e1d_24 applies version review = true ↔ applies = true ∧ version "国家" = true ∧ review "国家" "有关规定" "依据" "所引事项" = some true ∧ version "自治区" = true ∧ review "自治区" "有关规定" "依据" "所引事项" = some true := by simp [bound_4bcab60e3e1d_24]
example : bound_4bcab60e3e1d_24 true (fun _ => true) (fun _ _ r _ => if r == "依据" then some true else none) = true := by decide
example : bound_4bcab60e3e1d_24 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_4bcab60e3e1d_24 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_4bcab60e3e1d_24 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide
example : bound_4bcab60e3e1d_24 true (fun area => area == "国家") (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
