import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第七条（节选）　人民政府、人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_9d665c54bbbc_7 : List String := ["人民政府", "人民法院", "人民检察院"]
def inClass_9d665c54bbbc_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9d665c54bbbc_7)
def roleFor_9d665c54bbbc_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9d665c54bbbc_7 p q e cat then some "原文并列范围" else none
theorem rule_9d665c54bbbc_7 (p q e : Bool) (cat : String) :
    roleFor_9d665c54bbbc_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9d665c54bbbc_7 := by
  simp [roleFor_9d665c54bbbc_7, inClass_9d665c54bbbc_7, and_assoc]
example : roleFor_9d665c54bbbc_7 true true false "人民政府" = some "原文并列范围" := by decide
example : roleFor_9d665c54bbbc_7 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_9d665c54bbbc_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_9d665c54bbbc_7 true false false "人民政府" = none := by decide
example : roleFor_9d665c54bbbc_7 true true true "人民政府" = none := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第五十四条（节选）　监察委员会、人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_a75e051f3c19_54 : List String := ["监察委员会", "人民法院", "人民检察院"]
def inClass_a75e051f3c19_54 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a75e051f3c19_54)
def roleFor_a75e051f3c19_54 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a75e051f3c19_54 p q e cat then some "原文并列范围" else none
theorem rule_a75e051f3c19_54 (p q e : Bool) (cat : String) :
    roleFor_a75e051f3c19_54 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a75e051f3c19_54 := by
  simp [roleFor_a75e051f3c19_54, inClass_a75e051f3c19_54, and_assoc]
example : roleFor_a75e051f3c19_54 true true false "监察委员会" = some "原文并列范围" := by decide
example : roleFor_a75e051f3c19_54 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_a75e051f3c19_54 true true false "未列入的其他类别" = none := by decide
example : roleFor_a75e051f3c19_54 true false false "监察委员会" = none := by decide
example : roleFor_a75e051f3c19_54 true true true "监察委员会" = none := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第二十九条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_dc0456dfb0b0_29 : List String := ["人民法院", "人民检察院"]
def inClass_dc0456dfb0b0_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dc0456dfb0b0_29)
def roleFor_dc0456dfb0b0_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dc0456dfb0b0_29 p q e cat then some "原文并列范围" else none
theorem rule_dc0456dfb0b0_29 (p q e : Bool) (cat : String) :
    roleFor_dc0456dfb0b0_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dc0456dfb0b0_29 := by
  simp [roleFor_dc0456dfb0b0_29, inClass_dc0456dfb0b0_29, and_assoc]
example : roleFor_dc0456dfb0b0_29 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_dc0456dfb0b0_29 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_dc0456dfb0b0_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_dc0456dfb0b0_29 true false false "人民法院" = none := by decide
example : roleFor_dc0456dfb0b0_29 true true true "人民法院" = none := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十五条（节选）　人民政府、监察委员会、人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_5da8a2c44507_15 : List String := ["人民政府", "监察委员会", "人民法院", "人民检察院"]
def inClass_5da8a2c44507_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5da8a2c44507_15)
def roleFor_5da8a2c44507_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5da8a2c44507_15 p q e cat then some "原文并列范围" else none
theorem rule_5da8a2c44507_15 (p q e : Bool) (cat : String) :
    roleFor_5da8a2c44507_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5da8a2c44507_15 := by
  simp [roleFor_5da8a2c44507_15, inClass_5da8a2c44507_15, and_assoc]
example : roleFor_5da8a2c44507_15 true true false "人民政府" = some "原文并列范围" := by decide
example : roleFor_5da8a2c44507_15 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_5da8a2c44507_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_5da8a2c44507_15 true false false "人民政府" = none := by decide
example : roleFor_5da8a2c44507_15 true true true "人民政府" = none := by decide

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十五条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_540e00300e52_15 : List String := ["乡人民政府", "镇人民政府"]
def inClass_540e00300e52_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_540e00300e52_15)
def roleFor_540e00300e52_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_540e00300e52_15 p q e cat then some "原文并列范围" else none
theorem rule_540e00300e52_15 (p q e : Bool) (cat : String) :
    roleFor_540e00300e52_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_540e00300e52_15 := by
  simp [roleFor_540e00300e52_15, inClass_540e00300e52_15, and_assoc]
example : roleFor_540e00300e52_15 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_540e00300e52_15 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_540e00300e52_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_540e00300e52_15 true false false "乡人民政府" = none := by decide
example : roleFor_540e00300e52_15 true true true "乡人民政府" = none := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十五条（节选）　乡（镇）人民政府、街道办事处，有权
地方分句所列主体与事项类别
-/
def participants_c4c5ea623b58_35 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_c4c5ea623b58_35 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c4c5ea623b58_35)
def roleFor_c4c5ea623b58_35 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c4c5ea623b58_35 p q e cat then some "权利事项" else none
theorem rule_c4c5ea623b58_35 (p q e : Bool) (cat : String) :
    roleFor_c4c5ea623b58_35 p q e cat = some "权利事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c4c5ea623b58_35 := by
  simp [roleFor_c4c5ea623b58_35, inClass_c4c5ea623b58_35, and_assoc]
