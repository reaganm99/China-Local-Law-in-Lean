import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第五条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_3e6731c08208_5 : List String := ["单位", "个人"]
def inClass_3e6731c08208_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3e6731c08208_5)
def roleFor_3e6731c08208_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3e6731c08208_5 p q e cat then some "应办事项" else none
theorem rule_3e6731c08208_5 (p q e : Bool) (cat : String) :
    roleFor_3e6731c08208_5 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3e6731c08208_5 := by
  simp [roleFor_3e6731c08208_5, inClass_3e6731c08208_5, and_assoc]
example : roleFor_3e6731c08208_5 true true false "单位" = some "应办事项" := by decide
example : roleFor_3e6731c08208_5 true true false "个人" = some "应办事项" := by decide
example : roleFor_3e6731c08208_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_3e6731c08208_5 true false false "单位" = none := by decide
example : roleFor_3e6731c08208_5 true true true "单位" = none := by decide

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_4857007dc93b_10 : List String := ["单位", "个人"]
def inClass_4857007dc93b_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4857007dc93b_10)
def roleFor_4857007dc93b_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4857007dc93b_10 p q e cat then some "原文并列范围" else none
theorem rule_4857007dc93b_10 (p q e : Bool) (cat : String) :
    roleFor_4857007dc93b_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4857007dc93b_10 := by
  simp [roleFor_4857007dc93b_10, inClass_4857007dc93b_10, and_assoc]
example : roleFor_4857007dc93b_10 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_4857007dc93b_10 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_4857007dc93b_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_4857007dc93b_10 true false false "单位" = none := by decide
example : roleFor_4857007dc93b_10 true true true "单位" = none := by decide

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十五条（节选）　法人和非法人组织
按并列称谓核对人员和机关范围
-/
def participants_78b8edc354ce_45 : List String := ["法人", "非法人组织"]
def inClass_78b8edc354ce_45 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_78b8edc354ce_45)
def roleFor_78b8edc354ce_45 (p q e : Bool) (cat : String) : Option String :=
  if inClass_78b8edc354ce_45 p q e cat then some "原文并列范围" else none
theorem rule_78b8edc354ce_45 (p q e : Bool) (cat : String) :
    roleFor_78b8edc354ce_45 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_78b8edc354ce_45 := by
  simp [roleFor_78b8edc354ce_45, inClass_78b8edc354ce_45, and_assoc]
example : roleFor_78b8edc354ce_45 true true false "法人" = some "原文并列范围" := by decide
example : roleFor_78b8edc354ce_45 true true false "非法人组织" = some "原文并列范围" := by decide
example : roleFor_78b8edc354ce_45 true true false "未列入的其他类别" = none := by decide
example : roleFor_78b8edc354ce_45 true false false "法人" = none := by decide
example : roleFor_78b8edc354ce_45 true true true "法人" = none := by decide

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_dc5ccb12a94a_4 : List String := ["企业", "事业单位"]
def inClass_dc5ccb12a94a_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dc5ccb12a94a_4)
def roleFor_dc5ccb12a94a_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dc5ccb12a94a_4 p q e cat then some "原文并列范围" else none
theorem rule_dc5ccb12a94a_4 (p q e : Bool) (cat : String) :
    roleFor_dc5ccb12a94a_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dc5ccb12a94a_4 := by
  simp [roleFor_dc5ccb12a94a_4, inClass_dc5ccb12a94a_4, and_assoc]
example : roleFor_dc5ccb12a94a_4 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_dc5ccb12a94a_4 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_dc5ccb12a94a_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_dc5ccb12a94a_4 true false false "企业" = none := by decide
example : roleFor_dc5ccb12a94a_4 true true true "企业" = none := by decide

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第十二条（节选）　组织和个人不得
地方分句所列主体与事项类别
-/
def participants_7bc53df7de51_12 : List String := ["组织", "个人"]
def inClass_7bc53df7de51_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7bc53df7de51_12)
def roleFor_7bc53df7de51_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7bc53df7de51_12 p q e cat then some "禁止事项" else none
theorem rule_7bc53df7de51_12 (p q e : Bool) (cat : String) :
    roleFor_7bc53df7de51_12 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7bc53df7de51_12 := by
  simp [roleFor_7bc53df7de51_12, inClass_7bc53df7de51_12, and_assoc]
example : roleFor_7bc53df7de51_12 true true false "组织" = some "禁止事项" := by decide
example : roleFor_7bc53df7de51_12 true true false "个人" = some "禁止事项" := by decide
example : roleFor_7bc53df7de51_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_7bc53df7de51_12 true false false "组织" = none := by decide
example : roleFor_7bc53df7de51_12 true true true "组织" = none := by decide

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十七条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_54b7a84fb807_67 : List String := ["公民", "法人", "其他组织"]
def inClass_54b7a84fb807_67 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_54b7a84fb807_67)
def roleFor_54b7a84fb807_67 (p q e : Bool) (cat : String) : Option String :=
  if inClass_54b7a84fb807_67 p q e cat then some "原文并列范围" else none
theorem rule_54b7a84fb807_67 (p q e : Bool) (cat : String) :
    roleFor_54b7a84fb807_67 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_54b7a84fb807_67 := by
  simp [roleFor_54b7a84fb807_67, inClass_54b7a84fb807_67, and_assoc]
example : roleFor_54b7a84fb807_67 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_54b7a84fb807_67 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_54b7a84fb807_67 true true false "未列入的其他类别" = none := by decide
example : roleFor_54b7a84fb807_67 true false false "公民" = none := by decide
example : roleFor_54b7a84fb807_67 true true true "公民" = none := by decide

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_7fb4ee274020_34 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_7fb4ee274020_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7fb4ee274020_34)
def roleFor_7fb4ee274020_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7fb4ee274020_34 p q e cat then some "原文并列范围" else none
theorem rule_7fb4ee274020_34 (p q e : Bool) (cat : String) :
    roleFor_7fb4ee274020_34 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7fb4ee274020_34 := by
  simp [roleFor_7fb4ee274020_34, inClass_7fb4ee274020_34, and_assoc]
example : roleFor_7fb4ee274020_34 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_7fb4ee274020_34 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_7fb4ee274020_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_7fb4ee274020_34 true false false "乡人民政府" = none := by decide
example : roleFor_7fb4ee274020_34 true true true "乡人民政府" = none := by decide

end LocalLaw.Supplement
