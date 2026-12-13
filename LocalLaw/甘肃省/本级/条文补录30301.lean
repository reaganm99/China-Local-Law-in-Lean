import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第二十二条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_94d3dd12bdde_22 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_94d3dd12bdde_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_94d3dd12bdde_22)
def roleFor_94d3dd12bdde_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_94d3dd12bdde_22 p q e cat then some "原文并列范围" else none
theorem rule_94d3dd12bdde_22 (p q e : Bool) (cat : String) :
    roleFor_94d3dd12bdde_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_94d3dd12bdde_22 := by
  simp [roleFor_94d3dd12bdde_22, inClass_94d3dd12bdde_22, and_assoc]
example : roleFor_94d3dd12bdde_22 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_94d3dd12bdde_22 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_94d3dd12bdde_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_94d3dd12bdde_22 true false false "县人民政府" = none := by decide
example : roleFor_94d3dd12bdde_22 true true true "县人民政府" = none := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十九条（节选）　公民、法人或者其他组织
按并列称谓核对人员和机关范围
-/
def participants_1773282985a8_19 : List String := ["公民", "法人", "其他组织"]
def inClass_1773282985a8_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1773282985a8_19)
def roleFor_1773282985a8_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1773282985a8_19 p q e cat then some "原文并列范围" else none
theorem rule_1773282985a8_19 (p q e : Bool) (cat : String) :
    roleFor_1773282985a8_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1773282985a8_19 := by
  simp [roleFor_1773282985a8_19, inClass_1773282985a8_19, and_assoc]
example : roleFor_1773282985a8_19 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_1773282985a8_19 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_1773282985a8_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_1773282985a8_19 true false false "公民" = none := by decide
example : roleFor_1773282985a8_19 true true true "公民" = none := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第十七条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_f553e5b81196_17 : List String := ["单位", "个人"]
def inClass_f553e5b81196_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_f553e5b81196_17)
def roleFor_f553e5b81196_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_f553e5b81196_17 p q e cat then some "禁止事项" else none
theorem rule_f553e5b81196_17 (p q e : Bool) (cat : String) :
    roleFor_f553e5b81196_17 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_f553e5b81196_17 := by
  simp [roleFor_f553e5b81196_17, inClass_f553e5b81196_17, and_assoc]
example : roleFor_f553e5b81196_17 true true false "单位" = some "禁止事项" := by decide
example : roleFor_f553e5b81196_17 true true false "个人" = some "禁止事项" := by decide
example : roleFor_f553e5b81196_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_f553e5b81196_17 true false false "单位" = none := by decide
example : roleFor_f553e5b81196_17 true true true "单位" = none := by decide

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第三十一条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_3f8c023d0159_31 : List String := ["单位", "个人"]
def inClass_3f8c023d0159_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3f8c023d0159_31)
def roleFor_3f8c023d0159_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3f8c023d0159_31 p q e cat then some "应办事项" else none
theorem rule_3f8c023d0159_31 (p q e : Bool) (cat : String) :
    roleFor_3f8c023d0159_31 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3f8c023d0159_31 := by
  simp [roleFor_3f8c023d0159_31, inClass_3f8c023d0159_31, and_assoc]
example : roleFor_3f8c023d0159_31 true true false "单位" = some "应办事项" := by decide
example : roleFor_3f8c023d0159_31 true true false "个人" = some "应办事项" := by decide
example : roleFor_3f8c023d0159_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_3f8c023d0159_31 true false false "单位" = none := by decide
example : roleFor_3f8c023d0159_31 true true true "单位" = none := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_d2738782f38e_3 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_d2738782f38e_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d2738782f38e_3)
def roleFor_d2738782f38e_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d2738782f38e_3 p q e cat then some "原文并列范围" else none
theorem rule_d2738782f38e_3 (p q e : Bool) (cat : String) :
    roleFor_d2738782f38e_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d2738782f38e_3 := by
  simp [roleFor_d2738782f38e_3, inClass_d2738782f38e_3, and_assoc]
