import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_3689c9359565_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_3689c9359565_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3689c9359565_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3689c9359565_1]
example : eligibleReference_3689c9359565_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3689c9359565_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3689c9359565_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3689c9359565_1 "法律" (fun _ _ => none) = false := by decide

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第一条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_0f9c5f9df0f8_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0f9c5f9df0f8_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0f9c5f9df0f8_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0f9c5f9df0f8_1]
example : eligibleReference_0f9c5f9df0f8_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0f9c5f9df0f8_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0f9c5f9df0f8_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0f9c5f9df0f8_1 "法律" (fun _ _ => none) = false := by decide

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第一条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_af2fb4a244c4_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_af2fb4a244c4_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_af2fb4a244c4_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_af2fb4a244c4_1]
example : eligibleReference_af2fb4a244c4_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_af2fb4a244c4_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_af2fb4a244c4_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_af2fb4a244c4_1 "法律" (fun _ _ => none) = false := by decide

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五十七条（节选）　法律、行政法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_c9b994ca9f88_57 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true)
theorem rule_c9b994ca9f88_57 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c9b994ca9f88_57 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_c9b994ca9f88_57]
example : eligibleReference_c9b994ca9f88_57 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c9b994ca9f88_57 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c9b994ca9f88_57 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c9b994ca9f88_57 "法律" (fun _ _ => none) = false := by decide

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二十四条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_b4cb86695b0f_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_b4cb86695b0f_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b4cb86695b0f_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_b4cb86695b0f_24]
example : eligibleReference_b4cb86695b0f_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b4cb86695b0f_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b4cb86695b0f_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b4cb86695b0f_24 "法律" (fun _ _ => none) = false := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十七条（节选）　法律、行政法规规定
所引规范类别与依据范围
-/
def eligibleReference_0713ee63705a_67 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true)
theorem rule_0713ee63705a_67 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0713ee63705a_67 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "规定" = some true := by simp [eligibleReference_0713ee63705a_67]
example : eligibleReference_0713ee63705a_67 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0713ee63705a_67 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0713ee63705a_67 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0713ee63705a_67 "法律" (fun _ _ => none) = false := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_a922e41480ae_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_a922e41480ae_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a922e41480ae_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a922e41480ae_1]
example : eligibleReference_a922e41480ae_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a922e41480ae_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a922e41480ae_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a922e41480ae_1 "法律" (fun _ _ => none) = false := by decide

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第四十一条（节选）　遵守有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_31b9e74b77e8_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "遵守有关" = some true)
theorem rule_31b9e74b77e8_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_31b9e74b77e8_41 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "遵守有关" = some true := by simp [eligibleReference_31b9e74b77e8_41]
example : eligibleReference_31b9e74b77e8_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_31b9e74b77e8_41 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_31b9e74b77e8_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_31b9e74b77e8_41 "法律" (fun _ _ => none) = false := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三十条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_f605177db084_30 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_f605177db084_30 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f605177db084_30 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f605177db084_30]
example : eligibleReference_f605177db084_30 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f605177db084_30 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f605177db084_30 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f605177db084_30 "法律" (fun _ _ => none) = false := by decide

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第三十三条（节选）　法律、法规授权
针对授权或禁止的依据核验
-/
def eligibleReference_2575c7f92102_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "授权" = some true)
theorem rule_2575c7f92102_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2575c7f92102_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "授权" = some true := by simp [eligibleReference_2575c7f92102_33]
example : eligibleReference_2575c7f92102_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2575c7f92102_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2575c7f92102_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2575c7f92102_33 "法律" (fun _ _ => none) = false := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第八条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_9542cafb405c_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_9542cafb405c_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9542cafb405c_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_9542cafb405c_8]
example : eligibleReference_9542cafb405c_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9542cafb405c_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9542cafb405c_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9542cafb405c_8 "法律" (fun _ _ => none) = false := by decide

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_cf68aa3299a4_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_cf68aa3299a4_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cf68aa3299a4_3 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_cf68aa3299a4_3]
example : eligibleReference_cf68aa3299a4_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cf68aa3299a4_3 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cf68aa3299a4_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cf68aa3299a4_3 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
