import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第十七条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_03e2e02345c9_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_03e2e02345c9_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_03e2e02345c9_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_03e2e02345c9_17]
example : eligibleReference_03e2e02345c9_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_03e2e02345c9_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_03e2e02345c9_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_03e2e02345c9_17 "法律" (fun _ _ => none) = false := by decide

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第七条（节选）　法律、法规、规章允许
所引规范类别与依据范围
-/
def eligibleReference_b18bf3acba7a_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "允许" = some true)
theorem rule_b18bf3acba7a_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b18bf3acba7a_7 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "允许" = some true := by simp [eligibleReference_b18bf3acba7a_7]
example : eligibleReference_b18bf3acba7a_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b18bf3acba7a_7 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_b18bf3acba7a_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b18bf3acba7a_7 "法律" (fun _ _ => none) = false := by decide

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第十九条（节选）　依照法律、法规
所引规范类别与依据范围
-/
def eligibleReference_858059421c4d_19 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照" = some true)
theorem rule_858059421c4d_19 (category : String) (result : String → String → Option Bool) :
    eligibleReference_858059421c4d_19 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照" = some true := by simp [eligibleReference_858059421c4d_19]
example : eligibleReference_858059421c4d_19 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_858059421c4d_19 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_858059421c4d_19 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_858059421c4d_19 "法律" (fun _ _ => none) = false := by decide

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十七条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_cb02cc99a150_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_cb02cc99a150_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cb02cc99a150_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_cb02cc99a150_17]
example : eligibleReference_cb02cc99a150_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cb02cc99a150_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cb02cc99a150_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cb02cc99a150_17 "法律" (fun _ _ => none) = false := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第三十一条（节选）　按照法律法规
所引规范类别与依据范围
-/
def eligibleReference_feb8921bf9fd_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照" = some true)
theorem rule_feb8921bf9fd_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_feb8921bf9fd_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照" = some true := by simp [eligibleReference_feb8921bf9fd_31]
example : eligibleReference_feb8921bf9fd_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_feb8921bf9fd_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_feb8921bf9fd_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_feb8921bf9fd_31 "法律" (fun _ _ => none) = false := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十六条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_c49cfdfca5ba_76 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_c49cfdfca5ba_76 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c49cfdfca5ba_76 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_c49cfdfca5ba_76]
example : eligibleReference_c49cfdfca5ba_76 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c49cfdfca5ba_76 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c49cfdfca5ba_76 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c49cfdfca5ba_76 "法律" (fun _ _ => none) = false := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第十条（节选）　按照法律法规
所引规范类别与依据范围
-/
def eligibleReference_e3255757ff90_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照" = some true)
theorem rule_e3255757ff90_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e3255757ff90_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照" = some true := by simp [eligibleReference_e3255757ff90_10]
example : eligibleReference_e3255757ff90_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e3255757ff90_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e3255757ff90_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e3255757ff90_10 "法律" (fun _ _ => none) = false := by decide

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十四条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_1547c0c6a78f_24 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_1547c0c6a78f_24 (category : String) (result : String → String → Option Bool) :
    eligibleReference_1547c0c6a78f_24 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_1547c0c6a78f_24]
example : eligibleReference_1547c0c6a78f_24 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_1547c0c6a78f_24 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_1547c0c6a78f_24 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_1547c0c6a78f_24 "法律" (fun _ _ => none) = false := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第四十四条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_6a83c535926b_44 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_6a83c535926b_44 (category : String) (result : String → String → Option Bool) :
    eligibleReference_6a83c535926b_44 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_6a83c535926b_44]
example : eligibleReference_6a83c535926b_44 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_6a83c535926b_44 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_6a83c535926b_44 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_6a83c535926b_44 "法律" (fun _ _ => none) = false := by decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十八条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_cce8bf4aba01_48 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_cce8bf4aba01_48 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cce8bf4aba01_48 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_cce8bf4aba01_48]
example : eligibleReference_cce8bf4aba01_48 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cce8bf4aba01_48 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cce8bf4aba01_48 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cce8bf4aba01_48 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
