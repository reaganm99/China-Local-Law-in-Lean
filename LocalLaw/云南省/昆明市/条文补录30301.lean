import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第十九条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_95439ec4bd5f_19 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_95439ec4bd5f_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_95439ec4bd5f_19)
def roleFor_95439ec4bd5f_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_95439ec4bd5f_19 p q e cat then some "原文并列范围" else none
theorem rule_95439ec4bd5f_19 (p q e : Bool) (cat : String) :
    roleFor_95439ec4bd5f_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_95439ec4bd5f_19 := by
  simp [roleFor_95439ec4bd5f_19, inClass_95439ec4bd5f_19, and_assoc]
example : roleFor_95439ec4bd5f_19 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_95439ec4bd5f_19 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_95439ec4bd5f_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_95439ec4bd5f_19 true false false "市人民政府" = none := by decide
example : roleFor_95439ec4bd5f_19 true true true "市人民政府" = none := by decide

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第三十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_6932ab7639aa_35 : List String := ["单位", "个人"]
def inClass_6932ab7639aa_35 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6932ab7639aa_35)
def roleFor_6932ab7639aa_35 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6932ab7639aa_35 p q e cat then some "原文并列范围" else none
theorem rule_6932ab7639aa_35 (p q e : Bool) (cat : String) :
    roleFor_6932ab7639aa_35 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6932ab7639aa_35 := by
  simp [roleFor_6932ab7639aa_35, inClass_6932ab7639aa_35, and_assoc]
example : roleFor_6932ab7639aa_35 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_6932ab7639aa_35 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_6932ab7639aa_35 true true false "未列入的其他类别" = none := by decide
example : roleFor_6932ab7639aa_35 true false false "单位" = none := by decide
example : roleFor_6932ab7639aa_35 true true true "单位" = none := by decide

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第九条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_42ecadf79dfa_9 : List String := ["企业", "事业单位"]
def inClass_42ecadf79dfa_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42ecadf79dfa_9)
def roleFor_42ecadf79dfa_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42ecadf79dfa_9 p q e cat then some "原文并列范围" else none
theorem rule_42ecadf79dfa_9 (p q e : Bool) (cat : String) :
    roleFor_42ecadf79dfa_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42ecadf79dfa_9 := by
  simp [roleFor_42ecadf79dfa_9, inClass_42ecadf79dfa_9, and_assoc]
example : roleFor_42ecadf79dfa_9 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_42ecadf79dfa_9 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_42ecadf79dfa_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_42ecadf79dfa_9 true false false "企业" = none := by decide
example : roleFor_42ecadf79dfa_9 true true true "企业" = none := by decide

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第二十四条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_6603e1f86389_24 : List String := ["组织", "个人"]
def inClass_6603e1f86389_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6603e1f86389_24)
def roleFor_6603e1f86389_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6603e1f86389_24 p q e cat then some "原文并列范围" else none
theorem rule_6603e1f86389_24 (p q e : Bool) (cat : String) :
    roleFor_6603e1f86389_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6603e1f86389_24 := by
  simp [roleFor_6603e1f86389_24, inClass_6603e1f86389_24, and_assoc]
example : roleFor_6603e1f86389_24 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_6603e1f86389_24 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_6603e1f86389_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_6603e1f86389_24 true false false "组织" = none := by decide
example : roleFor_6603e1f86389_24 true true true "组织" = none := by decide

end LocalLaw.Supplement
