import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第二十四条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_e89c8cff8cf9_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_e89c8cff8cf9_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e89c8cff8cf9_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_e89c8cff8cf9_24]
example : eligibleReference_e89c8cff8cf9_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e89c8cff8cf9_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e89c8cff8cf9_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e89c8cff8cf9_24 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_d82efa15a255_14 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_d82efa15a255_14 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d82efa15a255_14 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d82efa15a255_14]
example : eligibleReference_d82efa15a255_14 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d82efa15a255_14 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d82efa15a255_14 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d82efa15a255_14 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_b2205d435db5_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b2205d435db5_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b2205d435db5_4 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b2205d435db5_4]
example : eligibleReference_b2205d435db5_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b2205d435db5_4 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b2205d435db5_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b2205d435db5_4 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十七条（节选）　依据有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_fad502b8d07c_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依据有关" = some true)
theorem rule_fad502b8d07c_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_fad502b8d07c_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依据有关" = some true := by simp [eligibleReference_fad502b8d07c_17]
example : eligibleReference_fad502b8d07c_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_fad502b8d07c_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_fad502b8d07c_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_fad502b8d07c_17 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8fce6ce59e44_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8fce6ce59e44_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8fce6ce59e44_15 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8fce6ce59e44_15]
example : eligibleReference_8fce6ce59e44_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8fce6ce59e44_15 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8fce6ce59e44_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8fce6ce59e44_15 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_4eae8bf072a2_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_4eae8bf072a2_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4eae8bf072a2_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_4eae8bf072a2_10]
example : eligibleReference_4eae8bf072a2_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4eae8bf072a2_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4eae8bf072a2_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4eae8bf072a2_10 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十四条（节选）　依照法律法规
所引规范类别与依据范围
-/
def eligibleReference_0292a1a33743_34 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_0292a1a33743_34 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0292a1a33743_34 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_0292a1a33743_34]
example : eligibleReference_0292a1a33743_34 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0292a1a33743_34 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0292a1a33743_34 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0292a1a33743_34 "法律" (fun _ _ => none) = false := by decide

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第五十三条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_85d358200c7f_53 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_85d358200c7f_53 (category : String) (result : String → String → Option Bool) :
    eligibleReference_85d358200c7f_53 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_85d358200c7f_53]
example : eligibleReference_85d358200c7f_53 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_85d358200c7f_53 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_85d358200c7f_53 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_85d358200c7f_53 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
