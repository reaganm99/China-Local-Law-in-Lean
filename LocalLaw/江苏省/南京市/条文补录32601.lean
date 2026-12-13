import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第五十二条（节选）　按照本条例的有关规定
本法规的直接适用与参照
-/
def bound_7856588b0f28_52 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "有关规定" "按照" "所引事项" = some true)
theorem rule_7856588b0f28_52 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_7856588b0f28_52 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "有关规定" "按照" "所引事项" = some true := by simp [bound_7856588b0f28_52]
example : bound_7856588b0f28_52 true (fun _ => true) (fun _ _ r _ => if r == "按照" then some true else none) = true := by decide
example : bound_7856588b0f28_52 true (fun _ => true) (fun _ _ _ _ => some false) = false := by decide
example : bound_7856588b0f28_52 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_7856588b0f28_52 true (fun _ => false) (fun _ _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
