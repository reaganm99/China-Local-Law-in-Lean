import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第九条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_ebc060a6c84f_9 : List String := ["单位", "个人"]
def inClass_ebc060a6c84f_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ebc060a6c84f_9)
def roleFor_ebc060a6c84f_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ebc060a6c84f_9 p q e cat then some "禁止事项" else none
theorem rule_ebc060a6c84f_9 (p q e : Bool) (cat : String) :
    roleFor_ebc060a6c84f_9 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ebc060a6c84f_9 := by
  simp [roleFor_ebc060a6c84f_9, inClass_ebc060a6c84f_9, and_assoc]
example : roleFor_ebc060a6c84f_9 true true false "单位" = some "禁止事项" := by decide
example : roleFor_ebc060a6c84f_9 true true false "个人" = some "禁止事项" := by decide
example : roleFor_ebc060a6c84f_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_ebc060a6c84f_9 true false false "单位" = none := by decide
example : roleFor_ebc060a6c84f_9 true true true "单位" = none := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十一条（节选）　单位和个人，给予表彰
地方分句所列主体与事项类别
-/
def participants_ebc060a6c84f_71 : List String := ["单位", "个人"]
def inClass_ebc060a6c84f_71 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ebc060a6c84f_71)
def roleFor_ebc060a6c84f_71 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ebc060a6c84f_71 p q e cat then some "表彰对象" else none
theorem rule_ebc060a6c84f_71 (p q e : Bool) (cat : String) :
    roleFor_ebc060a6c84f_71 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ebc060a6c84f_71 := by
  simp [roleFor_ebc060a6c84f_71, inClass_ebc060a6c84f_71, and_assoc]
example : roleFor_ebc060a6c84f_71 true true false "单位" = some "表彰对象" := by decide
example : roleFor_ebc060a6c84f_71 true true false "个人" = some "表彰对象" := by decide
example : roleFor_ebc060a6c84f_71 true true false "未列入的其他类别" = none := by decide
example : roleFor_ebc060a6c84f_71 true false false "单位" = none := by decide
example : roleFor_ebc060a6c84f_71 true true true "单位" = none := by decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第二十五条（节选）　人民法院或者人民检察院
按并列称谓核对人员和机关范围
-/
def participants_c63def2813fc_25 : List String := ["人民法院", "人民检察院"]
def inClass_c63def2813fc_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c63def2813fc_25)
def roleFor_c63def2813fc_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c63def2813fc_25 p q e cat then some "原文并列范围" else none
theorem rule_c63def2813fc_25 (p q e : Bool) (cat : String) :
    roleFor_c63def2813fc_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c63def2813fc_25 := by
  simp [roleFor_c63def2813fc_25, inClass_c63def2813fc_25, and_assoc]
example : roleFor_c63def2813fc_25 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_c63def2813fc_25 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_c63def2813fc_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_c63def2813fc_25 true false false "人民法院" = none := by decide
example : roleFor_c63def2813fc_25 true true true "人民法院" = none := by decide

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十八条（节选）　人民法院或者人民检察院
按并列称谓核对人员和机关范围
-/
def participants_c63def2813fc_48 : List String := ["人民法院", "人民检察院"]
def inClass_c63def2813fc_48 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c63def2813fc_48)
def roleFor_c63def2813fc_48 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c63def2813fc_48 p q e cat then some "原文并列范围" else none
theorem rule_c63def2813fc_48 (p q e : Bool) (cat : String) :
    roleFor_c63def2813fc_48 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c63def2813fc_48 := by
  simp [roleFor_c63def2813fc_48, inClass_c63def2813fc_48, and_assoc]
example : roleFor_c63def2813fc_48 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_c63def2813fc_48 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_c63def2813fc_48 true true false "未列入的其他类别" = none := by decide
example : roleFor_c63def2813fc_48 true false false "人民法院" = none := by decide
example : roleFor_c63def2813fc_48 true true true "人民法院" = none := by decide

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第六条（节选）　组织和个人予以表彰
地方分句所列主体与事项类别
-/
def participants_073535fbf1cb_6 : List String := ["组织", "个人"]
def inClass_073535fbf1cb_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_073535fbf1cb_6)
def roleFor_073535fbf1cb_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_073535fbf1cb_6 p q e cat then some "表彰对象" else none
theorem rule_073535fbf1cb_6 (p q e : Bool) (cat : String) :
    roleFor_073535fbf1cb_6 p q e cat = some "表彰对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_073535fbf1cb_6 := by
  simp [roleFor_073535fbf1cb_6, inClass_073535fbf1cb_6, and_assoc]