example : roleFor_c4c5ea623b58_35 true true false "乡人民政府" = some "权利事项" := by decide
example : roleFor_c4c5ea623b58_35 true true false "街道办事处" = some "权利事项" := by decide
example : roleFor_c4c5ea623b58_35 true true false "未列入的其他类别" = none := by decide
example : roleFor_c4c5ea623b58_35 true false false "乡人民政府" = none := by decide
example : roleFor_c4c5ea623b58_35 true true true "乡人民政府" = none := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第三十三条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_30103694f75a_33 : List String := ["企业", "事业单位"]
def inClass_30103694f75a_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_30103694f75a_33)
def roleFor_30103694f75a_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_30103694f75a_33 p q e cat then some "原文并列范围" else none
theorem rule_30103694f75a_33 (p q e : Bool) (cat : String) :
    roleFor_30103694f75a_33 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_30103694f75a_33 := by
  simp [roleFor_30103694f75a_33, inClass_30103694f75a_33, and_assoc]
example : roleFor_30103694f75a_33 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_30103694f75a_33 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_30103694f75a_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_30103694f75a_33 true false false "企业" = none := by decide
example : roleFor_30103694f75a_33 true true true "企业" = none := by decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第十八条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_f6e3715d753a_18 : List String := ["人民法院", "人民检察院"]
def inClass_f6e3715d753a_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f6e3715d753a_18)
def roleFor_f6e3715d753a_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f6e3715d753a_18 p q e cat then some "原文并列范围" else none
theorem rule_f6e3715d753a_18 (p q e : Bool) (cat : String) :
    roleFor_f6e3715d753a_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f6e3715d753a_18 := by
  simp [roleFor_f6e3715d753a_18, inClass_f6e3715d753a_18, and_assoc]
example : roleFor_f6e3715d753a_18 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_f6e3715d753a_18 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_f6e3715d753a_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_f6e3715d753a_18 true false false "人民法院" = none := by decide
example : roleFor_f6e3715d753a_18 true true true "人民法院" = none := by decide

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第五十二条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_423c1931157d_52 : List String := ["公民", "法人", "其他组织"]
def inClass_423c1931157d_52 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_423c1931157d_52)
def roleFor_423c1931157d_52 (p q e : Bool) (cat : String) : Option String :=
  if inClass_423c1931157d_52 p q e cat then some "原文并列范围" else none
theorem rule_423c1931157d_52 (p q e : Bool) (cat : String) :
    roleFor_423c1931157d_52 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_423c1931157d_52 := by
  simp [roleFor_423c1931157d_52, inClass_423c1931157d_52, and_assoc]
example : roleFor_423c1931157d_52 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_423c1931157d_52 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_423c1931157d_52 true true false "未列入的其他类别" = none := by decide
example : roleFor_423c1931157d_52 true false false "公民" = none := by decide
example : roleFor_423c1931157d_52 true true true "公民" = none := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第十一条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_8424cf1e4166_11 : List String := ["单位", "个人"]
def inClass_8424cf1e4166_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8424cf1e4166_11)
def roleFor_8424cf1e4166_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8424cf1e4166_11 p q e cat then some "禁止事项" else none
theorem rule_8424cf1e4166_11 (p q e : Bool) (cat : String) :
    roleFor_8424cf1e4166_11 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8424cf1e4166_11 := by
  simp [roleFor_8424cf1e4166_11, inClass_8424cf1e4166_11, and_assoc]
example : roleFor_8424cf1e4166_11 true true false "单位" = some "禁止事项" := by decide
example : roleFor_8424cf1e4166_11 true true false "个人" = some "禁止事项" := by decide
example : roleFor_8424cf1e4166_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_8424cf1e4166_11 true false false "单位" = none := by decide
example : roleFor_8424cf1e4166_11 true true true "单位" = none := by decide

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第十二条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_8424cf1e4166_12 : List String := ["单位", "个人"]
def inClass_8424cf1e4166_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8424cf1e4166_12)
def roleFor_8424cf1e4166_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8424cf1e4166_12 p q e cat then some "禁止事项" else none
theorem rule_8424cf1e4166_12 (p q e : Bool) (cat : String) :
    roleFor_8424cf1e4166_12 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8424cf1e4166_12 := by
  simp [roleFor_8424cf1e4166_12, inClass_8424cf1e4166_12, and_assoc]
example : roleFor_8424cf1e4166_12 true true false "单位" = some "禁止事项" := by decide
example : roleFor_8424cf1e4166_12 true true false "个人" = some "禁止事项" := by decide
example : roleFor_8424cf1e4166_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_8424cf1e4166_12 true false false "单位" = none := by decide
example : roleFor_8424cf1e4166_12 true true true "单位" = none := by decide

end LocalLaw.Supplement
