import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五条（节选）　建立联动合作机制
制度或文件的指定形成与实施阶段
-/
def instrument_717d784f77f3_5 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "联动合作" "机制" "建立" = some true)
theorem rule_717d784f77f3_5 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_717d784f77f3_5 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "联动合作" "机制" "建立" = some true := by
  simp [instrument_717d784f77f3_5]
example : instrument_717d784f77f3_5 true (fun n k _ => some (n == "联动合作" && k == "机制")) = true := by decide
example : instrument_717d784f77f3_5 true (fun _ _ _ => none) = false := by decide
example : instrument_717d784f77f3_5 true (fun _ _ _ => some false) = false := by decide
example : instrument_717d784f77f3_5 false (fun _ _ _ => some true) = false := by decide

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十二条（节选）　建立基于企业诚信评价的货物抽验制度
制度或文件的指定形成与实施阶段
-/
def instrument_717d784f77f3_22 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "基于企业诚信评价的货物抽验" "制度" "建立" = some true)
theorem rule_717d784f77f3_22 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_717d784f77f3_22 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "基于企业诚信评价的货物抽验" "制度" "建立" = some true := by
  simp [instrument_717d784f77f3_22]
example : instrument_717d784f77f3_22 true (fun n k _ => some (n == "基于企业诚信评价的货物抽验" && k == "制度")) = true := by decide
example : instrument_717d784f77f3_22 true (fun _ _ _ => none) = false := by decide
example : instrument_717d784f77f3_22 true (fun _ _ _ => some false) = false := by decide
example : instrument_717d784f77f3_22 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第五条（节选）　建立协调工作机制
制度或文件的指定形成与实施阶段
-/
def instrument_e126017d3aba_5 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "协调工作" "机制" "建立" = some true)
theorem rule_e126017d3aba_5 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e126017d3aba_5 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "协调工作" "机制" "建立" = some true := by
  simp [instrument_e126017d3aba_5]
example : instrument_e126017d3aba_5 true (fun n k _ => some (n == "协调工作" && k == "机制")) = true := by decide
example : instrument_e126017d3aba_5 true (fun _ _ _ => none) = false := by decide
example : instrument_e126017d3aba_5 true (fun _ _ _ => some false) = false := by decide
example : instrument_e126017d3aba_5 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第七条（节选）　实行养犬登记制度
制度或文件的指定形成与实施阶段
-/
def instrument_484b83c44705_7 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "养犬登记" "制度" "实行" = some true)
theorem rule_484b83c44705_7 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_484b83c44705_7 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "养犬登记" "制度" "实行" = some true := by
  simp [instrument_484b83c44705_7]
example : instrument_484b83c44705_7 true (fun n k _ => some (n == "养犬登记" && k == "制度")) = true := by decide
example : instrument_484b83c44705_7 true (fun _ _ _ => none) = false := by decide
example : instrument_484b83c44705_7 true (fun _ _ _ => some false) = false := by decide
example : instrument_484b83c44705_7 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第二条（节选）　落实生产经营责任制
制度或文件的指定形成与实施阶段
-/
def instrument_77494c24e603_2 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "生产经营" "责任制" "落实" = some true)
theorem rule_77494c24e603_2 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_77494c24e603_2 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "生产经营" "责任制" "落实" = some true := by
  simp [instrument_77494c24e603_2]
example : instrument_77494c24e603_2 true (fun n k _ => some (n == "生产经营" && k == "责任制")) = true := by decide
example : instrument_77494c24e603_2 true (fun _ _ _ => none) = false := by decide
example : instrument_77494c24e603_2 true (fun _ _ _ => some false) = false := by decide
example : instrument_77494c24e603_2 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四十二条（节选）　制定年度安全生产监督检查计划
制度或文件的指定形成与实施阶段
-/
def instrument_bc112a34703f_42 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "年度安全生产监督检查" "计划" "制定" = some true)
theorem rule_bc112a34703f_42 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_bc112a34703f_42 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "年度安全生产监督检查" "计划" "制定" = some true := by
  simp [instrument_bc112a34703f_42]
