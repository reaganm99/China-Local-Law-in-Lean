import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第十二条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_71aceb39468a_12 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_71aceb39468a_12 (category : String) (result : String → String → Option Bool) :
    eligibleReference_71aceb39468a_12 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_71aceb39468a_12]
example : eligibleReference_71aceb39468a_12 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_71aceb39468a_12 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_71aceb39468a_12 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_71aceb39468a_12 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8cdc854803cc_10 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8cdc854803cc_10 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8cdc854803cc_10 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8cdc854803cc_10]
example : eligibleReference_8cdc854803cc_10 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8cdc854803cc_10 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8cdc854803cc_10 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8cdc854803cc_10 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第八条（节选）　法律法规规定
所引规范类别与依据范围
-/
def eligibleReference_fcf4b47e77f3_8 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_fcf4b47e77f3_8 (category : String) (result : String → String → Option Bool) :
    eligibleReference_fcf4b47e77f3_8 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_fcf4b47e77f3_8]
example : eligibleReference_fcf4b47e77f3_8 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_fcf4b47e77f3_8 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_fcf4b47e77f3_8 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_fcf4b47e77f3_8 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十九条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_5d58f533b518_49 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_5d58f533b518_49 (category : String) (result : String → String → Option Bool) :
    eligibleReference_5d58f533b518_49 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_5d58f533b518_49]
example : eligibleReference_5d58f533b518_49 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_5d58f533b518_49 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_5d58f533b518_49 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_5d58f533b518_49 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_0f91cdb3f4e2_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0f91cdb3f4e2_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0f91cdb3f4e2_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0f91cdb3f4e2_35]
example : eligibleReference_0f91cdb3f4e2_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0f91cdb3f4e2_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0f91cdb3f4e2_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0f91cdb3f4e2_35 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四十五条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_8786994bacf9_45 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_8786994bacf9_45 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8786994bacf9_45 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_8786994bacf9_45]
example : eligibleReference_8786994bacf9_45 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8786994bacf9_45 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8786994bacf9_45 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8786994bacf9_45 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十四条（节选）　法律、法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_501be4bbe817_34 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_501be4bbe817_34 (category : String) (result : String → String → Option Bool) :
    eligibleReference_501be4bbe817_34 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_501be4bbe817_34]
example : eligibleReference_501be4bbe817_34 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_501be4bbe817_34 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_501be4bbe817_34 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_501be4bbe817_34 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018353d46e4210ae
原文节选
第一条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_63e1be03f22c_1 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_63e1be03f22c_1 (category : String) (result : String → String → Option Bool) :
    eligibleReference_63e1be03f22c_1 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_63e1be03f22c_1]
example : eligibleReference_63e1be03f22c_1 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_63e1be03f22c_1 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_63e1be03f22c_1 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_63e1be03f22c_1 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第三条（节选）　法律和法规
所引规范类别与依据范围
-/
def eligibleReference_e86281f5d44d_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_e86281f5d44d_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_e86281f5d44d_3 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_e86281f5d44d_3]
example : eligibleReference_e86281f5d44d_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_e86281f5d44d_3 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_e86281f5d44d_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_e86281f5d44d_3 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十五条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_0a95932082e7_35 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_0a95932082e7_35 (category : String) (result : String → String → Option Bool) :
    eligibleReference_0a95932082e7_35 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_0a95932082e7_35]
example : eligibleReference_0a95932082e7_35 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a95932082e7_35 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_0a95932082e7_35 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_0a95932082e7_35 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十五条（节选）　法律、法规规定
所引规范类别与依据范围
-/
def eligibleReference_671a464ead47_25 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "规定" = some true)
theorem rule_671a464ead47_25 (category : String) (result : String → String → Option Bool) :
    eligibleReference_671a464ead47_25 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "规定" = some true := by simp [eligibleReference_671a464ead47_25]
example : eligibleReference_671a464ead47_25 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_671a464ead47_25 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_671a464ead47_25 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_671a464ead47_25 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第三十九条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_dfe7bd8f41df_39 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_dfe7bd8f41df_39 (category : String) (result : String → String → Option Bool) :
    eligibleReference_dfe7bd8f41df_39 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_dfe7bd8f41df_39]
