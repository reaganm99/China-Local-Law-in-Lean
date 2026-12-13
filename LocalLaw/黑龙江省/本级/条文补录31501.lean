import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三十九条（节选）　建立处置台账
制度或文件的指定形成与实施阶段
-/
def instrument_d525f3e32ae3_39 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "处置" "台账" "建立" = some true)
theorem rule_d525f3e32ae3_39 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_d525f3e32ae3_39 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "处置" "台账" "建立" = some true := by
  simp [instrument_d525f3e32ae3_39]
example : instrument_d525f3e32ae3_39 true (fun n k _ => some (n == "处置" && k == "台账")) = true := by decide
example : instrument_d525f3e32ae3_39 true (fun _ _ _ => none) = false := by decide
example : instrument_d525f3e32ae3_39 true (fun _ _ _ => some false) = false := by decide
example : instrument_d525f3e32ae3_39 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十八条（节选）　建立资料档案
制度或文件的指定形成与实施阶段
-/
def instrument_4291c2ce2b84_18 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "资料" "档案" "建立" = some true)
theorem rule_4291c2ce2b84_18 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_4291c2ce2b84_18 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "资料" "档案" "建立" = some true := by
  simp [instrument_4291c2ce2b84_18]
example : instrument_4291c2ce2b84_18 true (fun n k _ => some (n == "资料" && k == "档案")) = true := by decide
example : instrument_4291c2ce2b84_18 true (fun _ _ _ => none) = false := by decide
example : instrument_4291c2ce2b84_18 true (fun _ _ _ => some false) = false := by decide
example : instrument_4291c2ce2b84_18 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第二十一条（节选）　执行刑事强制措施
制度或文件的指定形成与实施阶段
-/
def instrument_1c05df9149d2_21 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true)
theorem rule_1c05df9149d2_21 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1c05df9149d2_21 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "刑事强制" "措施" "执行" = some true := by
  simp [instrument_1c05df9149d2_21]
example : instrument_1c05df9149d2_21 true (fun n k _ => some (n == "刑事强制" && k == "措施")) = true := by decide
example : instrument_1c05df9149d2_21 true (fun _ _ _ => none) = false := by decide
example : instrument_1c05df9149d2_21 true (fun _ _ _ => some false) = false := by decide
example : instrument_1c05df9149d2_21 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十六条（节选）　执行相应检测标准
制度或文件的指定形成与实施阶段
-/
def instrument_ba49bb382bdf_26 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "相应检测" "标准" "执行" = some true)
theorem rule_ba49bb382bdf_26 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_ba49bb382bdf_26 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "相应检测" "标准" "执行" = some true := by
  simp [instrument_ba49bb382bdf_26]
example : instrument_ba49bb382bdf_26 true (fun n k _ => some (n == "相应检测" && k == "标准")) = true := by decide
example : instrument_ba49bb382bdf_26 true (fun _ _ _ => none) = false := by decide
example : instrument_ba49bb382bdf_26 true (fun _ _ _ => some false) = false := by decide
example : instrument_ba49bb382bdf_26 false (fun _ _ _ => some true) = false := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第十九条（节选）　执行国家的差别电价制度
制度或文件的指定形成与实施阶段
-/
def instrument_bfb2189f743e_19 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "国家的差别电价" "制度" "执行" = some true)
theorem rule_bfb2189f743e_19 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_bfb2189f743e_19 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "国家的差别电价" "制度" "执行" = some true := by
  simp [instrument_bfb2189f743e_19]
example : instrument_bfb2189f743e_19 true (fun n k _ => some (n == "国家的差别电价" && k == "制度")) = true := by decide
example : instrument_bfb2189f743e_19 true (fun _ _ _ => none) = false := by decide
example : instrument_bfb2189f743e_19 true (fun _ _ _ => some false) = false := by decide
example : instrument_bfb2189f743e_19 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
