import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十三条（节选）　按照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_402b560b7c07_13 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照" = some true)
theorem rule_402b560b7c07_13 (category : String) (result : String → String → Option Bool) :
    eligibleReference_402b560b7c07_13 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照" = some true := by simp [eligibleReference_402b560b7c07_13]
example : eligibleReference_402b560b7c07_13 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_402b560b7c07_13 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_402b560b7c07_13 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_402b560b7c07_13 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十八条（节选）　按照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_89b834292f78_48 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true)
theorem rule_89b834292f78_48 (category : String) (result : String → String → Option Bool) :
    eligibleReference_89b834292f78_48 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true := by simp [eligibleReference_89b834292f78_48]
example : eligibleReference_89b834292f78_48 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_89b834292f78_48 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_89b834292f78_48 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_89b834292f78_48 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十三条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_291b9d3cfd4d_33 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_291b9d3cfd4d_33 (category : String) (result : String → String → Option Bool) :
    eligibleReference_291b9d3cfd4d_33 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_291b9d3cfd4d_33]
example : eligibleReference_291b9d3cfd4d_33 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_291b9d3cfd4d_33 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_291b9d3cfd4d_33 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_291b9d3cfd4d_33 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十七条（节选）　按照法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_043552042f00_47 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "按照" = some true)
theorem rule_043552042f00_47 (category : String) (result : String → String → Option Bool) :
    eligibleReference_043552042f00_47 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "按照" = some true := by simp [eligibleReference_043552042f00_47]
example : eligibleReference_043552042f00_47 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_043552042f00_47 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_043552042f00_47 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_043552042f00_47 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_6541e4dba106_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_6541e4dba106_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6541e4dba106_1 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6541e4dba106_1]
example : eligibleReference_6541e4dba106_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6541e4dba106_1 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6541e4dba106_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6541e4dba106_1 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第二十三条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_6541e4dba106_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_6541e4dba106_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6541e4dba106_23 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6541e4dba106_23]
example : eligibleReference_6541e4dba106_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6541e4dba106_23 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6541e4dba106_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6541e4dba106_23 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_3b05063f65c1_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_3b05063f65c1_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3b05063f65c1_15 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3b05063f65c1_15]
example : eligibleReference_3b05063f65c1_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3b05063f65c1_15 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3b05063f65c1_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3b05063f65c1_15 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二十六条（节选）　违反法律、法规和规章
所引规范类别与依据范围
-/
def eligibleReference_98fe292538e0_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "违反" = some true)
theorem rule_98fe292538e0_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_98fe292538e0_26 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "违反" = some true := by simp [eligibleReference_98fe292538e0_26]
example : eligibleReference_98fe292538e0_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_98fe292538e0_26 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_98fe292538e0_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_98fe292538e0_26 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第十一条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_21f949f58c39_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_21f949f58c39_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_21f949f58c39_11 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_21f949f58c39_11]
example : eligibleReference_21f949f58c39_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_21f949f58c39_11 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_21f949f58c39_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_21f949f58c39_11 "法律" (fun _ _ => none) = false := by decide

/- 《湖南省烟花爆竹安全生产管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3f3cda9a5539
原文节选
第七条（节选）　根据法律法规
所引规范类别与依据范围
-/
def eligibleReference_7e59aedcfc15_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "根据" = some true)
theorem rule_7e59aedcfc15_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7e59aedcfc15_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "根据" = some true := by simp [eligibleReference_7e59aedcfc15_7]
example : eligibleReference_7e59aedcfc15_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7e59aedcfc15_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7e59aedcfc15_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7e59aedcfc15_7 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
