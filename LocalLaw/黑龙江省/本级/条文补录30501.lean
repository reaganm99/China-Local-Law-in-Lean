import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第十七条（节选）　法律、行政法规规定的其他情形
兜底项列明的依据及事项类型
-/
def sourceTypes_ff926fcc50f5_17 : List String := ["法律", "行政法规"]
def sourceMatch_ff926fcc50f5_17 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_ff926fcc50f5_17 ∧ relation = "规定的其他情形")
theorem rule_ff926fcc50f5_17 (m v p : Bool) (c r : String) :
    sourceMatch_ff926fcc50f5_17 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ff926fcc50f5_17 ∧ r = "规定的其他情形" := by
  simp [sourceMatch_ff926fcc50f5_17]
example : sourceMatch_ff926fcc50f5_17 true true true "法律" "规定的其他情形" = true := by decide
example : sourceMatch_ff926fcc50f5_17 true true true "行政法规" "规定的其他情形" = true := by decide
example : sourceMatch_ff926fcc50f5_17 true true true "内部工作报告" "规定的其他情形" = false := by decide
example : sourceMatch_ff926fcc50f5_17 true true false "法律" "规定的其他情形" = false := by decide
example : sourceMatch_ff926fcc50f5_17 true false true "行政法规" "规定的其他情形" = false := by decide
example : sourceMatch_ff926fcc50f5_17 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三条（节选）　法律法规规定的其他家庭暴力行为
兜底项列明的依据及事项类型
-/
def sourceTypes_b1f945b5241f_3 : List String := ["法律", "法规"]
def sourceMatch_b1f945b5241f_3 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_b1f945b5241f_3 ∧ relation = "规定的其他家庭暴力行为")
theorem rule_b1f945b5241f_3 (m v p : Bool) (c r : String) :
    sourceMatch_b1f945b5241f_3 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b1f945b5241f_3 ∧ r = "规定的其他家庭暴力行为" := by
  simp [sourceMatch_b1f945b5241f_3]
example : sourceMatch_b1f945b5241f_3 true true true "法律" "规定的其他家庭暴力行为" = true := by decide
example : sourceMatch_b1f945b5241f_3 true true true "法规" "规定的其他家庭暴力行为" = true := by decide
example : sourceMatch_b1f945b5241f_3 true true true "内部工作报告" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_b1f945b5241f_3 true true false "法律" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_b1f945b5241f_3 true false true "法规" "规定的其他家庭暴力行为" = false := by decide
example : sourceMatch_b1f945b5241f_3 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十六条（节选）　法律法规规定的其他庇护救助服务
兜底项列明的依据及事项类型
-/
def sourceTypes_b1f945b5241f_36 : List String := ["法律", "法规"]
def sourceMatch_b1f945b5241f_36 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_b1f945b5241f_36 ∧ relation = "规定的其他庇护救助服务")
theorem rule_b1f945b5241f_36 (m v p : Bool) (c r : String) :
    sourceMatch_b1f945b5241f_36 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_b1f945b5241f_36 ∧ r = "规定的其他庇护救助服务" := by
  simp [sourceMatch_b1f945b5241f_36]
example : sourceMatch_b1f945b5241f_36 true true true "法律" "规定的其他庇护救助服务" = true := by decide
example : sourceMatch_b1f945b5241f_36 true true true "法规" "规定的其他庇护救助服务" = true := by decide
example : sourceMatch_b1f945b5241f_36 true true true "内部工作报告" "规定的其他庇护救助服务" = false := by decide
example : sourceMatch_b1f945b5241f_36 true true false "法律" "规定的其他庇护救助服务" = false := by decide
example : sourceMatch_b1f945b5241f_36 true false true "法规" "规定的其他庇护救助服务" = false := by decide
example : sourceMatch_b1f945b5241f_36 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第十一条（节选）　按照有关法律、法规规定处理
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_0256bb63654b_11 : List String := ["法律", "法规"]
def sourceMatch_0256bb63654b_11 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_0256bb63654b_11 ∧ relation = "按照有关规定处理")
theorem rule_0256bb63654b_11 (m v p : Bool) (c r : String) :
    sourceMatch_0256bb63654b_11 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_0256bb63654b_11 ∧ r = "按照有关规定处理" := by
  simp [sourceMatch_0256bb63654b_11]
