import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第八条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_09fa367ed826_8 : List String := ["组织", "个人"]
def inClass_09fa367ed826_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_09fa367ed826_8)
def roleFor_09fa367ed826_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_09fa367ed826_8 p q e cat then some "原文并列范围" else none
theorem rule_09fa367ed826_8 (p q e : Bool) (cat : String) :
    roleFor_09fa367ed826_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_09fa367ed826_8 := by
  simp [roleFor_09fa367ed826_8, inClass_09fa367ed826_8, and_assoc]
example : roleFor_09fa367ed826_8 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_09fa367ed826_8 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_09fa367ed826_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_09fa367ed826_8 true false false "组织" = none := by decide
example : roleFor_09fa367ed826_8 true true true "组织" = none := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_ff7f1656ee46_20 : List String := ["企业", "事业单位"]
def inClass_ff7f1656ee46_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ff7f1656ee46_20)
def roleFor_ff7f1656ee46_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ff7f1656ee46_20 p q e cat then some "原文并列范围" else none
theorem rule_ff7f1656ee46_20 (p q e : Bool) (cat : String) :
    roleFor_ff7f1656ee46_20 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ff7f1656ee46_20 := by
  simp [roleFor_ff7f1656ee46_20, inClass_ff7f1656ee46_20, and_assoc]
example : roleFor_ff7f1656ee46_20 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_ff7f1656ee46_20 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_ff7f1656ee46_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_ff7f1656ee46_20 true false false "企业" = none := by decide
example : roleFor_ff7f1656ee46_20 true true true "企业" = none := by decide

end LocalLaw.Supplement
