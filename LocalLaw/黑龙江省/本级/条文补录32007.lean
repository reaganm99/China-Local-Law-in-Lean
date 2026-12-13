import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三十二条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_1f71c0aa5ab6_32 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_1f71c0aa5ab6_32 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1f71c0aa5ab6_32)
def roleFor_1f71c0aa5ab6_32 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1f71c0aa5ab6_32 p q e cat then some "原文并列范围" else none
theorem rule_1f71c0aa5ab6_32 (p q e : Bool) (cat : String) :
    roleFor_1f71c0aa5ab6_32 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1f71c0aa5ab6_32 := by
  simp [roleFor_1f71c0aa5ab6_32, inClass_1f71c0aa5ab6_32, and_assoc]
example : roleFor_1f71c0aa5ab6_32 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_1f71c0aa5ab6_32 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_1f71c0aa5ab6_32 true true false "未列入的其他类别" = none := by decide
example : roleFor_1f71c0aa5ab6_32 true false false "工会" = none := by decide
example : roleFor_1f71c0aa5ab6_32 true true true "工会" = none := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_6a34983e078d_4 : List String := ["企业", "事业单位"]
def inClass_6a34983e078d_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6a34983e078d_4)
def roleFor_6a34983e078d_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6a34983e078d_4 p q e cat then some "原文并列范围" else none
theorem rule_6a34983e078d_4 (p q e : Bool) (cat : String) :
    roleFor_6a34983e078d_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6a34983e078d_4 := by
  simp [roleFor_6a34983e078d_4, inClass_6a34983e078d_4, and_assoc]
example : roleFor_6a34983e078d_4 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_4 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_6a34983e078d_4 true false false "企业" = none := by decide
example : roleFor_6a34983e078d_4 true true true "企业" = none := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_6a34983e078d_7 : List String := ["企业", "事业单位"]
def inClass_6a34983e078d_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6a34983e078d_7)
def roleFor_6a34983e078d_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6a34983e078d_7 p q e cat then some "原文并列范围" else none
theorem rule_6a34983e078d_7 (p q e : Bool) (cat : String) :
    roleFor_6a34983e078d_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6a34983e078d_7 := by
  simp [roleFor_6a34983e078d_7, inClass_6a34983e078d_7, and_assoc]
example : roleFor_6a34983e078d_7 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_6a34983e078d_7 true false false "企业" = none := by decide
example : roleFor_6a34983e078d_7 true true true "企业" = none := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_6a34983e078d_9 : List String := ["企业", "事业单位"]
def inClass_6a34983e078d_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6a34983e078d_9)
def roleFor_6a34983e078d_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6a34983e078d_9 p q e cat then some "原文并列范围" else none
theorem rule_6a34983e078d_9 (p q e : Bool) (cat : String) :
    roleFor_6a34983e078d_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6a34983e078d_9 := by
  simp [roleFor_6a34983e078d_9, inClass_6a34983e078d_9, and_assoc]
example : roleFor_6a34983e078d_9 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_9 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_6a34983e078d_9 true false false "企业" = none := by decide
example : roleFor_6a34983e078d_9 true true true "企业" = none := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第十四条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_6a34983e078d_14 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_6a34983e078d_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6a34983e078d_14)
def roleFor_6a34983e078d_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6a34983e078d_14 p q e cat then some "原文并列范围" else none
theorem rule_6a34983e078d_14 (p q e : Bool) (cat : String) :
    roleFor_6a34983e078d_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6a34983e078d_14 := by
  simp [roleFor_6a34983e078d_14, inClass_6a34983e078d_14, and_assoc]
example : roleFor_6a34983e078d_14 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_14 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_6a34983e078d_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_6a34983e078d_14 true false false "工会" = none := by decide
example : roleFor_6a34983e078d_14 true true true "工会" = none := by decide

end LocalLaw.Supplement