example : roleFor_073535fbf1cb_6 true true false "组织" = some "表彰对象" := by decide
example : roleFor_073535fbf1cb_6 true true false "个人" = some "表彰对象" := by decide
example : roleFor_073535fbf1cb_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_073535fbf1cb_6 true false false "组织" = none := by decide
example : roleFor_073535fbf1cb_6 true true true "组织" = none := by decide

/- 《上海市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc32fcdb3686
原文节选
第二十五条（节选）　公民、法人或者其他组织，应当
地方分句所列主体与事项类别
-/
def participants_65cd11a7a5ee_25 : List String := ["公民", "法人", "其他组织"]
def inClass_65cd11a7a5ee_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_65cd11a7a5ee_25)
def roleFor_65cd11a7a5ee_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_65cd11a7a5ee_25 p q e cat then some "应办事项" else none
theorem rule_65cd11a7a5ee_25 (p q e : Bool) (cat : String) :
    roleFor_65cd11a7a5ee_25 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_65cd11a7a5ee_25 := by
  simp [roleFor_65cd11a7a5ee_25, inClass_65cd11a7a5ee_25, and_assoc]
example : roleFor_65cd11a7a5ee_25 true true false "公民" = some "应办事项" := by decide
example : roleFor_65cd11a7a5ee_25 true true false "其他组织" = some "应办事项" := by decide
example : roleFor_65cd11a7a5ee_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_65cd11a7a5ee_25 true false false "公民" = none := by decide
example : roleFor_65cd11a7a5ee_25 true true true "公民" = none := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第八条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_28c4a859cadc_8 : List String := ["单位", "个人"]
def inClass_28c4a859cadc_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_28c4a859cadc_8)
def roleFor_28c4a859cadc_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_28c4a859cadc_8 p q e cat then some "鼓励事项" else none
theorem rule_28c4a859cadc_8 (p q e : Bool) (cat : String) :
    roleFor_28c4a859cadc_8 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_28c4a859cadc_8 := by
  simp [roleFor_28c4a859cadc_8, inClass_28c4a859cadc_8, and_assoc]
example : roleFor_28c4a859cadc_8 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_28c4a859cadc_8 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_28c4a859cadc_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_28c4a859cadc_8 true false false "单位" = none := by decide
example : roleFor_28c4a859cadc_8 true true true "单位" = none := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_efc9d9465cf8_28 : List String := ["企业", "事业单位"]
def inClass_efc9d9465cf8_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_efc9d9465cf8_28)
def roleFor_efc9d9465cf8_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_efc9d9465cf8_28 p q e cat then some "原文并列范围" else none
theorem rule_efc9d9465cf8_28 (p q e : Bool) (cat : String) :
    roleFor_efc9d9465cf8_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_efc9d9465cf8_28 := by
  simp [roleFor_efc9d9465cf8_28, inClass_efc9d9465cf8_28, and_assoc]
example : roleFor_efc9d9465cf8_28 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_efc9d9465cf8_28 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_efc9d9465cf8_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_efc9d9465cf8_28 true false false "企业" = none := by decide
example : roleFor_efc9d9465cf8_28 true true true "企业" = none := by decide

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第五十八条（节选）　单位和个人承担
地方分句所列主体与事项类别
-/
def participants_4201e9beaee2_58 : List String := ["单位", "个人"]
def inClass_4201e9beaee2_58 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4201e9beaee2_58)
def roleFor_4201e9beaee2_58 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4201e9beaee2_58 p q e cat then some "承担事项" else none
theorem rule_4201e9beaee2_58 (p q e : Bool) (cat : String) :
    roleFor_4201e9beaee2_58 p q e cat = some "承担事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4201e9beaee2_58 := by
  simp [roleFor_4201e9beaee2_58, inClass_4201e9beaee2_58, and_assoc]
example : roleFor_4201e9beaee2_58 true true false "单位" = some "承担事项" := by decide
example : roleFor_4201e9beaee2_58 true true false "个人" = some "承担事项" := by decide
example : roleFor_4201e9beaee2_58 true true false "未列入的其他类别" = none := by decide
example : roleFor_4201e9beaee2_58 true false false "单位" = none := by decide
example : roleFor_4201e9beaee2_58 true true true "单位" = none := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五十五条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_d5645e67f5b6_55 : List String := ["单位", "个人"]
def inClass_d5645e67f5b6_55 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d5645e67f5b6_55)
def roleFor_d5645e67f5b6_55 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d5645e67f5b6_55 p q e cat then some "原文并列范围" else none
theorem rule_d5645e67f5b6_55 (p q e : Bool) (cat : String) :
    roleFor_d5645e67f5b6_55 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d5645e67f5b6_55 := by
  simp [roleFor_d5645e67f5b6_55, inClass_d5645e67f5b6_55, and_assoc]
