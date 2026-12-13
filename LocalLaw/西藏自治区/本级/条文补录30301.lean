import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十六条（节选）　人民法院和人民检察院
按并列称谓核对人员和机关范围
-/
def participants_015693da6be6_16 : List String := ["人民法院", "人民检察院"]
def inClass_015693da6be6_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_015693da6be6_16)
def roleFor_015693da6be6_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_015693da6be6_16 p q e cat then some "原文并列范围" else none
theorem rule_015693da6be6_16 (p q e : Bool) (cat : String) :
    roleFor_015693da6be6_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_015693da6be6_16 := by
  simp [roleFor_015693da6be6_16, inClass_015693da6be6_16, and_assoc]
example : roleFor_015693da6be6_16 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_015693da6be6_16 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_015693da6be6_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_015693da6be6_16 true false false "人民法院" = none := by decide
example : roleFor_015693da6be6_16 true true true "人民法院" = none := by decide

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十六条（节选）　人民法院和人民检察院
按并列称谓核对人员和机关范围
-/
def participants_f30a440b444a_16 : List String := ["人民法院", "人民检察院"]
def inClass_f30a440b444a_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f30a440b444a_16)
def roleFor_f30a440b444a_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f30a440b444a_16 p q e cat then some "原文并列范围" else none
theorem rule_f30a440b444a_16 (p q e : Bool) (cat : String) :
    roleFor_f30a440b444a_16 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f30a440b444a_16 := by
  simp [roleFor_f30a440b444a_16, inClass_f30a440b444a_16, and_assoc]
example : roleFor_f30a440b444a_16 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_f30a440b444a_16 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_f30a440b444a_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_f30a440b444a_16 true false false "人民法院" = none := by decide
example : roleFor_f30a440b444a_16 true true true "人民法院" = none := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_9996afb87eda_4 : List String := ["单位", "个人"]
def inClass_9996afb87eda_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9996afb87eda_4)
def roleFor_9996afb87eda_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9996afb87eda_4 p q e cat then some "原文并列范围" else none
theorem rule_9996afb87eda_4 (p q e : Bool) (cat : String) :
    roleFor_9996afb87eda_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9996afb87eda_4 := by
  simp [roleFor_9996afb87eda_4, inClass_9996afb87eda_4, and_assoc]
example : roleFor_9996afb87eda_4 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_9996afb87eda_4 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9996afb87eda_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_9996afb87eda_4 true false false "单位" = none := by decide
example : roleFor_9996afb87eda_4 true true true "单位" = none := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第五条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_9996afb87eda_5 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_9996afb87eda_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9996afb87eda_5)
def roleFor_9996afb87eda_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9996afb87eda_5 p q e cat then some "原文并列范围" else none
theorem rule_9996afb87eda_5 (p q e : Bool) (cat : String) :
    roleFor_9996afb87eda_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9996afb87eda_5 := by
  simp [roleFor_9996afb87eda_5, inClass_9996afb87eda_5, and_assoc]
example : roleFor_9996afb87eda_5 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_9996afb87eda_5 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_9996afb87eda_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_9996afb87eda_5 true false false "乡人民政府" = none := by decide
example : roleFor_9996afb87eda_5 true true true "乡人民政府" = none := by decide

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十四条（节选）　企业和事业单位
按并列称谓核对人员和机关范围
-/
def participants_e2d48b415f45_24 : List String := ["企业", "事业单位"]
def inClass_e2d48b415f45_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e2d48b415f45_24)
def roleFor_e2d48b415f45_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e2d48b415f45_24 p q e cat then some "原文并列范围" else none
theorem rule_e2d48b415f45_24 (p q e : Bool) (cat : String) :
    roleFor_e2d48b415f45_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e2d48b415f45_24 := by
  simp [roleFor_e2d48b415f45_24, inClass_e2d48b415f45_24, and_assoc]
example : roleFor_e2d48b415f45_24 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_e2d48b415f45_24 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_e2d48b415f45_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_e2d48b415f45_24 true false false "企业" = none := by decide
example : roleFor_e2d48b415f45_24 true true true "企业" = none := by decide

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十一条（节选）　组织和个人，给予表彰
地方分句所列主体与事项类别
-/
def participants_b7d1c1323c52_11 : List String := ["组织", "个人"]
def inClass_b7d1c1323c52_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b7d1c1323c52_11)
def roleFor_b7d1c1323c52_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b7d1c1323c52_11 p q e cat then some "表彰对象" else none
theorem rule_b7d1c1323c52_11 (p q e : Bool) (cat : String) :
    roleFor_b7d1c1323c52_11 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b7d1c1323c52_11 := by
  simp [roleFor_b7d1c1323c52_11, inClass_b7d1c1323c52_11, and_assoc]
example : roleFor_b7d1c1323c52_11 true true false "组织" = some "表彰对象" := by decide
example : roleFor_b7d1c1323c52_11 true true false "个人" = some "表彰对象" := by decide
example : roleFor_b7d1c1323c52_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_b7d1c1323c52_11 true false false "组织" = none := by decide
example : roleFor_b7d1c1323c52_11 true true true "组织" = none := by decide

end LocalLaw.Supplement
