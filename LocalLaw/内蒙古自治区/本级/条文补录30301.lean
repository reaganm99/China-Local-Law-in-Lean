import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第九条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_1ae0a7d47f2d_9 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_1ae0a7d47f2d_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ae0a7d47f2d_9)
def roleFor_1ae0a7d47f2d_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ae0a7d47f2d_9 p q e cat then some "原文并列范围" else none
theorem rule_1ae0a7d47f2d_9 (p q e : Bool) (cat : String) :
    roleFor_1ae0a7d47f2d_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ae0a7d47f2d_9 := by
  simp [roleFor_1ae0a7d47f2d_9, inClass_1ae0a7d47f2d_9, and_assoc]
example : roleFor_1ae0a7d47f2d_9 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_1ae0a7d47f2d_9 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_1ae0a7d47f2d_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ae0a7d47f2d_9 true false false "工会" = none := by decide
example : roleFor_1ae0a7d47f2d_9 true true true "工会" = none := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第六条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_f5708e579131_6 : List String := ["单位", "个人"]
def inClass_f5708e579131_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f5708e579131_6)
def roleFor_f5708e579131_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f5708e579131_6 p q e cat then some "原文并列范围" else none
theorem rule_f5708e579131_6 (p q e : Bool) (cat : String) :
    roleFor_f5708e579131_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f5708e579131_6 := by
  simp [roleFor_f5708e579131_6, inClass_f5708e579131_6, and_assoc]
example : roleFor_f5708e579131_6 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_f5708e579131_6 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_f5708e579131_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_f5708e579131_6 true false false "单位" = none := by decide
example : roleFor_f5708e579131_6 true true true "单位" = none := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第九条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_5ece0de69ede_9 : List String := ["组织", "个人"]
def inClass_5ece0de69ede_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5ece0de69ede_9)
def roleFor_5ece0de69ede_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5ece0de69ede_9 p q e cat then some "原文并列范围" else none
theorem rule_5ece0de69ede_9 (p q e : Bool) (cat : String) :
    roleFor_5ece0de69ede_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5ece0de69ede_9 := by
  simp [roleFor_5ece0de69ede_9, inClass_5ece0de69ede_9, and_assoc]
example : roleFor_5ece0de69ede_9 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_5ece0de69ede_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_5ece0de69ede_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_5ece0de69ede_9 true false false "组织" = none := by decide
example : roleFor_5ece0de69ede_9 true true true "组织" = none := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第二十四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_5ece0de69ede_24 : List String := ["单位", "个人"]
def inClass_5ece0de69ede_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5ece0de69ede_24)
def roleFor_5ece0de69ede_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5ece0de69ede_24 p q e cat then some "禁止事项" else none
theorem rule_5ece0de69ede_24 (p q e : Bool) (cat : String) :
    roleFor_5ece0de69ede_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5ece0de69ede_24 := by
  simp [roleFor_5ece0de69ede_24, inClass_5ece0de69ede_24, and_assoc]
example : roleFor_5ece0de69ede_24 true true false "单位" = some "禁止事项" := by decide
example : roleFor_5ece0de69ede_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_5ece0de69ede_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_5ece0de69ede_24 true false false "单位" = none := by decide
example : roleFor_5ece0de69ede_24 true true true "单位" = none := by decide

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第二十九条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_ac0b4c0a419e_29 : List String := ["人民法院", "人民检察院"]
def inClass_ac0b4c0a419e_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ac0b4c0a419e_29)
def roleFor_ac0b4c0a419e_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ac0b4c0a419e_29 p q e cat then some "原文并列范围" else none
theorem rule_ac0b4c0a419e_29 (p q e : Bool) (cat : String) :
    roleFor_ac0b4c0a419e_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ac0b4c0a419e_29 := by
  simp [roleFor_ac0b4c0a419e_29, inClass_ac0b4c0a419e_29, and_assoc]
example : roleFor_ac0b4c0a419e_29 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_ac0b4c0a419e_29 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_ac0b4c0a419e_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_ac0b4c0a419e_29 true false false "人民法院" = none := by decide
example : roleFor_ac0b4c0a419e_29 true true true "人民法院" = none := by decide

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十二条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_f543a1a9dfc6_42 : List String := ["企业", "事业单位"]
def inClass_f543a1a9dfc6_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f543a1a9dfc6_42)
def roleFor_f543a1a9dfc6_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f543a1a9dfc6_42 p q e cat then some "原文并列范围" else none
theorem rule_f543a1a9dfc6_42 (p q e : Bool) (cat : String) :
    roleFor_f543a1a9dfc6_42 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f543a1a9dfc6_42 := by
  simp [roleFor_f543a1a9dfc6_42, inClass_f543a1a9dfc6_42, and_assoc]