example : instrument_bc112a34703f_42 true (fun n k _ => some (n == "年度安全生产监督检查" && k == "计划")) = true := by decide
example : instrument_bc112a34703f_42 true (fun _ _ _ => none) = false := by decide
example : instrument_bc112a34703f_42 true (fun _ _ _ => some false) = false := by decide
example : instrument_bc112a34703f_42 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
原文节选
第八条（节选）　建立红十字应急救援体系
制度或文件的指定形成与实施阶段
-/
def instrument_1a986b50da23_8 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "红十字应急救援" "体系" "建立" = some true)
theorem rule_1a986b50da23_8 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1a986b50da23_8 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "红十字应急救援" "体系" "建立" = some true := by
  simp [instrument_1a986b50da23_8]
example : instrument_1a986b50da23_8 true (fun n k _ => some (n == "红十字应急救援" && k == "体系")) = true := by decide
example : instrument_1a986b50da23_8 true (fun _ _ _ => none) = false := by decide
example : instrument_1a986b50da23_8 true (fun _ _ _ => some false) = false := by decide
example : instrument_1a986b50da23_8 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十三条（节选）　实行首诊报告制度
制度或文件的指定形成与实施阶段
-/
def instrument_e4c371b8f299_13 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "首诊报告" "制度" "实行" = some true)
theorem rule_e4c371b8f299_13 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_e4c371b8f299_13 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "首诊报告" "制度" "实行" = some true := by
  simp [instrument_e4c371b8f299_13]
example : instrument_e4c371b8f299_13 true (fun n k _ => some (n == "首诊报告" && k == "制度")) = true := by decide
example : instrument_e4c371b8f299_13 true (fun _ _ _ => none) = false := by decide
example : instrument_e4c371b8f299_13 true (fun _ _ _ => some false) = false := by decide
example : instrument_e4c371b8f299_13 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第十七条（节选）　执行国家和行业相关安全规定
制度或文件的指定形成与实施阶段
-/
def instrument_24cfc3f36006_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "国家和行业相关安全" "规定" "执行" = some true)
theorem rule_24cfc3f36006_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_24cfc3f36006_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "国家和行业相关安全" "规定" "执行" = some true := by
  simp [instrument_24cfc3f36006_17]
example : instrument_24cfc3f36006_17 true (fun n k _ => some (n == "国家和行业相关安全" && k == "规定")) = true := by decide
example : instrument_24cfc3f36006_17 true (fun _ _ _ => none) = false := by decide
example : instrument_24cfc3f36006_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_24cfc3f36006_17 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十九条（节选）　制定具体应急预案
制度或文件的指定形成与实施阶段
-/
def instrument_d8ce8b1f2201_19 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "具体应急" "预案" "制定" = some true)
theorem rule_d8ce8b1f2201_19 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d8ce8b1f2201_19 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "具体应急" "预案" "制定" = some true := by
  simp [instrument_d8ce8b1f2201_19]
example : instrument_d8ce8b1f2201_19 true (fun n k _ => some (n == "具体应急" && k == "预案")) = true := by decide
example : instrument_d8ce8b1f2201_19 true (fun _ _ _ => none) = false := by decide
example : instrument_d8ce8b1f2201_19 true (fun _ _ _ => some false) = false := by decide
example : instrument_d8ce8b1f2201_19 false (fun _ _ _ => some true) = false := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十九条（节选）　执行治安管理制度
制度或文件的指定形成与实施阶段
-/
def instrument_3f707828146f_19 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "治安" "管理制度" "执行" = some true)
theorem rule_3f707828146f_19 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_3f707828146f_19 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "治安" "管理制度" "执行" = some true := by
  simp [instrument_3f707828146f_19]
example : instrument_3f707828146f_19 true (fun n k _ => some (n == "治安" && k == "管理制度")) = true := by decide
example : instrument_3f707828146f_19 true (fun _ _ _ => none) = false := by decide
example : instrument_3f707828146f_19 true (fun _ _ _ => some false) = false := by decide
example : instrument_3f707828146f_19 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
