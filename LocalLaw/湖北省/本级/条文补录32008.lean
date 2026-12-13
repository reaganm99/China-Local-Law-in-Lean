import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十六条（节选）　禁止任何组织或个人
地方分句所列主体与事项类别
-/
def participants_bed2130fce79_26 : List String := ["组织", "个人"]
def inClass_bed2130fce79_26 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bed2130fce79_26)
def roleFor_bed2130fce79_26 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bed2130fce79_26 p q e cat then some "禁止事项" else none
theorem rule_bed2130fce79_26 (p q e : Bool) (cat : String) :
    roleFor_bed2130fce79_26 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bed2130fce79_26 := by
  simp [roleFor_bed2130fce79_26, inClass_bed2130fce79_26, and_assoc]
example : roleFor_bed2130fce79_26 true true false "组织" = some "禁止事项" := by decide
example : roleFor_bed2130fce79_26 true true false "个人" = some "禁止事项" := by decide
example : roleFor_bed2130fce79_26 true true false "未列入的其他类别" = none := by decide
example : roleFor_bed2130fce79_26 true false false "组织" = none := by decide
example : roleFor_bed2130fce79_26 true true true "组织" = none := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第二十八条（节选）　禁止任何组织或个人
地方分句所列主体与事项类别
-/
def participants_bed2130fce79_28 : List String := ["组织", "个人"]
def inClass_bed2130fce79_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bed2130fce79_28)
def roleFor_bed2130fce79_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bed2130fce79_28 p q e cat then some "禁止事项" else none
theorem rule_bed2130fce79_28 (p q e : Bool) (cat : String) :
    roleFor_bed2130fce79_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bed2130fce79_28 := by
  simp [roleFor_bed2130fce79_28, inClass_bed2130fce79_28, and_assoc]
example : roleFor_bed2130fce79_28 true true false "组织" = some "禁止事项" := by decide
example : roleFor_bed2130fce79_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_bed2130fce79_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_bed2130fce79_28 true false false "组织" = none := by decide
example : roleFor_bed2130fce79_28 true true true "组织" = none := by decide

/- 《湖北省军事设施保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128624ee9215b
原文节选
第三十二条（节选）　单位或个人，可以
地方分句所列主体与事项类别
-/
def participants_bed2130fce79_32 : List String := ["单位", "个人"]
def inClass_bed2130fce79_32 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bed2130fce79_32)
def roleFor_bed2130fce79_32 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bed2130fce79_32 p q e cat then some "可选事项" else none
theorem rule_bed2130fce79_32 (p q e : Bool) (cat : String) :
    roleFor_bed2130fce79_32 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bed2130fce79_32 := by
  simp [roleFor_bed2130fce79_32, inClass_bed2130fce79_32, and_assoc]
example : roleFor_bed2130fce79_32 true true false "单位" = some "可选事项" := by decide
example : roleFor_bed2130fce79_32 true true false "个人" = some "可选事项" := by decide
example : roleFor_bed2130fce79_32 true true false "未列入的其他类别" = none := by decide
example : roleFor_bed2130fce79_32 true false false "单位" = none := by decide
example : roleFor_bed2130fce79_32 true true true "单位" = none := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_fdfd2162f3a1_8 : List String := ["单位", "个人"]
def inClass_fdfd2162f3a1_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fdfd2162f3a1_8)
def roleFor_fdfd2162f3a1_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fdfd2162f3a1_8 p q e cat then some "禁止事项" else none
theorem rule_fdfd2162f3a1_8 (p q e : Bool) (cat : String) :
    roleFor_fdfd2162f3a1_8 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fdfd2162f3a1_8 := by
  simp [roleFor_fdfd2162f3a1_8, inClass_fdfd2162f3a1_8, and_assoc]
