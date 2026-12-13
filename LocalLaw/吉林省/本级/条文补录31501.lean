import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十五条（节选）　落实常委会组成人员联系代表制度
制度或文件的指定形成与实施阶段
-/
def instrument_f9c75906eda6_15 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "常委会组成人员联系代表" "制度" "落实" = some true)
theorem rule_f9c75906eda6_15 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_f9c75906eda6_15 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "常委会组成人员联系代表" "制度" "落实" = some true := by
  simp [instrument_f9c75906eda6_15]
example : instrument_f9c75906eda6_15 true (fun n k _ => some (n == "常委会组成人员联系代表" && k == "制度")) = true := by decide
example : instrument_f9c75906eda6_15 true (fun _ _ _ => none) = false := by decide
example : instrument_f9c75906eda6_15 true (fun _ _ _ => some false) = false := by decide
example : instrument_f9c75906eda6_15 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第七条（节选）　实行目标责任制
制度或文件的指定形成与实施阶段
-/
def instrument_49e360636412_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "目标" "责任制" "实行" = some true)
theorem rule_49e360636412_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_49e360636412_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "目标" "责任制" "实行" = some true := by
  simp [instrument_49e360636412_7]
example : instrument_49e360636412_7 true (fun n k _ => some (n == "目标" && k == "责任制")) = true := by decide
example : instrument_49e360636412_7 true (fun _ _ _ => none) = false := by decide
example : instrument_49e360636412_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_49e360636412_7 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第七条（节选）　实行目标责任考核制度
制度或文件的指定形成与实施阶段
-/
def instrument_016e878c4211_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "目标责任考核" "制度" "实行" = some true)
theorem rule_016e878c4211_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_016e878c4211_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "目标责任考核" "制度" "实行" = some true := by
  simp [instrument_016e878c4211_7]
example : instrument_016e878c4211_7 true (fun n k _ => some (n == "目标责任考核" && k == "制度")) = true := by decide
example : instrument_016e878c4211_7 true (fun _ _ _ => none) = false := by decide
example : instrument_016e878c4211_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_016e878c4211_7 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四十二条（节选）　建立民营经济组织社会责任评价体系
制度或文件的指定形成与实施阶段
-/
def instrument_18a634f3a76b_42 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "民营经济组织社会责任评价" "体系" "建立" = some true)
theorem rule_18a634f3a76b_42 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_18a634f3a76b_42 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "民营经济组织社会责任评价" "体系" "建立" = some true := by
  simp [instrument_18a634f3a76b_42]
example : instrument_18a634f3a76b_42 true (fun n k _ => some (n == "民营经济组织社会责任评价" && k == "体系")) = true := by decide
example : instrument_18a634f3a76b_42 true (fun _ _ _ => none) = false := by decide
example : instrument_18a634f3a76b_42 true (fun _ _ _ => some false) = false := by decide
example : instrument_18a634f3a76b_42 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第十三条（节选）　建立东北区域气象灾害防御联防联控机制
制度或文件的指定形成与实施阶段
-/
def instrument_fa80754e2ce7_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "东北区域气象灾害防御联防联控" "机制" "建立" = some true)
theorem rule_fa80754e2ce7_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_fa80754e2ce7_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "东北区域气象灾害防御联防联控" "机制" "建立" = some true := by
  simp [instrument_fa80754e2ce7_13]
example : instrument_fa80754e2ce7_13 true (fun n k _ => some (n == "东北区域气象灾害防御联防联控" && k == "机制")) = true := by decide
example : instrument_fa80754e2ce7_13 true (fun _ _ _ => none) = false := by decide
example : instrument_fa80754e2ce7_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_fa80754e2ce7_13 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第二十六条（节选）　建立健全建筑节能管理制度
制度或文件的并列阶段要求
-/
def instrument_208942c30fe6_26 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "建筑节能" "管理制度" "建立" = some true ∧ evidence "建筑节能" "管理制度" "健全" = some true)
theorem rule_208942c30fe6_26 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_208942c30fe6_26 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "建筑节能" "管理制度" "建立" = some true ∧ evidence "建筑节能" "管理制度" "健全" = some true := by
  simp [instrument_208942c30fe6_26]
example : instrument_208942c30fe6_26 true (fun n k _ => some (n == "建筑节能" && k == "管理制度")) = true := by decide
example : instrument_208942c30fe6_26 true (fun _ _ _ => none) = false := by decide
example : instrument_208942c30fe6_26 true (fun _ _ _ => some false) = false := by decide
example : instrument_208942c30fe6_26 false (fun _ _ _ => some true) = false := by decide
example : instrument_208942c30fe6_26 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十二条（节选）　执行行政执法裁量基准制度
制度或文件的指定形成与实施阶段
-/
def instrument_bf93147cfd79_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "行政执法裁量基准" "制度" "执行" = some true)
theorem rule_bf93147cfd79_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_bf93147cfd79_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "行政执法裁量基准" "制度" "执行" = some true := by
  simp [instrument_bf93147cfd79_12]
example : instrument_bf93147cfd79_12 true (fun n k _ => some (n == "行政执法裁量基准" && k == "制度")) = true := by decide
example : instrument_bf93147cfd79_12 true (fun _ _ _ => none) = false := by decide
example : instrument_bf93147cfd79_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_bf93147cfd79_12 false (fun _ _ _ => some true) = false := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十三条（节选）　建立考核机制
制度或文件的指定形成与实施阶段
-/
def instrument_bf93147cfd79_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "考核" "机制" "建立" = some true)
theorem rule_bf93147cfd79_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_bf93147cfd79_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "考核" "机制" "建立" = some true := by
  simp [instrument_bf93147cfd79_13]
example : instrument_bf93147cfd79_13 true (fun n k _ => some (n == "考核" && k == "机制")) = true := by decide
example : instrument_bf93147cfd79_13 true (fun _ _ _ => none) = false := by decide
example : instrument_bf93147cfd79_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_bf93147cfd79_13 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
