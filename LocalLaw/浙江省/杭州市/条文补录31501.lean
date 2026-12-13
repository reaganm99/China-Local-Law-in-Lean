import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第七条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_b9024af08017_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_b9024af08017_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_b9024af08017_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_b9024af08017_7]
example : instrument_b9024af08017_7 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_b9024af08017_7 true (fun _ _ _ => none) = false := by decide
example : instrument_b9024af08017_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_b9024af08017_7 false (fun _ _ _ => some true) = false := by decide

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十六条（节选）　落实车辆全程动态监管措施
制度或文件的指定形成与实施阶段
-/
def instrument_77762c64847f_46 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "车辆全程动态监管" "措施" "落实" = some true)
theorem rule_77762c64847f_46 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_77762c64847f_46 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "车辆全程动态监管" "措施" "落实" = some true := by
  simp [instrument_77762c64847f_46]
example : instrument_77762c64847f_46 true (fun n k _ => some (n == "车辆全程动态监管" && k == "措施")) = true := by decide
example : instrument_77762c64847f_46 true (fun _ _ _ => none) = false := by decide
example : instrument_77762c64847f_46 true (fun _ _ _ => some false) = false := by decide
example : instrument_77762c64847f_46 false (fun _ _ _ => some true) = false := by decide

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十七条（节选）　完善职务科技成果转化激励机制
制度或文件的指定形成与实施阶段
-/
def instrument_d85438399aa2_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "职务科技成果转化激励" "机制" "完善" = some true)
theorem rule_d85438399aa2_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d85438399aa2_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "职务科技成果转化激励" "机制" "完善" = some true := by
  simp [instrument_d85438399aa2_17]
example : instrument_d85438399aa2_17 true (fun n k _ => some (n == "职务科技成果转化激励" && k == "机制")) = true := by decide
example : instrument_d85438399aa2_17 true (fun _ _ _ => none) = false := by decide
example : instrument_d85438399aa2_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_d85438399aa2_17 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