example : roleFor_d5645e67f5b6_55 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_d5645e67f5b6_55 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_d5645e67f5b6_55 true true false "未列入的其他类别" = none := by decide
example : roleFor_d5645e67f5b6_55 true false false "单位" = none := by decide
example : roleFor_d5645e67f5b6_55 true true true "单位" = none := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十二条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_0ff6f9b14ffd_12 : List String := ["单位", "个人"]
def inClass_0ff6f9b14ffd_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0ff6f9b14ffd_12)
def roleFor_0ff6f9b14ffd_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0ff6f9b14ffd_12 p q e cat then some "禁止事项" else none
theorem rule_0ff6f9b14ffd_12 (p q e : Bool) (cat : String) :
    roleFor_0ff6f9b14ffd_12 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0ff6f9b14ffd_12 := by
  simp [roleFor_0ff6f9b14ffd_12, inClass_0ff6f9b14ffd_12, and_assoc]
example : roleFor_0ff6f9b14ffd_12 true true false "单位" = some "禁止事项" := by decide
example : roleFor_0ff6f9b14ffd_12 true true false "个人" = some "禁止事项" := by decide
example : roleFor_0ff6f9b14ffd_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_0ff6f9b14ffd_12 true false false "单位" = none := by decide
example : roleFor_0ff6f9b14ffd_12 true true true "单位" = none := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十七条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_b665fd80fd95_17 : List String := ["企业", "事业单位"]
def inClass_b665fd80fd95_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b665fd80fd95_17)
def roleFor_b665fd80fd95_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b665fd80fd95_17 p q e cat then some "应办事项" else none
theorem rule_b665fd80fd95_17 (p q e : Bool) (cat : String) :
    roleFor_b665fd80fd95_17 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b665fd80fd95_17 := by
  simp [roleFor_b665fd80fd95_17, inClass_b665fd80fd95_17, and_assoc]
example : roleFor_b665fd80fd95_17 true true false "企业" = some "应办事项" := by decide
example : roleFor_b665fd80fd95_17 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_b665fd80fd95_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_b665fd80fd95_17 true false false "企业" = none := by decide
example : roleFor_b665fd80fd95_17 true true true "企业" = none := by decide

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_b665fd80fd95_37 : List String := ["单位", "个人"]
def inClass_b665fd80fd95_37 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b665fd80fd95_37)
def roleFor_b665fd80fd95_37 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b665fd80fd95_37 p q e cat then some "原文并列范围" else none
theorem rule_b665fd80fd95_37 (p q e : Bool) (cat : String) :
    roleFor_b665fd80fd95_37 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b665fd80fd95_37 := by
  simp [roleFor_b665fd80fd95_37, inClass_b665fd80fd95_37, and_assoc]
example : roleFor_b665fd80fd95_37 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_b665fd80fd95_37 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_b665fd80fd95_37 true true false "未列入的其他类别" = none := by decide
example : roleFor_b665fd80fd95_37 true false false "单位" = none := by decide
example : roleFor_b665fd80fd95_37 true true true "单位" = none := by decide

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四十五条（节选）　单位和个人承担
地方分句所列主体与事项类别
-/
def participants_c4b09f2502ad_45 : List String := ["单位", "个人"]
def inClass_c4b09f2502ad_45 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c4b09f2502ad_45)
def roleFor_c4b09f2502ad_45 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c4b09f2502ad_45 p q e cat then some "承担事项" else none
theorem rule_c4b09f2502ad_45 (p q e : Bool) (cat : String) :
    roleFor_c4b09f2502ad_45 p q e cat = some "承担事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c4b09f2502ad_45 := by
  simp [roleFor_c4b09f2502ad_45, inClass_c4b09f2502ad_45, and_assoc]
example : roleFor_c4b09f2502ad_45 true true false "单位" = some "承担事项" := by decide
example : roleFor_c4b09f2502ad_45 true true false "个人" = some "承担事项" := by decide
example : roleFor_c4b09f2502ad_45 true true false "未列入的其他类别" = none := by decide
example : roleFor_c4b09f2502ad_45 true false false "单位" = none := by decide
example : roleFor_c4b09f2502ad_45 true true true "单位" = none := by decide

end LocalLaw.Supplement
