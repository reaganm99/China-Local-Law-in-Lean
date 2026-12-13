import Std

/- 对地方条文所引依据核对归属、版本和核对方式。内部引用锁定本法规，参照办理需有参照核实记录，不能仅靠直接适用记录。
   违反分支须有不符合结论，缺失不作违反。并列引文只检查该事项的两层依据是否都已核实，不判断规范间冲突或责任。
   applies 仅在对象、条文前提与例外已经另核时为真。结果为本分支有证据，不推定整条义务或效力。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十六条（节选）　违反本条例规定
本法规的违反与遵守
-/
def bound_26f009961dfc_26 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false)
theorem rule_26f009961dfc_26 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_26f009961dfc_26 applies version review = true ↔ applies = true ∧ version "本条例" = true ∧ review "本条例" "规定" "遵守" "所引事项" = some false := by simp [bound_26f009961dfc_26]
example : bound_26f009961dfc_26 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_26f009961dfc_26 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_26f009961dfc_26 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_26f009961dfc_26 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第二十四条（节选）　违反本实施办法规定
本法规的违反与遵守
-/
def bound_0df778fd1941_24 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) : Bool := decide (applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "规定" "遵守" "所引事项" = some false)
theorem rule_0df778fd1941_24 (applies : Bool) (version : String → Bool) (review : String → String → String → String → Option Bool) :
    bound_0df778fd1941_24 applies version review = true ↔ applies = true ∧ version "本实施办法" = true ∧ review "本实施办法" "规定" "遵守" "所引事项" = some false := by simp [bound_0df778fd1941_24]
example : bound_0df778fd1941_24 true (fun _ => true) (fun _ _ r _ => if r == "遵守" then some false else none) = true := by decide
example : bound_0df778fd1941_24 true (fun _ => true) (fun _ _ _ _ => some true) = false := by decide
example : bound_0df778fd1941_24 true (fun _ => true) (fun _ _ _ _ => none) = false := by decide
example : bound_0df778fd1941_24 true (fun _ => false) (fun _ _ _ _ => some false) = false := by decide

end LocalLaw.Supplement
