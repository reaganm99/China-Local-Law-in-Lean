import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第二十二条（节选）　建立森林保险制度
制度或文件的指定形成与实施阶段
-/
def instrument_793c1186639c_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "森林保险" "制度" "建立" = some true)
theorem rule_793c1186639c_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_793c1186639c_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "森林保险" "制度" "建立" = some true := by
  simp [instrument_793c1186639c_22]
example : instrument_793c1186639c_22 true (fun n k _ => some (n == "森林保险" && k == "制度")) = true := by decide
example : instrument_793c1186639c_22 true (fun _ _ _ => none) = false := by decide
example : instrument_793c1186639c_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_793c1186639c_22 false (fun _ _ _ => some true) = false := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第二十八条（节选）　建立安全管理体系
制度或文件的指定形成与实施阶段
-/
def instrument_44737141bb83_28 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全管理" "体系" "建立" = some true)
theorem rule_44737141bb83_28 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_44737141bb83_28 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全管理" "体系" "建立" = some true := by
  simp [instrument_44737141bb83_28]
example : instrument_44737141bb83_28 true (fun n k _ => some (n == "安全管理" && k == "体系")) = true := by decide
example : instrument_44737141bb83_28 true (fun _ _ _ => none) = false := by decide
example : instrument_44737141bb83_28 true (fun _ _ _ => some false) = false := by decide
example : instrument_44737141bb83_28 false (fun _ _ _ => some true) = false := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十七条（节选）　建立食品安全的管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_b335a1bc4d0c_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "食品安全的" "管理制度" "建立" = some true)
theorem rule_b335a1bc4d0c_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b335a1bc4d0c_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "食品安全的" "管理制度" "建立" = some true := by
  simp [instrument_b335a1bc4d0c_17]
example : instrument_b335a1bc4d0c_17 true (fun n k _ => some (n == "食品安全的" && k == "管理制度")) = true := by decide
example : instrument_b335a1bc4d0c_17 true (fun _ _ _ => none) = false := by decide
example : instrument_b335a1bc4d0c_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_b335a1bc4d0c_17 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
