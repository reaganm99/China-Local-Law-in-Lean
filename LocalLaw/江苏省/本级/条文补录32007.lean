import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第七条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_563c5e062326_7 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_563c5e062326_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_563c5e062326_7)
def roleFor_563c5e062326_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_563c5e062326_7 p q e cat then some "原文并列范围" else none
theorem rule_563c5e062326_7 (p q e : Bool) (cat : String) :
    roleFor_563c5e062326_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_563c5e062326_7 := by
  simp [roleFor_563c5e062326_7, inClass_563c5e062326_7, and_assoc]
example : roleFor_563c5e062326_7 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_563c5e062326_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_563c5e062326_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_563c5e062326_7 true false false "机关" = none := by decide
example : roleFor_563c5e062326_7 true true true "机关" = none := by decide

/- 《江苏省反间谍安全防范工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6
原文节选
第十三条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_563c5e062326_13 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_563c5e062326_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_563c5e062326_13)
def roleFor_563c5e062326_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_563c5e062326_13 p q e cat then some "原文并列范围" else none
theorem rule_563c5e062326_13 (p q e : Bool) (cat : String) :
    roleFor_563c5e062326_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_563c5e062326_13 := by
  simp [roleFor_563c5e062326_13, inClass_563c5e062326_13, and_assoc]
example : roleFor_563c5e062326_13 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_563c5e062326_13 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_563c5e062326_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_563c5e062326_13 true false false "机关" = none := by decide
example : roleFor_563c5e062326_13 true true true "机关" = none := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_3954124550da_17 : List String := ["企业", "事业单位"]
def inClass_3954124550da_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3954124550da_17)
def roleFor_3954124550da_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3954124550da_17 p q e cat then some "原文并列范围" else none
theorem rule_3954124550da_17 (p q e : Bool) (cat : String) :
    roleFor_3954124550da_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3954124550da_17 := by
  simp [roleFor_3954124550da_17, inClass_3954124550da_17, and_assoc]
example : roleFor_3954124550da_17 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_3954124550da_17 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_3954124550da_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_3954124550da_17 true false false "企业" = none := by decide
example : roleFor_3954124550da_17 true true true "企业" = none := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第二十八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_3954124550da_28 : List String := ["企业", "事业单位"]
def inClass_3954124550da_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3954124550da_28)
def roleFor_3954124550da_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3954124550da_28 p q e cat then some "原文并列范围" else none
theorem rule_3954124550da_28 (p q e : Bool) (cat : String) :
    roleFor_3954124550da_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3954124550da_28 := by
  simp [roleFor_3954124550da_28, inClass_3954124550da_28, and_assoc]
example : roleFor_3954124550da_28 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_3954124550da_28 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_3954124550da_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_3954124550da_28 true false false "企业" = none := by decide
example : roleFor_3954124550da_28 true true true "企业" = none := by decide

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第三十三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_3954124550da_33 : List String := ["企业", "事业单位"]
def inClass_3954124550da_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3954124550da_33)
def roleFor_3954124550da_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3954124550da_33 p q e cat then some "原文并列范围" else none
theorem rule_3954124550da_33 (p q e : Bool) (cat : String) :
    roleFor_3954124550da_33 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3954124550da_33 := by
  simp [roleFor_3954124550da_33, inClass_3954124550da_33, and_assoc]
example : roleFor_3954124550da_33 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_3954124550da_33 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_3954124550da_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_3954124550da_33 true false false "企业" = none := by decide
example : roleFor_3954124550da_33 true true true "企业" = none := by decide

/- 《江苏省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a
原文节选
第三十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_3c2745aeaba3_36 : List String := ["单位", "个人"]
def inClass_3c2745aeaba3_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3c2745aeaba3_36)
def roleFor_3c2745aeaba3_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3c2745aeaba3_36 p q e cat then some "原文并列范围" else none
theorem rule_3c2745aeaba3_36 (p q e : Bool) (cat : String) :
    roleFor_3c2745aeaba3_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3c2745aeaba3_36 := by
  simp [roleFor_3c2745aeaba3_36, inClass_3c2745aeaba3_36, and_assoc]
example : roleFor_3c2745aeaba3_36 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_3c2745aeaba3_36 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_3c2745aeaba3_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_3c2745aeaba3_36 true false false "单位" = none := by decide
example : roleFor_3c2745aeaba3_36 true true true "单位" = none := by decide

end LocalLaw.Supplement