example : roleFor_d2738782f38e_3 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_d2738782f38e_3 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_d2738782f38e_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_d2738782f38e_3 true false false "乡人民政府" = none := by decide
example : roleFor_d2738782f38e_3 true true true "乡人民政府" = none := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十六条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_861fa29a8974_36 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_861fa29a8974_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_861fa29a8974_36)
def roleFor_861fa29a8974_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_861fa29a8974_36 p q e cat then some "原文并列范围" else none
theorem rule_861fa29a8974_36 (p q e : Bool) (cat : String) :
    roleFor_861fa29a8974_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_861fa29a8974_36 := by
  simp [roleFor_861fa29a8974_36, inClass_861fa29a8974_36, and_assoc]
example : roleFor_861fa29a8974_36 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_861fa29a8974_36 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_861fa29a8974_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_861fa29a8974_36 true false false "工会" = none := by decide
example : roleFor_861fa29a8974_36 true true true "工会" = none := by decide

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_390c586843c6_21 : List String := ["单位", "个人"]
def inClass_390c586843c6_21 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_390c586843c6_21)
def roleFor_390c586843c6_21 (p q e : Bool) (cat : String) : Option String :=
  if inClass_390c586843c6_21 p q e cat then some "原文并列范围" else none
theorem rule_390c586843c6_21 (p q e : Bool) (cat : String) :
    roleFor_390c586843c6_21 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_390c586843c6_21 := by
  simp [roleFor_390c586843c6_21, inClass_390c586843c6_21, and_assoc]
example : roleFor_390c586843c6_21 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_390c586843c6_21 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_390c586843c6_21 true true false "未列入的其他类别" = none := by decide
example : roleFor_390c586843c6_21 true false false "单位" = none := by decide
example : roleFor_390c586843c6_21 true true true "单位" = none := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第二十七条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_633c78c6f876_27 : List String := ["单位", "个人"]
def inClass_633c78c6f876_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_633c78c6f876_27)
def roleFor_633c78c6f876_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_633c78c6f876_27 p q e cat then some "应办事项" else none
theorem rule_633c78c6f876_27 (p q e : Bool) (cat : String) :
    roleFor_633c78c6f876_27 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_633c78c6f876_27 := by
  simp [roleFor_633c78c6f876_27, inClass_633c78c6f876_27, and_assoc]
example : roleFor_633c78c6f876_27 true true false "单位" = some "应办事项" := by decide
example : roleFor_633c78c6f876_27 true true false "个人" = some "应办事项" := by decide
example : roleFor_633c78c6f876_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_633c78c6f876_27 true false false "单位" = none := by decide
example : roleFor_633c78c6f876_27 true true true "单位" = none := by decide

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十二条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_72699bfb0296_32 : List String := ["单位", "个人"]
def inClass_72699bfb0296_32 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_72699bfb0296_32)
def roleFor_72699bfb0296_32 (p q e : Bool) (cat : String) : Option String :=
  if inClass_72699bfb0296_32 p q e cat then some "禁止事项" else none
theorem rule_72699bfb0296_32 (p q e : Bool) (cat : String) :
    roleFor_72699bfb0296_32 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_72699bfb0296_32 := by
  simp [roleFor_72699bfb0296_32, inClass_72699bfb0296_32, and_assoc]
example : roleFor_72699bfb0296_32 true true false "单位" = some "禁止事项" := by decide
example : roleFor_72699bfb0296_32 true true false "个人" = some "禁止事项" := by decide
example : roleFor_72699bfb0296_32 true true false "未列入的其他类别" = none := by decide
example : roleFor_72699bfb0296_32 true false false "单位" = none := by decide
example : roleFor_72699bfb0296_32 true true true "单位" = none := by decide

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_bf5fd5d5fa35_7 : List String := ["单位", "个人"]
def inClass_bf5fd5d5fa35_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bf5fd5d5fa35_7)
def roleFor_bf5fd5d5fa35_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bf5fd5d5fa35_7 p q e cat then some "原文并列范围" else none
theorem rule_bf5fd5d5fa35_7 (p q e : Bool) (cat : String) :
    roleFor_bf5fd5d5fa35_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bf5fd5d5fa35_7 := by
  simp [roleFor_bf5fd5d5fa35_7, inClass_bf5fd5d5fa35_7, and_assoc]
