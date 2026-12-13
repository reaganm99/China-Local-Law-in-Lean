import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十九条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_f57fb986f099_29 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_f57fb986f099_29 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f57fb986f099_29 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_f57fb986f099_29]
example : eligibleReference_f57fb986f099_29 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f57fb986f099_29 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f57fb986f099_29 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f57fb986f099_29 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十五条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_9d2013bf8d66_65 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_9d2013bf8d66_65 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9d2013bf8d66_65 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_9d2013bf8d66_65]
example : eligibleReference_9d2013bf8d66_65 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9d2013bf8d66_65 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9d2013bf8d66_65 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9d2013bf8d66_65 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第二十六条（节选）　法律、法规和国家规定
所引规范类别与依据范围
-/
def eligibleReference_dfb792b14ae0_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true)
theorem rule_dfb792b14ae0_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_dfb792b14ae0_26 category result = true ↔ category ∈ ["法律", "法规", "国家规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_dfb792b14ae0_26]
example : eligibleReference_dfb792b14ae0_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_dfb792b14ae0_26 "国家规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_dfb792b14ae0_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_dfb792b14ae0_26 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十五条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_1328765c49c7_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_1328765c49c7_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1328765c49c7_25 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_1328765c49c7_25]
example : eligibleReference_1328765c49c7_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1328765c49c7_25 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1328765c49c7_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1328765c49c7_25 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第七十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_30fd59594ff7_72 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_30fd59594ff7_72 (category : String) (result : String → String → Option Bool) :
    eligibleReference_30fd59594ff7_72 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_30fd59594ff7_72]
example : eligibleReference_30fd59594ff7_72 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_30fd59594ff7_72 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_30fd59594ff7_72 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_30fd59594ff7_72 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_53d5586fa099_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_53d5586fa099_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_53d5586fa099_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_53d5586fa099_1]
example : eligibleReference_53d5586fa099_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_53d5586fa099_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_53d5586fa099_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_53d5586fa099_1 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第二十条（节选）　法律、法规以及国家和省有关规定
所引规范类别与依据范围
-/
def eligibleReference_53d5586fa099_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家和省有关规定"] ∧ result category "列举范围" = some true)
theorem rule_53d5586fa099_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_53d5586fa099_20 category result = true ↔ category ∈ ["法律", "法规", "国家和省有关规定"] ∧ result category "列举范围" = some true := by simp [eligibleReference_53d5586fa099_20]
example : eligibleReference_53d5586fa099_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_53d5586fa099_20 "国家和省有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_53d5586fa099_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_53d5586fa099_20 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十二条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_65364a9ef3d4_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_65364a9ef3d4_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_65364a9ef3d4_22 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_65364a9ef3d4_22]
example : eligibleReference_65364a9ef3d4_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_65364a9ef3d4_22 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_65364a9ef3d4_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_65364a9ef3d4_22 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十九条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_9058c6e11002_119 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_9058c6e11002_119 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9058c6e11002_119 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_9058c6e11002_119]
example : eligibleReference_9058c6e11002_119 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9058c6e11002_119 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9058c6e11002_119 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9058c6e11002_119 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百二十七条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_9058c6e11002_127 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_9058c6e11002_127 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9058c6e11002_127 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_9058c6e11002_127]
example : eligibleReference_9058c6e11002_127 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9058c6e11002_127 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9058c6e11002_127 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9058c6e11002_127 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百三十二条（节选）　法律、法规、规章规定
所引规范类别与依据范围
-/
def eligibleReference_9058c6e11002_132 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "规定" = some true)
theorem rule_9058c6e11002_132 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9058c6e11002_132 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "规定" = some true := by simp [eligibleReference_9058c6e11002_132]
example : eligibleReference_9058c6e11002_132 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9058c6e11002_132 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_9058c6e11002_132 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9058c6e11002_132 "法律" (fun _ _ => none) = false := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第四十三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b2882868ba6d_43 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b2882868ba6d_43 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b2882868ba6d_43 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b2882868ba6d_43]
example : eligibleReference_b2882868ba6d_43 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b2882868ba6d_43 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b2882868ba6d_43 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b2882868ba6d_43 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
