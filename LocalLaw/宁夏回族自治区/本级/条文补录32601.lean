import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十七条（节选）　执行本办法有关规定
本法规的直接适用与参照
-/
def bound_03e8974e4416_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本办法" = true ∧ review "本办法" "有关规定" "执行" "所引事项" = some true)
theorem rule_03e8974e4416_47 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_03e8974e4416_47 applies version review = true ↔ applies = true ∧ version "本办法" = true ∧ review "本办法" "有关规定" "执行" "所引事项" = some true := by simp [bound_03e8974e4416_47]
example : bound_03e8974e4416_47 true (fun _ => true) (fun _ _ r _ => if r == "执行" then some true else none) = true := by decide
example : bound_03e8974e4416_47 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_03e8974e4416_47 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_03e8974e4416_47 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
