import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十一条（节选）　实行便利化的外汇管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_614625c854e5_31 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "便利化的外汇" "管理制度" "实行" = some true)
theorem rule_614625c854e5_31 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_614625c854e5_31 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "便利化的外汇" "管理制度" "实行" = some true := by
  simp [instrument_614625c854e5_31]
example : instrument_614625c854e5_31 true (fun n k _ => some (n == "便利化的外汇" && k == "管理制度")) = true := by decide
example : instrument_614625c854e5_31 true (fun _ _ _ => none) = false := by decide
example : instrument_614625c854e5_31 true (fun _ _ _ => some false) = false := by decide
example : instrument_614625c854e5_31 false (fun _ _ _ => some true) = false := by decide

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十八条（节选）　实行更加开放的国内外人才引进政策
制度或文件的指定形成与实施阶段
-/
def instrument_614625c854e5_58 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "更加开放的国内外人才引进" "政策" "实行" = some true)
theorem rule_614625c854e5_58 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_614625c854e5_58 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "更加开放的国内外人才引进" "政策" "实行" = some true := by
  simp [instrument_614625c854e5_58]
example : instrument_614625c854e5_58 true (fun n k _ => some (n == "更加开放的国内外人才引进" && k == "政策")) = true := by decide
example : instrument_614625c854e5_58 true (fun _ _ _ => none) = false := by decide
example : instrument_614625c854e5_58 true (fun _ _ _ => some false) = false := by decide
example : instrument_614625c854e5_58 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十五条（节选）　制定基本医疗保险支付政策
制度或文件的指定形成与实施阶段
-/
def instrument_c552c996af78_55 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "基本医疗保险支付" "政策" "制定" = some true)
theorem rule_c552c996af78_55 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c552c996af78_55 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "基本医疗保险支付" "政策" "制定" = some true := by
  simp [instrument_c552c996af78_55]
example : instrument_c552c996af78_55 true (fun n k _ => some (n == "基本医疗保险支付" && k == "政策")) = true := by decide
example : instrument_c552c996af78_55 true (fun _ _ _ => none) = false := by decide
example : instrument_c552c996af78_55 true (fun _ _ _ => some false) = false := by decide
example : instrument_c552c996af78_55 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十三条（节选）　执行技术标准
制度或文件的指定形成与实施阶段
-/
def instrument_791e915abcf8_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "技术" "标准" "执行" = some true)
theorem rule_791e915abcf8_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_791e915abcf8_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "技术" "标准" "执行" = some true := by
  simp [instrument_791e915abcf8_13]
example : instrument_791e915abcf8_13 true (fun n k _ => some (n == "技术" && k == "标准")) = true := by decide
example : instrument_791e915abcf8_13 true (fun _ _ _ => none) = false := by decide
example : instrument_791e915abcf8_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_791e915abcf8_13 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十八条（节选）　制定禁止性骚扰的规章制度
制度或文件的指定形成与实施阶段
-/
def instrument_14f4b20b85f3_18 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "禁止性骚扰的规章" "制度" "制定" = some true)
theorem rule_14f4b20b85f3_18 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_14f4b20b85f3_18 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "禁止性骚扰的规章" "制度" "制定" = some true := by
  simp [instrument_14f4b20b85f3_18]
example : instrument_14f4b20b85f3_18 true (fun n k _ => some (n == "禁止性骚扰的规章" && k == "制度")) = true := by decide
example : instrument_14f4b20b85f3_18 true (fun _ _ _ => none) = false := by decide
example : instrument_14f4b20b85f3_18 true (fun _ _ _ => some false) = false := by decide
example : instrument_14f4b20b85f3_18 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十五条（节选）　建立本地区特殊血型健康公民数据库
制度或文件的指定形成与实施阶段
-/
def instrument_ab29e1352fde_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "本地区特殊血型健康公民" "数据库" "建立" = some true)
theorem rule_ab29e1352fde_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ab29e1352fde_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "本地区特殊血型健康公民" "数据库" "建立" = some true := by
  simp [instrument_ab29e1352fde_15]
example : instrument_ab29e1352fde_15 true (fun n k _ => some (n == "本地区特殊血型健康公民" && k == "数据库")) = true := by decide
example : instrument_ab29e1352fde_15 true (fun _ _ _ => none) = false := by decide
example : instrument_ab29e1352fde_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_ab29e1352fde_15 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十二条（节选）　建立单位内部管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_22c99d627fbe_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "单位内部" "管理制度" "建立" = some true)
theorem rule_22c99d627fbe_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_22c99d627fbe_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "单位内部" "管理制度" "建立" = some true := by
  simp [instrument_22c99d627fbe_22]
example : instrument_22c99d627fbe_22 true (fun n k _ => some (n == "单位内部" && k == "管理制度")) = true := by decide
example : instrument_22c99d627fbe_22 true (fun _ _ _ => none) = false := by decide
example : instrument_22c99d627fbe_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_22c99d627fbe_22 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十二条（节选）　制定行业规范
制度或文件的指定形成与实施阶段
-/
def instrument_90dd1051502b_52 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "行业" "规范" "制定" = some true)
theorem rule_90dd1051502b_52 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_90dd1051502b_52 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "行业" "规范" "制定" = some true := by
  simp [instrument_90dd1051502b_52]
example : instrument_90dd1051502b_52 true (fun n k _ => some (n == "行业" && k == "规范")) = true := by decide
example : instrument_90dd1051502b_52 true (fun _ _ _ => none) = false := by decide
example : instrument_90dd1051502b_52 true (fun _ _ _ => some false) = false := by decide
example : instrument_90dd1051502b_52 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第十六条（节选）　建立管护制度
制度或文件的指定形成与实施阶段
-/
def instrument_c71534bd0c83_16 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "管护" "制度" "建立" = some true)
theorem rule_c71534bd0c83_16 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_c71534bd0c83_16 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "管护" "制度" "建立" = some true := by
  simp [instrument_c71534bd0c83_16]
example : instrument_c71534bd0c83_16 true (fun n k _ => some (n == "管护" && k == "制度")) = true := by decide
example : instrument_c71534bd0c83_16 true (fun _ _ _ => none) = false := by decide
example : instrument_c71534bd0c83_16 true (fun _ _ _ => some false) = false := by decide
example : instrument_c71534bd0c83_16 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十五条（节选）　完善水沙调控和防洪调度机制
制度或文件的指定形成与实施阶段
-/
def instrument_872bf1468634_45 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "水沙调控和防洪调度" "机制" "完善" = some true)
theorem rule_872bf1468634_45 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_872bf1468634_45 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "水沙调控和防洪调度" "机制" "完善" = some true := by
  simp [instrument_872bf1468634_45]
example : instrument_872bf1468634_45 true (fun n k _ => some (n == "水沙调控和防洪调度" && k == "机制")) = true := by decide
example : instrument_872bf1468634_45 true (fun _ _ _ => none) = false := by decide
example : instrument_872bf1468634_45 true (fun _ _ _ => some false) = false := by decide
example : instrument_872bf1468634_45 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
