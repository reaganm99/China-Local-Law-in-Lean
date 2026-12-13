import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第四条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_2734ba00ba2a_4 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_2734ba00ba2a_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2734ba00ba2a_4)
def roleFor_2734ba00ba2a_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2734ba00ba2a_4 p q e cat then some "原文并列范围" else none
theorem rule_2734ba00ba2a_4 (p q e : Bool) (cat : String) :
    roleFor_2734ba00ba2a_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2734ba00ba2a_4 := by
  simp [roleFor_2734ba00ba2a_4, inClass_2734ba00ba2a_4, and_assoc]
example : roleFor_2734ba00ba2a_4 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_2734ba00ba2a_4 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_2734ba00ba2a_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_2734ba00ba2a_4 true false false "县人民政府" = none := by decide
example : roleFor_2734ba00ba2a_4 true true true "县人民政府" = none := by decide

/- 《四川省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c019699b7dc8
原文节选
第五条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_3aff882d0371_5 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_3aff882d0371_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3aff882d0371_5)
def roleFor_3aff882d0371_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3aff882d0371_5 p q e cat then some "原文并列范围" else none
theorem rule_3aff882d0371_5 (p q e : Bool) (cat : String) :
    roleFor_3aff882d0371_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3aff882d0371_5 := by
  simp [roleFor_3aff882d0371_5, inClass_3aff882d0371_5, and_assoc]
example : roleFor_3aff882d0371_5 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_3aff882d0371_5 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_3aff882d0371_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_3aff882d0371_5 true false false "县人民政府" = none := by decide
example : roleFor_3aff882d0371_5 true true true "县人民政府" = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第九条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_32913db28e93_9 : List String := ["企业", "事业单位"]
def inClass_32913db28e93_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_32913db28e93_9)
def roleFor_32913db28e93_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_32913db28e93_9 p q e cat then some "原文并列范围" else none
theorem rule_32913db28e93_9 (p q e : Bool) (cat : String) :
    roleFor_32913db28e93_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_32913db28e93_9 := by
  simp [roleFor_32913db28e93_9, inClass_32913db28e93_9, and_assoc]
example : roleFor_32913db28e93_9 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_9 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_32913db28e93_9 true false false "企业" = none := by decide
example : roleFor_32913db28e93_9 true true true "企业" = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第十一条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_32913db28e93_11 : List String := ["企业", "事业单位"]
def inClass_32913db28e93_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_32913db28e93_11)
def roleFor_32913db28e93_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_32913db28e93_11 p q e cat then some "原文并列范围" else none
theorem rule_32913db28e93_11 (p q e : Bool) (cat : String) :
    roleFor_32913db28e93_11 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_32913db28e93_11 := by
  simp [roleFor_32913db28e93_11, inClass_32913db28e93_11, and_assoc]
example : roleFor_32913db28e93_11 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_11 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_32913db28e93_11 true false false "企业" = none := by decide
example : roleFor_32913db28e93_11 true true true "企业" = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第二十一条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_32913db28e93_21 : List String := ["企业", "事业单位"]
def inClass_32913db28e93_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_32913db28e93_21)
def roleFor_32913db28e93_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_32913db28e93_21 p q e cat then some "原文并列范围" else none
theorem rule_32913db28e93_21 (p q e : Bool) (cat : String) :
    roleFor_32913db28e93_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_32913db28e93_21 := by
  simp [roleFor_32913db28e93_21, inClass_32913db28e93_21, and_assoc]
example : roleFor_32913db28e93_21 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_21 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_32913db28e93_21 true false false "企业" = none := by decide
example : roleFor_32913db28e93_21 true true true "企业" = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第二十四条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_32913db28e93_24 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_32913db28e93_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_32913db28e93_24)
def roleFor_32913db28e93_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_32913db28e93_24 p q e cat then some "原文并列范围" else none
theorem rule_32913db28e93_24 (p q e : Bool) (cat : String) :
    roleFor_32913db28e93_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_32913db28e93_24 := by
  simp [roleFor_32913db28e93_24, inClass_32913db28e93_24, and_assoc]
example : roleFor_32913db28e93_24 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_24 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_32913db28e93_24 true false false "工会" = none := by decide
example : roleFor_32913db28e93_24 true true true "工会" = none := by decide

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第三十三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_32913db28e93_33 : List String := ["企业", "事业单位"]
def inClass_32913db28e93_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_32913db28e93_33)
def roleFor_32913db28e93_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_32913db28e93_33 p q e cat then some "原文并列范围" else none
theorem rule_32913db28e93_33 (p q e : Bool) (cat : String) :
    roleFor_32913db28e93_33 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_32913db28e93_33 := by
  simp [roleFor_32913db28e93_33, inClass_32913db28e93_33, and_assoc]
example : roleFor_32913db28e93_33 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_33 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_32913db28e93_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_32913db28e93_33 true false false "企业" = none := by decide
example : roleFor_32913db28e93_33 true true true "企业" = none := by decide

end LocalLaw.Supplement
