import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_b046d4df3410_2 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b046d4df3410_2 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b046d4df3410_2 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b046d4df3410_2]
example : eligibleReference_b046d4df3410_2 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b046d4df3410_2 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b046d4df3410_2 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b046d4df3410_2 "法律" (fun _ _ => none) = false := by decide

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第二十四条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_a1b660aa61e4_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_a1b660aa61e4_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a1b660aa61e4_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_a1b660aa61e4_24]
example : eligibleReference_a1b660aa61e4_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a1b660aa61e4_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a1b660aa61e4_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a1b660aa61e4_24 "法律" (fun _ _ => none) = false := by decide

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ca28d14acef3_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_ca28d14acef3_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ca28d14acef3_4 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ca28d14acef3_4]
example : eligibleReference_ca28d14acef3_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ca28d14acef3_4 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ca28d14acef3_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ca28d14acef3_4 "法律" (fun _ _ => none) = false := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第九条（节选）　违反法律法规
所引规范类别与依据范围
-/
def eligibleReference_112288aac7f6_9 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_112288aac7f6_9 (category : String) (result : String → String → Option Bool) :
    eligibleReference_112288aac7f6_9 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_112288aac7f6_9]
example : eligibleReference_112288aac7f6_9 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_112288aac7f6_9 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_112288aac7f6_9 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_112288aac7f6_9 "法律" (fun _ _ => none) = false := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十一条（节选）　符合法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ea681ae97780_21 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "符合" = some true)
theorem rule_ea681ae97780_21 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ea681ae97780_21 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "符合" = some true := by simp [eligibleReference_ea681ae97780_21]
example : eligibleReference_ea681ae97780_21 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea681ae97780_21 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea681ae97780_21 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ea681ae97780_21 "法律" (fun _ _ => none) = false := by decide

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第七条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_6ad3129aa173_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_6ad3129aa173_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6ad3129aa173_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_6ad3129aa173_7]
example : eligibleReference_6ad3129aa173_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6ad3129aa173_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6ad3129aa173_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6ad3129aa173_7 "法律" (fun _ _ => none) = false := by decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十三条（节选）　依照法律、法规和国家有关规定
所引规范类别与依据范围
-/
def eligibleReference_71b23470f524_13 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照" = some true)
theorem rule_71b23470f524_13 (category : String) (result : String → String → Option Bool) :
    eligibleReference_71b23470f524_13 category result = true ↔ category ∈ ["法律", "法规", "国家有关规定"] ∧ result category "依照" = some true := by simp [eligibleReference_71b23470f524_13]
example : eligibleReference_71b23470f524_13 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_71b23470f524_13 "国家有关规定" (fun _ _ => some true) = true := by decide
example : eligibleReference_71b23470f524_13 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_71b23470f524_13 "法律" (fun _ _ => none) = false := by decide

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第十二条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_60bfad2c2212_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_60bfad2c2212_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_60bfad2c2212_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_60bfad2c2212_12]
example : eligibleReference_60bfad2c2212_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_60bfad2c2212_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_60bfad2c2212_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_60bfad2c2212_12 "法律" (fun _ _ => none) = false := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第五十二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_c4ae13643224_52 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_c4ae13643224_52 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c4ae13643224_52 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c4ae13643224_52]
example : eligibleReference_c4ae13643224_52 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c4ae13643224_52 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c4ae13643224_52 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c4ae13643224_52 "法律" (fun _ _ => none) = false := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第五十三条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_c4ae13643224_53 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_c4ae13643224_53 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c4ae13643224_53 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_c4ae13643224_53]
example : eligibleReference_c4ae13643224_53 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c4ae13643224_53 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c4ae13643224_53 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c4ae13643224_53 "法律" (fun _ _ => none) = false := by decide

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十六条（节选）　按照相关法律法规
所引规范类别与依据范围
-/
def eligibleReference_b4a055744cc3_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照相关" = some true)
theorem rule_b4a055744cc3_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b4a055744cc3_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照相关" = some true := by simp [eligibleReference_b4a055744cc3_26]
example : eligibleReference_b4a055744cc3_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b4a055744cc3_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b4a055744cc3_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b4a055744cc3_26 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