example : roleFor_bf5fd5d5fa35_7 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_bf5fd5d5fa35_7 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_bf5fd5d5fa35_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_bf5fd5d5fa35_7 true false false "单位" = none := by decide
example : roleFor_bf5fd5d5fa35_7 true true true "单位" = none := by decide

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第十五条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_564b468649c5_15 : List String := ["单位", "个人"]
def inClass_564b468649c5_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_564b468649c5_15)
def roleFor_564b468649c5_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_564b468649c5_15 p q e cat then some "鼓励事项" else none
theorem rule_564b468649c5_15 (p q e : Bool) (cat : String) :
    roleFor_564b468649c5_15 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_564b468649c5_15 := by
  simp [roleFor_564b468649c5_15, inClass_564b468649c5_15, and_assoc]
example : roleFor_564b468649c5_15 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_564b468649c5_15 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_564b468649c5_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_564b468649c5_15 true false false "单位" = none := by decide
example : roleFor_564b468649c5_15 true true true "单位" = none := by decide

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十六条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_7f384622ee36_36 : List String := ["村民委员会", "居民委员会"]
def inClass_7f384622ee36_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7f384622ee36_36)
def roleFor_7f384622ee36_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7f384622ee36_36 p q e cat then some "原文并列范围" else none
theorem rule_7f384622ee36_36 (p q e : Bool) (cat : String) :
    roleFor_7f384622ee36_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7f384622ee36_36 := by
  simp [roleFor_7f384622ee36_36, inClass_7f384622ee36_36, and_assoc]
example : roleFor_7f384622ee36_36 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_7f384622ee36_36 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_7f384622ee36_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_7f384622ee36_36 true false false "村民委员会" = none := by decide
example : roleFor_7f384622ee36_36 true true true "村民委员会" = none := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_90463e8bf2b2_3 : List String := ["企业", "事业单位"]
def inClass_90463e8bf2b2_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_90463e8bf2b2_3)
def roleFor_90463e8bf2b2_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_90463e8bf2b2_3 p q e cat then some "原文并列范围" else none
theorem rule_90463e8bf2b2_3 (p q e : Bool) (cat : String) :
    roleFor_90463e8bf2b2_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_90463e8bf2b2_3 := by
  simp [roleFor_90463e8bf2b2_3, inClass_90463e8bf2b2_3, and_assoc]
example : roleFor_90463e8bf2b2_3 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_90463e8bf2b2_3 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_90463e8bf2b2_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_90463e8bf2b2_3 true false false "企业" = none := by decide
example : roleFor_90463e8bf2b2_3 true true true "企业" = none := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十七条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_90463e8bf2b2_37 : List String := ["企业", "事业单位"]
def inClass_90463e8bf2b2_37 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_90463e8bf2b2_37)
def roleFor_90463e8bf2b2_37 (p q e : Bool) (cat : String) : Option String :=
  if inClass_90463e8bf2b2_37 p q e cat then some "原文并列范围" else none
theorem rule_90463e8bf2b2_37 (p q e : Bool) (cat : String) :
    roleFor_90463e8bf2b2_37 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_90463e8bf2b2_37 := by
  simp [roleFor_90463e8bf2b2_37, inClass_90463e8bf2b2_37, and_assoc]
example : roleFor_90463e8bf2b2_37 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_90463e8bf2b2_37 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_90463e8bf2b2_37 true true false "未列入的其他类别" = none := by decide
example : roleFor_90463e8bf2b2_37 true false false "企业" = none := by decide
example : roleFor_90463e8bf2b2_37 true true true "企业" = none := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_56fc0a052800_8 : List String := ["单位", "个人"]
def inClass_56fc0a052800_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_56fc0a052800_8)
def roleFor_56fc0a052800_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_56fc0a052800_8 p q e cat then some "应办事项" else none
theorem rule_56fc0a052800_8 (p q e : Bool) (cat : String) :
    roleFor_56fc0a052800_8 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_56fc0a052800_8 := by
  simp [roleFor_56fc0a052800_8, inClass_56fc0a052800_8, and_assoc]
example : roleFor_56fc0a052800_8 true true false "单位" = some "应办事项" := by decide
example : roleFor_56fc0a052800_8 true true false "个人" = some "应办事项" := by decide
example : roleFor_56fc0a052800_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_56fc0a052800_8 true false false "单位" = none := by decide
example : roleFor_56fc0a052800_8 true true true "单位" = none := by decide

end LocalLaw.Supplement