example : eligibleReference_dfe7bd8f41df_39 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_dfe7bd8f41df_39 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_dfe7bd8f41df_39 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_dfe7bd8f41df_39 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_dbf913d3f972_3 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_dbf913d3f972_3 (category : String) (result : String → String → Option Bool) :
    eligibleReference_dbf913d3f972_3 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_dbf913d3f972_3]
example : eligibleReference_dbf913d3f972_3 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_dbf913d3f972_3 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_dbf913d3f972_3 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_dbf913d3f972_3 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十九条（节选）　依照有关法律法规
所引规范类别与依据范围
-/
def eligibleReference_8a20a2d4bd7c_59 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_8a20a2d4bd7c_59 (category : String) (result : String → String → Option Bool) :
    eligibleReference_8a20a2d4bd7c_59 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_8a20a2d4bd7c_59]
example : eligibleReference_8a20a2d4bd7c_59 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_8a20a2d4bd7c_59 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_8a20a2d4bd7c_59 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_8a20a2d4bd7c_59 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第四十二条（节选）　依照有关法律、法规
所引规范类别与依据范围
-/
def eligibleReference_23e9330b4222_42 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true)
theorem rule_23e9330b4222_42 (category : String) (result : String → String → Option Bool) :
    eligibleReference_23e9330b4222_42 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "依照有关" = some true := by simp [eligibleReference_23e9330b4222_42]
example : eligibleReference_23e9330b4222_42 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_23e9330b4222_42 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_23e9330b4222_42 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_23e9330b4222_42 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第七条（节选）　法律法规
所引规范类别与依据范围
-/
def eligibleReference_2908167ed3f8_7 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_2908167ed3f8_7 (category : String) (result : String → String → Option Bool) :
    eligibleReference_2908167ed3f8_7 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_2908167ed3f8_7]
example : eligibleReference_2908167ed3f8_7 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_2908167ed3f8_7 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_2908167ed3f8_7 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_2908167ed3f8_7 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十九条（节选）　违反法律、法规
所引规范类别与依据范围
-/
def eligibleReference_ff72401dd178_49 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "违反" = some true)
theorem rule_ff72401dd178_49 (category : String) (result : String → String → Option Bool) :
    eligibleReference_ff72401dd178_49 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "违反" = some true := by simp [eligibleReference_ff72401dd178_49]
example : eligibleReference_ff72401dd178_49 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_ff72401dd178_49 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_ff72401dd178_49 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_ff72401dd178_49 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十一条（节选）　法律、法规
所引规范类别与依据范围
-/
def eligibleReference_cf90d061170f_31 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true)
theorem rule_cf90d061170f_31 (category : String) (result : String → String → Option Bool) :
    eligibleReference_cf90d061170f_31 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "列举范围" = some true := by simp [eligibleReference_cf90d061170f_31]
example : eligibleReference_cf90d061170f_31 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_cf90d061170f_31 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_cf90d061170f_31 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_cf90d061170f_31 "法律" (fun _ _ => none) = false := by decide

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十一条（节选）　法律法规禁止
针对授权或禁止的依据核验
-/
def eligibleReference_9f36dea8153e_11 (category : String) (result : String → String → Option Bool) : Bool :=
  decide (category ∈ ["法律", "法规"] ∧ result category "禁止" = some true)
theorem rule_9f36dea8153e_11 (category : String) (result : String → String → Option Bool) :
    eligibleReference_9f36dea8153e_11 category result = true ↔ category ∈ ["法律", "法规"] ∧ result category "禁止" = some true := by simp [eligibleReference_9f36dea8153e_11]
example : eligibleReference_9f36dea8153e_11 "法律" (fun _ _ => some true) = true := by decide
example : eligibleReference_9f36dea8153e_11 "法规" (fun _ _ => some true) = true := by decide
example : eligibleReference_9f36dea8153e_11 "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_9f36dea8153e_11 "法律" (fun _ _ => none) = false := by decide

end LocalLaw.Supplement
