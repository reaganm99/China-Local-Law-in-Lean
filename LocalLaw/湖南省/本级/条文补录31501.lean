import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十一条（节选）　建立境外资产和人员安全风险预警和应急保障机制
制度或文件的指定形成与实施阶段
-/
def instrument_d2f6b02d9abf_21 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "境外资产和人员安全风险预警和应急保障" "机制" "建立" = some true)
theorem rule_d2f6b02d9abf_21 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d2f6b02d9abf_21 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "境外资产和人员安全风险预警和应急保障" "机制" "建立" = some true := by
  simp [instrument_d2f6b02d9abf_21]
example : instrument_d2f6b02d9abf_21 true (fun n k _ => some (n == "境外资产和人员安全风险预警和应急保障" && k == "机制")) = true := by decide
example : instrument_d2f6b02d9abf_21 true (fun _ _ _ => none) = false := by decide
example : instrument_d2f6b02d9abf_21 true (fun _ _ _ => some false) = false := by decide
example : instrument_d2f6b02d9abf_21 false (fun _ _ _ => some true) = false := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十三条（节选）　建立工业跨境电商服务平台
制度或文件的指定形成与实施阶段
-/
def instrument_d2f6b02d9abf_33 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "工业跨境电商服务" "平台" "建立" = some true)
theorem rule_d2f6b02d9abf_33 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d2f6b02d9abf_33 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "工业跨境电商服务" "平台" "建立" = some true := by
  simp [instrument_d2f6b02d9abf_33]
example : instrument_d2f6b02d9abf_33 true (fun n k _ => some (n == "工业跨境电商服务" && k == "平台")) = true := by decide
example : instrument_d2f6b02d9abf_33 true (fun _ _ _ => none) = false := by decide
example : instrument_d2f6b02d9abf_33 true (fun _ _ _ => some false) = false := by decide
example : instrument_d2f6b02d9abf_33 false (fun _ _ _ => some true) = false := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第四十三条（节选）　建立非洲货物进口绿色通关机制
制度或文件的指定形成与实施阶段
-/
def instrument_d2f6b02d9abf_43 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "非洲货物进口绿色通关" "机制" "建立" = some true)
theorem rule_d2f6b02d9abf_43 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d2f6b02d9abf_43 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "非洲货物进口绿色通关" "机制" "建立" = some true := by
  simp [instrument_d2f6b02d9abf_43]
example : instrument_d2f6b02d9abf_43 true (fun n k _ => some (n == "非洲货物进口绿色通关" && k == "机制")) = true := by decide
example : instrument_d2f6b02d9abf_43 true (fun _ _ _ => none) = false := by decide
example : instrument_d2f6b02d9abf_43 true (fun _ _ _ => some false) = false := by decide
example : instrument_d2f6b02d9abf_43 false (fun _ _ _ => some true) = false := by decide

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第十条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_59148009aa74_10 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_59148009aa74_10 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_59148009aa74_10 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_59148009aa74_10]
example : instrument_59148009aa74_10 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_59148009aa74_10 true (fun _ _ _ => none) = false := by decide
example : instrument_59148009aa74_10 true (fun _ _ _ => some false) = false := by decide
example : instrument_59148009aa74_10 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
