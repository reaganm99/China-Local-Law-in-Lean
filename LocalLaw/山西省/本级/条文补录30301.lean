import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_39fb2ca919f5_5 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_39fb2ca919f5_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_39fb2ca919f5_5)
def roleFor_39fb2ca919f5_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_39fb2ca919f5_5 p q e cat then some "原文并列范围" else none
theorem rule_39fb2ca919f5_5 (p q e : Bool) (cat : String) :
    roleFor_39fb2ca919f5_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_39fb2ca919f5_5 := by
  simp [roleFor_39fb2ca919f5_5, inClass_39fb2ca919f5_5, and_assoc]
example : roleFor_39fb2ca919f5_5 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_39fb2ca919f5_5 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_39fb2ca919f5_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_39fb2ca919f5_5 true false false "工会" = none := by decide
example : roleFor_39fb2ca919f5_5 true true true "工会" = none := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第十一条（节选）　人民政府、监察委员会、人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_53cb005f1437_11 : List String := ["人民政府", "监察委员会", "人民法院", "人民检察院"]
def inClass_53cb005f1437_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_53cb005f1437_11)
def roleFor_53cb005f1437_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_53cb005f1437_11 p q e cat then some "原文并列范围" else none
theorem rule_53cb005f1437_11 (p q e : Bool) (cat : String) :
    roleFor_53cb005f1437_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_53cb005f1437_11 := by
  simp [roleFor_53cb005f1437_11, inClass_53cb005f1437_11, and_assoc]
example : roleFor_53cb005f1437_11 true true false "人民政府" = some "原文并列范围" := by decide
example : roleFor_53cb005f1437_11 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_53cb005f1437_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_53cb005f1437_11 true false false "人民政府" = none := by decide
example : roleFor_53cb005f1437_11 true true true "人民政府" = none := by decide

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_4f5332f62436_6 : List String := ["单位", "个人"]
def inClass_4f5332f62436_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4f5332f62436_6)
def roleFor_4f5332f62436_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4f5332f62436_6 p q e cat then some "原文并列范围" else none
theorem rule_4f5332f62436_6 (p q e : Bool) (cat : String) :
    roleFor_4f5332f62436_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4f5332f62436_6 := by
  simp [roleFor_4f5332f62436_6, inClass_4f5332f62436_6, and_assoc]
example : roleFor_4f5332f62436_6 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_4f5332f62436_6 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_4f5332f62436_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_4f5332f62436_6 true false false "单位" = none := by decide
example : roleFor_4f5332f62436_6 true true true "单位" = none := by decide

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第六条（节选）　机关、团体、企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_17149e0ce26b_6 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_17149e0ce26b_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_17149e0ce26b_6)
def roleFor_17149e0ce26b_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_17149e0ce26b_6 p q e cat then some "原文并列范围" else none
theorem rule_17149e0ce26b_6 (p q e : Bool) (cat : String) :
    roleFor_17149e0ce26b_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_17149e0ce26b_6 := by
  simp [roleFor_17149e0ce26b_6, inClass_17149e0ce26b_6, and_assoc]
example : roleFor_17149e0ce26b_6 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_17149e0ce26b_6 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_17149e0ce26b_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_17149e0ce26b_6 true false false "机关" = none := by decide
example : roleFor_17149e0ce26b_6 true true true "机关" = none := by decide

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第十六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_d192356ce639_16 : List String := ["单位", "个人"]
def inClass_d192356ce639_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d192356ce639_16)
def roleFor_d192356ce639_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d192356ce639_16 p q e cat then some "原文并列范围" else none
theorem rule_d192356ce639_16 (p q e : Bool) (cat : String) :
    roleFor_d192356ce639_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d192356ce639_16 := by
  simp [roleFor_d192356ce639_16, inClass_d192356ce639_16, and_assoc]
example : roleFor_d192356ce639_16 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_d192356ce639_16 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_d192356ce639_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_d192356ce639_16 true false false "单位" = none := by decide
example : roleFor_d192356ce639_16 true true true "单位" = none := by decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十九条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_6dd7ebcc7278_19 : List String := ["公民", "法人", "其他组织"]
def inClass_6dd7ebcc7278_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6dd7ebcc7278_19)
def roleFor_6dd7ebcc7278_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6dd7ebcc7278_19 p q e cat then some "原文并列范围" else none
theorem rule_6dd7ebcc7278_19 (p q e : Bool) (cat : String) :
    roleFor_6dd7ebcc7278_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6dd7ebcc7278_19 := by
  simp [roleFor_6dd7ebcc7278_19, inClass_6dd7ebcc7278_19, and_assoc]
example : roleFor_6dd7ebcc7278_19 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_6dd7ebcc7278_19 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_6dd7ebcc7278_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_6dd7ebcc7278_19 true false false "公民" = none := by decide
example : roleFor_6dd7ebcc7278_19 true true true "公民" = none := by decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第四十七条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_ff18f64d3188_47 : List String := ["组织", "个人"]
def inClass_ff18f64d3188_47 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ff18f64d3188_47)
def roleFor_ff18f64d3188_47 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ff18f64d3188_47 p q e cat then some "原文并列范围" else none
theorem rule_ff18f64d3188_47 (p q e : Bool) (cat : String) :
    roleFor_ff18f64d3188_47 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ff18f64d3188_47 := by
  simp [roleFor_ff18f64d3188_47, inClass_ff18f64d3188_47, and_assoc]
example : roleFor_ff18f64d3188_47 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_ff18f64d3188_47 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ff18f64d3188_47 true true false "未列入的其他类别" = none := by decide
example : roleFor_ff18f64d3188_47 true false false "组织" = none := by decide
example : roleFor_ff18f64d3188_47 true true true "组织" = none := by decide

end LocalLaw.Supplement