example : sourceMatch_0256bb63654b_11 true true true "法律" "按照有关规定处理" = true := by decide
example : sourceMatch_0256bb63654b_11 true true true "法规" "按照有关规定处理" = true := by decide
example : sourceMatch_0256bb63654b_11 true true true "内部工作报告" "按照有关规定处理" = false := by decide
example : sourceMatch_0256bb63654b_11 true true false "法律" "按照有关规定处理" = false := by decide
example : sourceMatch_0256bb63654b_11 true false true "法规" "按照有关规定处理" = false := by decide
example : sourceMatch_0256bb63654b_11 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第一条（节选）　根据有关法律、行政法规
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ba49bb382bdf_1 : List String := ["法律", "行政法规"]
def sourceMatch_ba49bb382bdf_1 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ba49bb382bdf_1 ∧ relation = "根据有关")
theorem rule_ba49bb382bdf_1 (m v p : Bool) (c r : String) :
    sourceMatch_ba49bb382bdf_1 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ba49bb382bdf_1 ∧ r = "根据有关" := by
  simp [sourceMatch_ba49bb382bdf_1]
example : sourceMatch_ba49bb382bdf_1 true true true "法律" "根据有关" = true := by decide
example : sourceMatch_ba49bb382bdf_1 true true true "行政法规" "根据有关" = true := by decide
example : sourceMatch_ba49bb382bdf_1 true true true "内部工作报告" "根据有关" = false := by decide
example : sourceMatch_ba49bb382bdf_1 true true false "法律" "根据有关" = false := by decide
example : sourceMatch_ba49bb382bdf_1 true false true "行政法规" "根据有关" = false := by decide
example : sourceMatch_ba49bb382bdf_1 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第十九条（节选）　依照有关法律、法规的规定执行
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ba49bb382bdf_19 : List String := ["法律", "法规"]
def sourceMatch_ba49bb382bdf_19 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ba49bb382bdf_19 ∧ relation = "依照有关的规定执行")
theorem rule_ba49bb382bdf_19 (m v p : Bool) (c r : String) :
    sourceMatch_ba49bb382bdf_19 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ba49bb382bdf_19 ∧ r = "依照有关的规定执行" := by
  simp [sourceMatch_ba49bb382bdf_19]
example : sourceMatch_ba49bb382bdf_19 true true true "法律" "依照有关的规定执行" = true := by decide
example : sourceMatch_ba49bb382bdf_19 true true true "法规" "依照有关的规定执行" = true := by decide
example : sourceMatch_ba49bb382bdf_19 true true true "内部工作报告" "依照有关的规定执行" = false := by decide
example : sourceMatch_ba49bb382bdf_19 true true false "法律" "依照有关的规定执行" = false := by decide
example : sourceMatch_ba49bb382bdf_19 true false true "法规" "依照有关的规定执行" = false := by decide
example : sourceMatch_ba49bb382bdf_19 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十四条（节选）　依照有关法律、法规的规定
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_ba49bb382bdf_24 : List String := ["法律", "法规"]
def sourceMatch_ba49bb382bdf_24 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_ba49bb382bdf_24 ∧ relation = "依照有关的规定")
theorem rule_ba49bb382bdf_24 (m v p : Bool) (c r : String) :
    sourceMatch_ba49bb382bdf_24 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_ba49bb382bdf_24 ∧ r = "依照有关的规定" := by
  simp [sourceMatch_ba49bb382bdf_24]
