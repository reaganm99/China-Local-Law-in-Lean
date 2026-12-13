import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第八条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_60370634f57d_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_60370634f57d_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_60370634f57d_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_60370634f57d_8]
example : eligibleReference_60370634f57d_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_60370634f57d_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_60370634f57d_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_60370634f57d_8 "法律" (fun _ _ => none) = false := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_40a96db71e92_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_40a96db71e92_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_40a96db71e92_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_40a96db71e92_35]
example : eligibleReference_40a96db71e92_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_40a96db71e92_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_40a96db71e92_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_40a96db71e92_35 "法律" (fun _ _ => none) = false := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第十七条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_fa34ceb6e8d4_17 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_fa34ceb6e8d4_17 (category : String) (result : String → String → Option Bool) :
    eligibleReference_fa34ceb6e8d4_17 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_fa34ceb6e8d4_17]
example : eligibleReference_fa34ceb6e8d4_17 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_fa34ceb6e8d4_17 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_fa34ceb6e8d4_17 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_fa34ceb6e8d4_17 "法律" (fun _ _ => none) = false := by decide

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_a9d6f84a4a88_22 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_a9d6f84a4a88_22 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a9d6f84a4a88_22 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a9d6f84a4a88_22]
example : eligibleReference_a9d6f84a4a88_22 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a9d6f84a4a88_22 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a9d6f84a4a88_22 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a9d6f84a4a88_22 "法律" (fun _ _ => none) = false := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十六条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_b63be49b9f98_46 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_b63be49b9f98_46 (category : String) (result : String → String → Option Bool) :
    eligibleReference_b63be49b9f98_46 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_b63be49b9f98_46]
example : eligibleReference_b63be49b9f98_46 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_b63be49b9f98_46 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_b63be49b9f98_46 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_b63be49b9f98_46 "法律" (fun _ _ => none) = false := by decide

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三条（节选）　依照法律、行政法规和本条例
所引规范类别与依据范围
-/
def eligibleReference_acffbde165ae_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规", "本条例"] ∧ result category "依照" = some true)
theorem rule_acffbde165ae_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_acffbde165ae_3 category result = true ↔ category ∈ ["法律", "行政法规", "本条例"] ∧ result category "依照" = some true := by simp [eligibleReference_acffbde165ae_3]
example : eligibleReference_acffbde165ae_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_acffbde165ae_3 "本条例" (fun _ _ => some true) = true := by decide
example : eligibleReference_acffbde165ae_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_acffbde165ae_3 "法律" (fun _ _ => none) = false := by decide

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第二十六条（节选）　违反法律法规
所引规范类别与依据范围
-/
def eligibleReference_f169fc7964b5_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_f169fc7964b5_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_f169fc7964b5_26 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_f169fc7964b5_26]
example : eligibleReference_f169fc7964b5_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_f169fc7964b5_26 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_f169fc7964b5_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_f169fc7964b5_26 "法律" (fun _ _ => none) = false := by decide

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十六条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_a1d28a3cc3d7_66 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_a1d28a3cc3d7_66 (category : String) (result : String → String → Option Bool) :
    eligibleReference_a1d28a3cc3d7_66 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_a1d28a3cc3d7_66]
example : eligibleReference_a1d28a3cc3d7_66 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_a1d28a3cc3d7_66 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_a1d28a3cc3d7_66 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_a1d28a3cc3d7_66 "法律" (fun _ _ => none) = false := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第二十条（节选）　按照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_5f1c931419f0_20 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true)
theorem rule_5f1c931419f0_20 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5f1c931419f0_20 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "按照有关" = some true := by simp [eligibleReference_5f1c931419f0_20]
example : eligibleReference_5f1c931419f0_20 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5f1c931419f0_20 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5f1c931419f0_20 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5f1c931419f0_20 "法律" (fun _ _ => none) = false := by decide

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十六条（节选）　法律、行政法规
所引规范类别与依据范围
-/
def eligibleReference_ea0d759128f0_26 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true)
theorem rule_ea0d759128f0_26 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ea0d759128f0_26 category result = true ↔ category ∈ ["法律", "行政法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_ea0d759128f0_26]
example : eligibleReference_ea0d759128f0_26 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea0d759128f0_26 "行政法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ea0d759128f0_26 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ea0d759128f0_26 "法律" (fun _ _ => none) = false := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二十五条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_57c160480a31_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_57c160480a31_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_57c160480a31_25 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_57c160480a31_25]
example : eligibleReference_57c160480a31_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_57c160480a31_25 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_57c160480a31_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_57c160480a31_25 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
