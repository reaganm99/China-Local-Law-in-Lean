import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第八条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_c8471662bcb3_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_c8471662bcb3_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_c8471662bcb3_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_c8471662bcb3_8]
example : eligibleReference_c8471662bcb3_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_c8471662bcb3_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_c8471662bcb3_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_c8471662bcb3_8 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第四十一条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_d327951cded6_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_d327951cded6_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_d327951cded6_41 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_d327951cded6_41]
example : eligibleReference_d327951cded6_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_d327951cded6_41 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_d327951cded6_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_d327951cded6_41 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_be3312706a53_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_be3312706a53_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_be3312706a53_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_be3312706a53_10]
example : eligibleReference_be3312706a53_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_be3312706a53_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_be3312706a53_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_be3312706a53_10 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第七条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0f36afe8b8b3_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0f36afe8b8b3_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0f36afe8b8b3_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0f36afe8b8b3_7]
example : eligibleReference_0f36afe8b8b3_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0f36afe8b8b3_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0f36afe8b8b3_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0f36afe8b8b3_7 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第八条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_fe251720b6fc_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_fe251720b6fc_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_fe251720b6fc_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_fe251720b6fc_8]
example : eligibleReference_fe251720b6fc_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_fe251720b6fc_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_fe251720b6fc_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_fe251720b6fc_8 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_0256bb63654b_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_0256bb63654b_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0256bb63654b_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_0256bb63654b_10]
example : eligibleReference_0256bb63654b_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0256bb63654b_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0256bb63654b_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0256bb63654b_10 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第四十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_4c1bc09cc0a7_41 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_4c1bc09cc0a7_41 (category : String) (result : String → String → Option Bool) :
    eligibleReference_4c1bc09cc0a7_41 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_4c1bc09cc0a7_41]
example : eligibleReference_4c1bc09cc0a7_41 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_4c1bc09cc0a7_41 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_4c1bc09cc0a7_41 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_4c1bc09cc0a7_41 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第三条（节选）　依据法律、法规
所引规范类别与依据范围
-/
def eligibleReference_caba268d0afc_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依据" = some true)
theorem rule_caba268d0afc_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_caba268d0afc_3 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依据" = some true := by simp [eligibleReference_caba268d0afc_3]
example : eligibleReference_caba268d0afc_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_caba268d0afc_3 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_caba268d0afc_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_caba268d0afc_3 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十六条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_7e0b5c96dda3_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_7e0b5c96dda3_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_7e0b5c96dda3_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_7e0b5c96dda3_26]
example : eligibleReference_7e0b5c96dda3_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_7e0b5c96dda3_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_7e0b5c96dda3_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_7e0b5c96dda3_26 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十三条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_ba49bb382bdf_23 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_ba49bb382bdf_23 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ba49bb382bdf_23 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_ba49bb382bdf_23]
example : eligibleReference_ba49bb382bdf_23 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ba49bb382bdf_23 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ba49bb382bdf_23 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ba49bb382bdf_23 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_b8b5bce993c6_4 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_b8b5bce993c6_4 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b8b5bce993c6_4 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_b8b5bce993c6_4]
example : eligibleReference_b8b5bce993c6_4 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b8b5bce993c6_4 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b8b5bce993c6_4 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b8b5bce993c6_4 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_2faecfb8e650_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_2faecfb8e650_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2faecfb8e650_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_2faecfb8e650_1]
example : eligibleReference_2faecfb8e650_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2faecfb8e650_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2faecfb8e650_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2faecfb8e650_1 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_3ad135230c5a_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_3ad135230c5a_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_3ad135230c5a_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_3ad135230c5a_10]
example : eligibleReference_3ad135230c5a_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_3ad135230c5a_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_3ad135230c5a_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_3ad135230c5a_10 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十五条（节选）　依照有关法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_37a3203e9b91_15 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true)
theorem rule_37a3203e9b91_15 (category : String) (result : String → String → Option Bool) :
    eligibleReference_37a3203e9b91_15 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_37a3203e9b91_15]
example : eligibleReference_37a3203e9b91_15 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_37a3203e9b91_15 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_37a3203e9b91_15 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_37a3203e9b91_15 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第四十四条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_f772b2d3d01d_44 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_f772b2d3d01d_44 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f772b2d3d01d_44 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_f772b2d3d01d_44]
example : eligibleReference_f772b2d3d01d_44 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f772b2d3d01d_44 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f772b2d3d01d_44 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f772b2d3d01d_44 "法律" (fun _ _ => none) = false := by decide

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百一十九条（节选）　法律、法规、规章
所引规范类别与依据范围
-/
def eligibleReference_0060519ef94d_119 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true)
theorem rule_0060519ef94d_119 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0060519ef94d_119 category result = true ↔ category ∈ ["法律", "法规", "规章"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0060519ef94d_119]
example : eligibleReference_0060519ef94d_119 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0060519ef94d_119 "规章" (fun _ _ => some true) = true := by decide
example : eligibleReference_0060519ef94d_119 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0060519ef94d_119 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
