import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第十三条（节选）　实施高层次人才特殊支持计划
制度或文件的指定形成与实施阶段
-/
def instrument_e065a9c9c60c_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "高层次人才特殊支持" "计划" "实施" = some true)
theorem rule_e065a9c9c60c_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e065a9c9c60c_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "高层次人才特殊支持" "计划" "实施" = some true := by
  simp [instrument_e065a9c9c60c_13]
example : instrument_e065a9c9c60c_13 true (fun n k _ => some (n == "高层次人才特殊支持" && k == "计划")) = true := by decide
example : instrument_e065a9c9c60c_13 true (fun _ _ _ => none) = false := by decide
example : instrument_e065a9c9c60c_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_e065a9c9c60c_13 false (fun _ _ _ => some true) = false := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第六条（节选）　实行许可管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_ffc39548f648_6 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "许可" "管理制度" "实行" = some true)
theorem rule_ffc39548f648_6 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ffc39548f648_6 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "许可" "管理制度" "实行" = some true := by
  simp [instrument_ffc39548f648_6]
example : instrument_ffc39548f648_6 true (fun n k _ => some (n == "许可" && k == "管理制度")) = true := by decide
example : instrument_ffc39548f648_6 true (fun _ _ _ => none) = false := by decide
example : instrument_ffc39548f648_6 true (fun _ _ _ => some false) = false := by decide
example : instrument_ffc39548f648_6 false (fun _ _ _ => some true) = false := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十三条（节选）　建立产品质量保证制度
制度或文件的指定形成与实施阶段
-/
def instrument_9a527fc6e3f4_23 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "产品质量保证" "制度" "建立" = some true)
theorem rule_9a527fc6e3f4_23 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_9a527fc6e3f4_23 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "产品质量保证" "制度" "建立" = some true := by
  simp [instrument_9a527fc6e3f4_23]
example : instrument_9a527fc6e3f4_23 true (fun n k _ => some (n == "产品质量保证" && k == "制度")) = true := by decide
example : instrument_9a527fc6e3f4_23 true (fun _ _ _ => none) = false := by decide
example : instrument_9a527fc6e3f4_23 true (fun _ _ _ => some false) = false := by decide
example : instrument_9a527fc6e3f4_23 false (fun _ _ _ => some true) = false := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第四十三条（节选）　执行非物质文化遗产相关法律法规的规定
制度或文件的指定形成与实施阶段
-/
def instrument_b2616f76cfd7_43 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "非物质文化遗产相关法律法规的" "规定" "执行" = some true)
theorem rule_b2616f76cfd7_43 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b2616f76cfd7_43 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "非物质文化遗产相关法律法规的" "规定" "执行" = some true := by
  simp [instrument_b2616f76cfd7_43]
example : instrument_b2616f76cfd7_43 true (fun n k _ => some (n == "非物质文化遗产相关法律法规的" && k == "规定")) = true := by decide
example : instrument_b2616f76cfd7_43 true (fun _ _ _ => none) = false := by decide
example : instrument_b2616f76cfd7_43 true (fun _ _ _ => some false) = false := by decide
example : instrument_b2616f76cfd7_43 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