example : roleFor_fdfd2162f3a1_8 true true false "单位" = some "禁止事项" := by decide
example : roleFor_fdfd2162f3a1_8 true true false "个人" = some "禁止事项" := by decide
example : roleFor_fdfd2162f3a1_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_fdfd2162f3a1_8 true false false "单位" = none := by decide
example : roleFor_fdfd2162f3a1_8 true true true "单位" = none := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十一条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_fdfd2162f3a1_11 : List String := ["单位", "个人"]
def inClass_fdfd2162f3a1_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fdfd2162f3a1_11)
def roleFor_fdfd2162f3a1_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fdfd2162f3a1_11 p q e cat then some "禁止事项" else none
theorem rule_fdfd2162f3a1_11 (p q e : Bool) (cat : String) :
    roleFor_fdfd2162f3a1_11 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fdfd2162f3a1_11 := by
  simp [roleFor_fdfd2162f3a1_11, inClass_fdfd2162f3a1_11, and_assoc]
example : roleFor_fdfd2162f3a1_11 true true false "单位" = some "禁止事项" := by decide
example : roleFor_fdfd2162f3a1_11 true true false "个人" = some "禁止事项" := by decide
example : roleFor_fdfd2162f3a1_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_fdfd2162f3a1_11 true false false "单位" = none := by decide
example : roleFor_fdfd2162f3a1_11 true true true "单位" = none := by decide

/- 《湖北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285384cb1320
原文节选
第十七条（节选）　单位或者个人，不得
地方分句所列主体与事项类别
-/
def participants_fdfd2162f3a1_17 : List String := ["单位", "个人"]
def inClass_fdfd2162f3a1_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fdfd2162f3a1_17)
def roleFor_fdfd2162f3a1_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fdfd2162f3a1_17 p q e cat then some "禁止事项" else none
theorem rule_fdfd2162f3a1_17 (p q e : Bool) (cat : String) :
    roleFor_fdfd2162f3a1_17 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fdfd2162f3a1_17 := by
  simp [roleFor_fdfd2162f3a1_17, inClass_fdfd2162f3a1_17, and_assoc]
example : roleFor_fdfd2162f3a1_17 true true false "单位" = some "禁止事项" := by decide
example : roleFor_fdfd2162f3a1_17 true true false "个人" = some "禁止事项" := by decide
example : roleFor_fdfd2162f3a1_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_fdfd2162f3a1_17 true false false "单位" = none := by decide
example : roleFor_fdfd2162f3a1_17 true true true "单位" = none := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第十九条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_0a42eeb04ecb_19 : List String := ["单位", "个人"]
def inClass_0a42eeb04ecb_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0a42eeb04ecb_19)
def roleFor_0a42eeb04ecb_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0a42eeb04ecb_19 p q e cat then some "禁止事项" else none
theorem rule_0a42eeb04ecb_19 (p q e : Bool) (cat : String) :
    roleFor_0a42eeb04ecb_19 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0a42eeb04ecb_19 := by
  simp [roleFor_0a42eeb04ecb_19, inClass_0a42eeb04ecb_19, and_assoc]
example : roleFor_0a42eeb04ecb_19 true true false "单位" = some "禁止事项" := by decide
example : roleFor_0a42eeb04ecb_19 true true false "个人" = some "禁止事项" := by decide
example : roleFor_0a42eeb04ecb_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_0a42eeb04ecb_19 true false false "单位" = none := by decide
example : roleFor_0a42eeb04ecb_19 true true true "单位" = none := by decide

/- 《湖北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8c23e3966
原文节选
第二十二条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_0a42eeb04ecb_22 : List String := ["单位", "个人"]
def inClass_0a42eeb04ecb_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0a42eeb04ecb_22)
def roleFor_0a42eeb04ecb_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0a42eeb04ecb_22 p q e cat then some "禁止事项" else none
theorem rule_0a42eeb04ecb_22 (p q e : Bool) (cat : String) :
    roleFor_0a42eeb04ecb_22 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0a42eeb04ecb_22 := by
  simp [roleFor_0a42eeb04ecb_22, inClass_0a42eeb04ecb_22, and_assoc]
example : roleFor_0a42eeb04ecb_22 true true false "单位" = some "禁止事项" := by decide
example : roleFor_0a42eeb04ecb_22 true true false "个人" = some "禁止事项" := by decide
example : roleFor_0a42eeb04ecb_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_0a42eeb04ecb_22 true false false "单位" = none := by decide
example : roleFor_0a42eeb04ecb_22 true true true "单位" = none := by decide

end LocalLaw.Supplement
