import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《河北省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286361cb226a
原文节选
第九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_a614a187900b_9 : List String := ["企业", "事业单位"]
def inClass_a614a187900b_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a614a187900b_9)
def roleFor_a614a187900b_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a614a187900b_9 p q e cat then some "原文并列范围" else none
theorem rule_a614a187900b_9 (p q e : Bool) (cat : String) :
    roleFor_a614a187900b_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a614a187900b_9 := by
  simp [roleFor_a614a187900b_9, inClass_a614a187900b_9, and_assoc]
example : roleFor_a614a187900b_9 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_a614a187900b_9 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_a614a187900b_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_a614a187900b_9 true false false "企业" = none := by decide
example : roleFor_a614a187900b_9 true true true "企业" = none := by decide

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第十七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_028a31227bda_17 : List String := ["单位", "个人"]
def inClass_028a31227bda_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_028a31227bda_17)
def roleFor_028a31227bda_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_028a31227bda_17 p q e cat then some "原文并列范围" else none
theorem rule_028a31227bda_17 (p q e : Bool) (cat : String) :
    roleFor_028a31227bda_17 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_028a31227bda_17 := by
  simp [roleFor_028a31227bda_17, inClass_028a31227bda_17, and_assoc]
example : roleFor_028a31227bda_17 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_028a31227bda_17 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_028a31227bda_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_028a31227bda_17 true false false "单位" = none := by decide
example : roleFor_028a31227bda_17 true true true "单位" = none := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二条（节选）　机关、团体、企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_7b8bcce6671f_2 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_7b8bcce6671f_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7b8bcce6671f_2)
def roleFor_7b8bcce6671f_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7b8bcce6671f_2 p q e cat then some "原文并列范围" else none
theorem rule_7b8bcce6671f_2 (p q e : Bool) (cat : String) :
    roleFor_7b8bcce6671f_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7b8bcce6671f_2 := by
  simp [roleFor_7b8bcce6671f_2, inClass_7b8bcce6671f_2, and_assoc]
example : roleFor_7b8bcce6671f_2 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_7b8bcce6671f_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_7b8bcce6671f_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_7b8bcce6671f_2 true false false "机关" = none := by decide
example : roleFor_7b8bcce6671f_2 true true true "机关" = none := by decide

end LocalLaw.Supplement