example : sourceMatch_ba49bb382bdf_24 true true true "法律" "依照有关的规定" = true := by decide
example : sourceMatch_ba49bb382bdf_24 true true true "法规" "依照有关的规定" = true := by decide
example : sourceMatch_ba49bb382bdf_24 true true true "内部工作报告" "依照有关的规定" = false := by decide
example : sourceMatch_ba49bb382bdf_24 true true false "法律" "依照有关的规定" = false := by decide
example : sourceMatch_ba49bb382bdf_24 true false true "法规" "依照有关的规定" = false := by decide
example : sourceMatch_ba49bb382bdf_24 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第十九条（节选）　法律、法规规定的其他情况
兜底项列明的依据及事项类型
-/
def sourceTypes_2890d68474e8_19 : List String := ["法律", "法规"]
def sourceMatch_2890d68474e8_19 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_2890d68474e8_19 ∧ relation = "规定的其他情况")
theorem rule_2890d68474e8_19 (m v p : Bool) (c r : String) :
    sourceMatch_2890d68474e8_19 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_2890d68474e8_19 ∧ r = "规定的其他情况" := by
  simp [sourceMatch_2890d68474e8_19]
example : sourceMatch_2890d68474e8_19 true true true "法律" "规定的其他情况" = true := by decide
example : sourceMatch_2890d68474e8_19 true true true "法规" "规定的其他情况" = true := by decide
example : sourceMatch_2890d68474e8_19 true true true "内部工作报告" "规定的其他情况" = false := by decide
example : sourceMatch_2890d68474e8_19 true true false "法律" "规定的其他情况" = false := by decide
example : sourceMatch_2890d68474e8_19 true false true "法规" "规定的其他情况" = false := by decide
example : sourceMatch_2890d68474e8_19 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十六条（节选）　法律、行政法规规定的其他材料
兜底项列明的依据及事项类型
-/
def sourceTypes_1ee7c0d77968_16 : List String := ["法律", "行政法规"]
def sourceMatch_1ee7c0d77968_16 (sameMatter versionChecked outsideEnumeration : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ outsideEnumeration = true ∧
    category ∈ sourceTypes_1ee7c0d77968_16 ∧ relation = "规定的其他材料")
theorem rule_1ee7c0d77968_16 (m v p : Bool) (c r : String) :
    sourceMatch_1ee7c0d77968_16 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_1ee7c0d77968_16 ∧ r = "规定的其他材料" := by
  simp [sourceMatch_1ee7c0d77968_16]
example : sourceMatch_1ee7c0d77968_16 true true true "法律" "规定的其他材料" = true := by decide
example : sourceMatch_1ee7c0d77968_16 true true true "行政法规" "规定的其他材料" = true := by decide
example : sourceMatch_1ee7c0d77968_16 true true true "内部工作报告" "规定的其他材料" = false := by decide
example : sourceMatch_1ee7c0d77968_16 true true false "法律" "规定的其他材料" = false := by decide
example : sourceMatch_1ee7c0d77968_16 true false true "行政法规" "规定的其他材料" = false := by decide
example : sourceMatch_1ee7c0d77968_16 true true true "法律" "其他衔接事项" = false := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第三十二条（节选）　依照有关法律、行政法规规定予以处罚
地方分句所引依据的类别与衔接方式
-/
def sourceTypes_37a3203e9b91_32 : List String := ["法律", "行政法规"]
def sourceMatch_37a3203e9b91_32 (sameMatter versionChecked referenceApplies : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ referenceApplies = true ∧
    category ∈ sourceTypes_37a3203e9b91_32 ∧ relation = "依照有关规定予以处罚")
theorem rule_37a3203e9b91_32 (m v p : Bool) (c r : String) :
    sourceMatch_37a3203e9b91_32 m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_37a3203e9b91_32 ∧ r = "依照有关规定予以处罚" := by
  simp [sourceMatch_37a3203e9b91_32]
example : sourceMatch_37a3203e9b91_32 true true true "法律" "依照有关规定予以处罚" = true := by decide
example : sourceMatch_37a3203e9b91_32 true true true "行政法规" "依照有关规定予以处罚" = true := by decide
example : sourceMatch_37a3203e9b91_32 true true true "内部工作报告" "依照有关规定予以处罚" = false := by decide
example : sourceMatch_37a3203e9b91_32 true true false "法律" "依照有关规定予以处罚" = false := by decide
example : sourceMatch_37a3203e9b91_32 true false true "行政法规" "依照有关规定予以处罚" = false := by decide
example : sourceMatch_37a3203e9b91_32 true true true "法律" "其他衔接事项" = false := by decide

end LocalLaw.Supplement
