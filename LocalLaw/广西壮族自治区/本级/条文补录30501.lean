import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第三十一条（节选）　法律、法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_3caa8f7fb4e6_31 : List String := ["法律", "法规"]
def sourceMatch_3caa8f7fb4e6_31 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_3caa8f7fb4e6_31 ∧ relation = "规定的其他情形")
theorem rule_3caa8f7fb4e6_31 (m v p : Bool) (c r : String) :
    sourceMatch_3caa8f7fb4e6_31 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_3caa8f7fb4e6_31 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_3caa8f7fb4e6_31]
example : sourceMatch_3caa8f7fb4e6_31 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_3caa8f7fb4e6_31 true true true "法规" "规定的其他情形" = true := by decide
example : sourceMatch_3caa8f7fb4e6_31 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_3caa8f7fb4e6_31 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_3caa8f7fb4e6_31 true false true "法规" "规定的其他情形" = false := by decide
example : sourceMatch_3caa8f7fb4e6_31 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十二条（节选）　法律、法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_0725ff15442c_32 : List String := ["法律", "法规"]
def sourceMatch_0725ff15442c_32 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_0725ff15442c_32 ∧ relation = "规定的其他情形")
theorem rule_0725ff15442c_32 (m v p : Bool) (c r : String) :
    sourceMatch_0725ff15442c_32 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0725ff15442c_32 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_0725ff15442c_32]
example : sourceMatch_0725ff15442c_32 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_0725ff15442c_32 true true true "法规" "规定的其他情形" = true := by decide
example : sourceMatch_0725ff15442c_32 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_0725ff15442c_32 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_0725ff15442c_32 true false true "法规" "规定的其他情形" = false := by decide
example : sourceMatch_0725ff15442c_32 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第三十四条（节选）　依照相关法律法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_9d2660b36a4d_34 : List String := ["法律", "法规"]
def sourceMatch_9d2660b36a4d_34 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_9d2660b36a4d_34 ∧ relation = "依照相关的规定")
theorem rule_9d2660b36a4d_34 (m v p : Bool) (c r : String) :
    sourceMatch_9d2660b36a4d_34 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_9d2660b36a4d_34 ∧ r = "依照相关的规定" := by
  simp [sourceMatch_9d2660b36a4d_34]
example : sourceMatch_9d2660b36a4d_34 true true true "法律" "依照相关的规定" = true := by decide
example : sourceMatch_9d2660b36a4d_34 true true true "法规" "依照相关的规定" = true := by decide
example : sourceMatch_9d2660b36a4d_34 true true true "内部工作报告" "依照相关的规定" = false := by decide
example : sourceMatch_9d2660b36a4d_34 true true false "法律" "依照相关的规定" = false := by decide
example : sourceMatch_9d2660b36a4d_34 true false true "法规" "依照相关的规定" = false := by decide
example : sourceMatch_9d2660b36a4d_34 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三条（节选）　法律法规规定的其他家庭暴力行为
兜底项列明的依据及事项类型
-/
def sourceTypes_4857007dc93b_3 : List String := ["法律", "法规"]
def sourceMatch_4857007dc93b_3 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_4857007dc93b_3 ∧ relation = "规定的其他家庭暴力行为")
theorem rule_4857007dc93b_3 (m v p : Bool) (c r : String) :
    sourceMatch_4857007dc93b_3 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4857007dc93b_3 ∧ r = "规定的其他家庭暴力行为" := by
  simp [sourceMatch_4857007dc93b_3]
example : sourceMatch_4857007dc93b_3 true true true "法律" "规定的其他家庭暴力行为" = true := by decide
example : sourceMatch_4857007dc93b_3 true true true "法规" "规定的其他家庭暴力行为" = true := by decide
example : sourceMatch_4857007dc93b_3 true true true "内部工作报告" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_4857007dc93b_3 true true false "法律" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_4857007dc93b_3 true false true "法规" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_4857007dc93b_3 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第二十八条（节选）　法律法规规定的其他庇护救助服务
兜底项列明的依据及事项类型
-/
def sourceTypes_4857007dc93b_28 : List String := ["法律", "法规"]
def sourceMatch_4857007dc93b_28 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_4857007dc93b_28 ∧ relation = "规定的其他庇护救助服务")
theorem rule_4857007dc93b_28 (m v p : Bool) (c r : String) :
    sourceMatch_4857007dc93b_28 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_4857007dc93b_28 ∧ r = "规定的其他庇护救助服务" := by
  simp [sourceMatch_4857007dc93b_28]