example : roleFor_f543a1a9dfc6_42 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_f543a1a9dfc6_42 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_f543a1a9dfc6_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_f543a1a9dfc6_42 true false false "企业" = none := by decide
example : roleFor_f543a1a9dfc6_42 true true true "企业" = none := by decide

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第五十条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_96cd3e3aa08c_50 : List String := ["村民委员会", "居民委员会"]
def inClass_96cd3e3aa08c_50 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_96cd3e3aa08c_50)
def roleFor_96cd3e3aa08c_50 (p q e : Bool) (cat : String) : Option String :=
  if inClass_96cd3e3aa08c_50 p q e cat then some "原文并列范围" else none
theorem rule_96cd3e3aa08c_50 (p q e : Bool) (cat : String) :
    roleFor_96cd3e3aa08c_50 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_96cd3e3aa08c_50 := by
  simp [roleFor_96cd3e3aa08c_50, inClass_96cd3e3aa08c_50, and_assoc]
example : roleFor_96cd3e3aa08c_50 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_96cd3e3aa08c_50 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_96cd3e3aa08c_50 true true false "未列入的其他类别" = none := by decide
example : roleFor_96cd3e3aa08c_50 true false false "村民委员会" = none := by decide
example : roleFor_96cd3e3aa08c_50 true true true "村民委员会" = none := by decide

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_2f8fc2b24433_7 : List String := ["企业", "事业单位"]
def inClass_2f8fc2b24433_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2f8fc2b24433_7)
def roleFor_2f8fc2b24433_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2f8fc2b24433_7 p q e cat then some "原文并列范围" else none
theorem rule_2f8fc2b24433_7 (p q e : Bool) (cat : String) :
    roleFor_2f8fc2b24433_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2f8fc2b24433_7 := by
  simp [roleFor_2f8fc2b24433_7, inClass_2f8fc2b24433_7, and_assoc]
example : roleFor_2f8fc2b24433_7 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_2f8fc2b24433_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_2f8fc2b24433_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_2f8fc2b24433_7 true false false "企业" = none := by decide
example : roleFor_2f8fc2b24433_7 true true true "企业" = none := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第十六条（节选）　单位或者个人，不得
地方分句所列主体与事项类别
-/
def participants_cf1ce8b61574_16 : List String := ["单位", "个人"]
def inClass_cf1ce8b61574_16 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_cf1ce8b61574_16)
def roleFor_cf1ce8b61574_16 (p q e : Bool) (cat : String) : Option String :=
  if inClass_cf1ce8b61574_16 p q e cat then some "禁止事项" else none
theorem rule_cf1ce8b61574_16 (p q e : Bool) (cat : String) :
    roleFor_cf1ce8b61574_16 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_cf1ce8b61574_16 := by
  simp [roleFor_cf1ce8b61574_16, inClass_cf1ce8b61574_16, and_assoc]
example : roleFor_cf1ce8b61574_16 true true false "单位" = some "禁止事项" := by decide
example : roleFor_cf1ce8b61574_16 true true false "个人" = some "禁止事项" := by decide
example : roleFor_cf1ce8b61574_16 true true false "未列入的其他类别" = none := by decide
example : roleFor_cf1ce8b61574_16 true false false "单位" = none := by decide
example : roleFor_cf1ce8b61574_16 true true true "单位" = none := by decide

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第六条（节选）　监察委员会、人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_e5e4a3629762_6 : List String := ["监察委员会", "人民法院", "人民检察院"]
def inClass_e5e4a3629762_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e5e4a3629762_6)
def roleFor_e5e4a3629762_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e5e4a3629762_6 p q e cat then some "原文并列范围" else none
theorem rule_e5e4a3629762_6 (p q e : Bool) (cat : String) :
    roleFor_e5e4a3629762_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e5e4a3629762_6 := by
  simp [roleFor_e5e4a3629762_6, inClass_e5e4a3629762_6, and_assoc]
example : roleFor_e5e4a3629762_6 true true false "监察委员会" = some "原文并列范围" := by decide
example : roleFor_e5e4a3629762_6 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_e5e4a3629762_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_e5e4a3629762_6 true false false "监察委员会" = none := by decide
example : roleFor_e5e4a3629762_6 true true true "监察委员会" = none := by decide

end LocalLaw.Supplement
