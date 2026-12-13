import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第七十条（节选）　落实市场主体首负责任制
制度或文件的指定形成与实施阶段
-/
def instrument_3add263d9e0c_70 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "市场主体首负" "责任制" "落实" = some true)
theorem rule_3add263d9e0c_70 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3add263d9e0c_70 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "市场主体首负" "责任制" "落实" = some true := by
  simp [instrument_3add263d9e0c_70]
example : instrument_3add263d9e0c_70 true (fun n k _ => some (n == "市场主体首负" && k == "责任制")) = true := by decide
example : instrument_3add263d9e0c_70 true (fun _ _ _ => none) = false := by decide
example : instrument_3add263d9e0c_70 true (fun _ _ _ => some false) = false := by decide
example : instrument_3add263d9e0c_70 false (fun _ _ _ => some true) = false := by decide

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第七十一条（节选）　建立风险预警体系
制度或文件的指定形成与实施阶段
-/
def instrument_3add263d9e0c_71 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "风险预警" "体系" "建立" = some true)
theorem rule_3add263d9e0c_71 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3add263d9e0c_71 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "风险预警" "体系" "建立" = some true := by
  simp [instrument_3add263d9e0c_71]
example : instrument_3add263d9e0c_71 true (fun n k _ => some (n == "风险预警" && k == "体系")) = true := by decide
example : instrument_3add263d9e0c_71 true (fun _ _ _ => none) = false := by decide
example : instrument_3add263d9e0c_71 true (fun _ _ _ => some false) = false := by decide
example : instrument_3add263d9e0c_71 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十条（节选）　建立促进乡村振兴协作机制
制度或文件的指定形成与实施阶段
-/
def instrument_5137605e8517_80 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "促进乡村振兴协作" "机制" "建立" = some true)
theorem rule_5137605e8517_80 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_5137605e8517_80 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "促进乡村振兴协作" "机制" "建立" = some true := by
  simp [instrument_5137605e8517_80]
example : instrument_5137605e8517_80 true (fun n k _ => some (n == "促进乡村振兴协作" && k == "机制")) = true := by decide
example : instrument_5137605e8517_80 true (fun _ _ _ => none) = false := by decide
example : instrument_5137605e8517_80 true (fun _ _ _ => some false) = false := by decide
example : instrument_5137605e8517_80 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文节选
第五十条（节选）　建立交流机制
制度或文件的指定形成与实施阶段
-/
def instrument_e3534dd3b7ce_50 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "交流" "机制" "建立" = some true)
theorem rule_e3534dd3b7ce_50 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e3534dd3b7ce_50 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "交流" "机制" "建立" = some true := by
  simp [instrument_e3534dd3b7ce_50]
example : instrument_e3534dd3b7ce_50 true (fun n k _ => some (n == "交流" && k == "机制")) = true := by decide
example : instrument_e3534dd3b7ce_50 true (fun _ _ _ => none) = false := by decide
example : instrument_e3534dd3b7ce_50 true (fun _ _ _ => some false) = false := by decide
example : instrument_e3534dd3b7ce_50 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第五十四条（节选）　建立科技创新券通用机制
制度或文件的指定形成与实施阶段
-/
def instrument_1ee820d50066_54 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "科技创新券通用" "机制" "建立" = some true)
theorem rule_1ee820d50066_54 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1ee820d50066_54 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "科技创新券通用" "机制" "建立" = some true := by
  simp [instrument_1ee820d50066_54]
example : instrument_1ee820d50066_54 true (fun n k _ => some (n == "科技创新券通用" && k == "机制")) = true := by decide
example : instrument_1ee820d50066_54 true (fun _ _ _ => none) = false := by decide
example : instrument_1ee820d50066_54 true (fun _ _ _ => some false) = false := by decide
example : instrument_1ee820d50066_54 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第八十三条（节选）　实行综合行政执法制度
制度或文件的指定形成与实施阶段
-/
def instrument_9058c6e11002_83 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "综合行政执法" "制度" "实行" = some true)
theorem rule_9058c6e11002_83 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_9058c6e11002_83 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "综合行政执法" "制度" "实行" = some true := by
  simp [instrument_9058c6e11002_83]
example : instrument_9058c6e11002_83 true (fun n k _ => some (n == "综合行政执法" && k == "制度")) = true := by decide
example : instrument_9058c6e11002_83 true (fun _ _ _ => none) = false := by decide
example : instrument_9058c6e11002_83 true (fun _ _ _ => some false) = false := by decide
example : instrument_9058c6e11002_83 false (fun _ _ _ => some true) = false := by decide

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第八条（节选）　完善非工程措施
制度或文件的指定形成与实施阶段
-/
def instrument_3744af96fb70_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "非工程" "措施" "完善" = some true)
theorem rule_3744af96fb70_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3744af96fb70_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "非工程" "措施" "完善" = some true := by
  simp [instrument_3744af96fb70_8]
example : instrument_3744af96fb70_8 true (fun n k _ => some (n == "非工程" && k == "措施")) = true := by decide
example : instrument_3744af96fb70_8 true (fun _ _ _ => none) = false := by decide
example : instrument_3744af96fb70_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_3744af96fb70_8 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