example : sourceMatch_4857007dc93b_28 true true true "法律" "规定的其他庇护救助服务" = true := by decide
example : sourceMatch_4857007dc93b_28 true true true "法规" "规定的其他庇护救助服务" = true := by decide
example : sourceMatch_4857007dc93b_28 true true true "内部工作报告" "规定的其他庇护救助服务" = false := by decide
example : sourceMatch_4857007dc93b_28 true true false "法律" "规定的其他庇护救助服务" = false := by decide
example : sourceMatch_4857007dc93b_28 true false true "法规" "规定的其他庇护救助服务" = false := by decide
example : sourceMatch_4857007dc93b_28 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第十九条（节选）　法律、法规规定的其他权利
兜底项列明的依据及事项类型
-/
def sourceTypes_31a6894971ec_19 : List String := ["法律", "法规"]
def sourceMatch_31a6894971ec_19 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_31a6894971ec_19 ∧ relation = "规定的其他权利")
theorem rule_31a6894971ec_19 (m v p : Bool) (c r : String) :
    sourceMatch_31a6894971ec_19 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_31a6894971ec_19 ∧ r = "规定的其他权利" := by
  simp [sourceMatch_31a6894971ec_19]
example : sourceMatch_31a6894971ec_19 true true true "法律" "规定的其他权利" = true := by decide
example : sourceMatch_31a6894971ec_19 true true true "法规" "规定的其他权利" = true := by decide
example : sourceMatch_31a6894971ec_19 true true true "内部工作报告" "规定的其他权利" = false := by decide
example : sourceMatch_31a6894971ec_19 true true false "法律" "规定的其他权利" = false := by decide
example : sourceMatch_31a6894971ec_19 true false true "法规" "规定的其他权利" = false := by decide
example : sourceMatch_31a6894971ec_19 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十条（节选）　法律法规规定的其他材料
兜底项列明的依据及事项类型
-/
def sourceTypes_f0b12360e673_20 : List String := ["法律", "法规"]
def sourceMatch_f0b12360e673_20 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_f0b12360e673_20 ∧ relation = "规定的其他材料")
theorem rule_f0b12360e673_20 (m v p : Bool) (c r : String) :
    sourceMatch_f0b12360e673_20 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_f0b12360e673_20 ∧ r = "规定的其他材料" := by
  simp [sourceMatch_f0b12360e673_20]
example : sourceMatch_f0b12360e673_20 true true true "法律" "规定的其他材料" = true := by decide
example : sourceMatch_f0b12360e673_20 true true true "法规" "规定的其他材料" = true := by decide
example : sourceMatch_f0b12360e673_20 true true true "内部工作报告" "规定的其他材料" = false := by decide
example : sourceMatch_f0b12360e673_20 true true false "法律" "规定的其他材料" = false := by decide
example : sourceMatch_f0b12360e673_20 true false true "法规" "规定的其他材料" = false := by decide
example : sourceMatch_f0b12360e673_20 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十九条（节选）　法律法规禁止的其他危害铁路站车秩序和铁路安全的行为
兜底项列明的依据及事项类型
-/
def sourceTypes_2defe9659d0d_49 : List String := ["法律", "法规"]
def sourceMatch_2defe9659d0d_49 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_2defe9659d0d_49 ∧ relation = "禁止的其他危害铁路站车秩序和铁路安全的行为")
theorem rule_2defe9659d0d_49 (m v p : Bool) (c r : String) :
    sourceMatch_2defe9659d0d_49 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2defe9659d0d_49 ∧ r = "禁止的其他危害铁路站车秩序和铁路安全的行为" := by
  simp [sourceMatch_2defe9659d0d_49]
example : sourceMatch_2defe9659d0d_49 true true true "法律" "禁止的其他危害铁路站车秩序和铁路安全的行为" = true := by decide
example : sourceMatch_2defe9659d0d_49 true true true "法规" "禁止的其他危害铁路站车秩序和铁路安全的行为" = true := by decide
example : sourceMatch_2defe9659d0d_49 true true true "内部工作报告" "禁止的其他危害铁路站车秩序和铁路安全的行为" = false := by decide
example : sourceMatch_2defe9659d0d_49 true true false "法律" "禁止的其他危害铁路站车秩序和铁路安全的行为" = false := by decide
example : sourceMatch_2defe9659d0d_49 true false true "法规" "禁止的其他危害铁路站车秩序和铁路安全的行为" = false := by decide
example : sourceMatch_2defe9659d0d_49 true true true "法律" "其他衔接事项" = false := by decide

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十七条（节选）　法律、法规规定的其他要求
兜底项列明的依据及事项类型
-/
def sourceTypes_a5651f64cedf_27 : List String := ["法律", "法规"]
def sourceMatch_a5651f64cedf_27 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_a5651f64cedf_27 ∧ relation = "规定的其他要求")
theorem rule_a5651f64cedf_27 (m v p : Bool) (c r : String) :
    sourceMatch_a5651f64cedf_27 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_a5651f64cedf_27 ∧ r = "规定的其他要求" := by
  simp [sourceMatch_a5651f64cedf_27]
example : sourceMatch_a5651f64cedf_27 true true true "法律" "规定的其他要求" = true := by decide
example : sourceMatch_a5651f64cedf_27 true true true "法规" "规定的其他要求" = true := by decide
example : sourceMatch_a5651f64cedf_27 true true true "内部工作报告" "规定的其他要求" = false := by decide
example : sourceMatch_a5651f64cedf_27 true true false "法律" "规定的其他要求" = false := by decide
example : sourceMatch_a5651f64cedf_27 true false true "法规" "规定的其他要求" = false := by decide
example : sourceMatch_a5651f64cedf_27 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
