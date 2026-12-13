import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第二十九条（节选）　建立本外币账户管理体系
制度或文件的指定形成与实施阶段
-/
def instrument_42a3bf1a96dd_29 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "本外币账户管理" "体系" "建立" = some true)
theorem rule_42a3bf1a96dd_29 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_42a3bf1a96dd_29 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "本外币账户管理" "体系" "建立" = some true := by
  simp [instrument_42a3bf1a96dd_29]
example : instrument_42a3bf1a96dd_29 true (fun n k _ => some (n == "本外币账户管理" && k == "体系")) = true := by decide
example : instrument_42a3bf1a96dd_29 true (fun _ _ _ => none) = false := by decide
example : instrument_42a3bf1a96dd_29 true (fun _ _ _ => some false) = false := by decide
example : instrument_42a3bf1a96dd_29 false (fun _ _ _ => some true) = false := by decide

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十条（节选）　建立环境保护联防联控协作机制
制度或文件的指定形成与实施阶段
-/
def instrument_42a3bf1a96dd_60 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "环境保护联防联控协作" "机制" "建立" = some true)
theorem rule_42a3bf1a96dd_60 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_42a3bf1a96dd_60 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "环境保护联防联控协作" "机制" "建立" = some true := by
  simp [instrument_42a3bf1a96dd_60]
example : instrument_42a3bf1a96dd_60 true (fun n k _ => some (n == "环境保护联防联控协作" && k == "机制")) = true := by decide
example : instrument_42a3bf1a96dd_60 true (fun _ _ _ => none) = false := by decide
example : instrument_42a3bf1a96dd_60 true (fun _ _ _ => some false) = false := by decide
example : instrument_42a3bf1a96dd_60 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第六条（节选）　完善各方面体制机制
制度或文件的指定形成与实施阶段
-/
def instrument_48e33b1633c8_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "各方面体制" "机制" "完善" = some true)
theorem rule_48e33b1633c8_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_48e33b1633c8_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "各方面体制" "机制" "完善" = some true := by
  simp [instrument_48e33b1633c8_6]
example : instrument_48e33b1633c8_6 true (fun n k _ => some (n == "各方面体制" && k == "机制")) = true := by decide
example : instrument_48e33b1633c8_6 true (fun _ _ _ => none) = false := by decide
example : instrument_48e33b1633c8_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_48e33b1633c8_6 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第六条（节选）　实行许可证制度
制度或文件的指定形成与实施阶段
-/
def instrument_2128ffcf33db_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "许可证" "制度" "实行" = some true)
theorem rule_2128ffcf33db_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_2128ffcf33db_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "许可证" "制度" "实行" = some true := by
  simp [instrument_2128ffcf33db_6]
example : instrument_2128ffcf33db_6 true (fun n k _ => some (n == "许可证" && k == "制度")) = true := by decide
example : instrument_2128ffcf33db_6 true (fun _ _ _ => none) = false := by decide
example : instrument_2128ffcf33db_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_2128ffcf33db_6 false (fun _ _ _ => some true) = false := by decide

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第三十条（节选）　制定严格的管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_2128ffcf33db_30 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "严格的" "管理制度" "制定" = some true)
theorem rule_2128ffcf33db_30 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_2128ffcf33db_30 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "严格的" "管理制度" "制定" = some true := by
  simp [instrument_2128ffcf33db_30]
example : instrument_2128ffcf33db_30 true (fun n k _ => some (n == "严格的" && k == "管理制度")) = true := by decide
example : instrument_2128ffcf33db_30 true (fun _ _ _ => none) = false := by decide
example : instrument_2128ffcf33db_30 true (fun _ _ _ => some false) = false := by decide
example : instrument_2128ffcf33db_30 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
