import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第六条（节选）　组织和个人，给予奖励
地方分句所列主体与事项类别
-/
def participants_6375452b8989_6 : List String := ["组织", "个人"]
def inClass_6375452b8989_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6375452b8989_6)
def roleFor_6375452b8989_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6375452b8989_6 p q e cat then some "奖励对象" else none
theorem rule_6375452b8989_6 (p q e : Bool) (cat : String) :
    roleFor_6375452b8989_6 p q e cat = some "奖励对象" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6375452b8989_6 := by
  simp [roleFor_6375452b8989_6, inClass_6375452b8989_6, and_assoc]
example : roleFor_6375452b8989_6 true true false "组织" = some "奖励对象" := by decide
example : roleFor_6375452b8989_6 true true false "个人" = some "奖励对象" := by decide
example : roleFor_6375452b8989_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_6375452b8989_6 true false false "组织" = none := by decide
example : roleFor_6375452b8989_6 true true true "组织" = none := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第三十八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_4a2c796ccf81_38 : List String := ["单位", "个人"]
def inClass_4a2c796ccf81_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4a2c796ccf81_38)
def roleFor_4a2c796ccf81_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4a2c796ccf81_38 p q e cat then some "应办事项" else none
theorem rule_4a2c796ccf81_38 (p q e : Bool) (cat : String) :
    roleFor_4a2c796ccf81_38 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4a2c796ccf81_38 := by
  simp [roleFor_4a2c796ccf81_38, inClass_4a2c796ccf81_38, and_assoc]
example : roleFor_4a2c796ccf81_38 true true false "单位" = some "应办事项" := by decide
example : roleFor_4a2c796ccf81_38 true true false "个人" = some "应办事项" := by decide
example : roleFor_4a2c796ccf81_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_4a2c796ccf81_38 true false false "单位" = none := by decide
example : roleFor_4a2c796ccf81_38 true true true "单位" = none := by decide

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第十四条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ebafe9aca48f_14 : List String := ["单位", "个人"]
def inClass_ebafe9aca48f_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ebafe9aca48f_14)
def roleFor_ebafe9aca48f_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ebafe9aca48f_14 p q e cat then some "原文并列范围" else none
theorem rule_ebafe9aca48f_14 (p q e : Bool) (cat : String) :
    roleFor_ebafe9aca48f_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ebafe9aca48f_14 := by
  simp [roleFor_ebafe9aca48f_14, inClass_ebafe9aca48f_14, and_assoc]
example : roleFor_ebafe9aca48f_14 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ebafe9aca48f_14 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ebafe9aca48f_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_ebafe9aca48f_14 true false false "单位" = none := by decide
example : roleFor_ebafe9aca48f_14 true true true "单位" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第九条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_70da0b228b39_9 : List String := ["乡人民政府", "镇人民政府"]
def inClass_70da0b228b39_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_70da0b228b39_9)
def roleFor_70da0b228b39_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_70da0b228b39_9 p q e cat then some "原文并列范围" else none
theorem rule_70da0b228b39_9 (p q e : Bool) (cat : String) :
    roleFor_70da0b228b39_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_70da0b228b39_9 := by
  simp [roleFor_70da0b228b39_9, inClass_70da0b228b39_9, and_assoc]
example : roleFor_70da0b228b39_9 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_70da0b228b39_9 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_70da0b228b39_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_70da0b228b39_9 true false false "乡人民政府" = none := by decide
example : roleFor_70da0b228b39_9 true true true "乡人民政府" = none := by decide

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第十八条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_14a8966173ab_18 : List String := ["企业", "事业单位"]
def inClass_14a8966173ab_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_14a8966173ab_18)
def roleFor_14a8966173ab_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_14a8966173ab_18 p q e cat then some "原文并列范围" else none
theorem rule_14a8966173ab_18 (p q e : Bool) (cat : String) :
    roleFor_14a8966173ab_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_14a8966173ab_18 := by
  simp [roleFor_14a8966173ab_18, inClass_14a8966173ab_18, and_assoc]
example : roleFor_14a8966173ab_18 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_14a8966173ab_18 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_14a8966173ab_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_14a8966173ab_18 true false false "企业" = none := by decide
example : roleFor_14a8966173ab_18 true true true "企业" = none := by decide

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十七条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_03e8974e4416_37 : List String := ["单位", "个人"]
def inClass_03e8974e4416_37 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_03e8974e4416_37)
def roleFor_03e8974e4416_37 (p q e : Bool) (cat : String) : Option String :=
  if inClass_03e8974e4416_37 p q e cat then some "禁止事项" else none
theorem rule_03e8974e4416_37 (p q e : Bool) (cat : String) :
    roleFor_03e8974e4416_37 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_03e8974e4416_37 := by
  simp [roleFor_03e8974e4416_37, inClass_03e8974e4416_37, and_assoc]
example : roleFor_03e8974e4416_37 true true false "单位" = some "禁止事项" := by decide
example : roleFor_03e8974e4416_37 true true false "个人" = some "禁止事项" := by decide
example : roleFor_03e8974e4416_37 true true false "未列入的其他类别" = none := by decide
example : roleFor_03e8974e4416_37 true false false "单位" = none := by decide
example : roleFor_03e8974e4416_37 true true true "单位" = none := by decide

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_e83f645c482c_5 : List String := ["企业", "事业单位"]
def inClass_e83f645c482c_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e83f645c482c_5)
def roleFor_e83f645c482c_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e83f645c482c_5 p q e cat then some "原文并列范围" else none
theorem rule_e83f645c482c_5 (p q e : Bool) (cat : String) :
    roleFor_e83f645c482c_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e83f645c482c_5 := by
  simp [roleFor_e83f645c482c_5, inClass_e83f645c482c_5, and_assoc]
example : roleFor_e83f645c482c_5 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_e83f645c482c_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_e83f645c482c_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_e83f645c482c_5 true false false "企业" = none := by decide
example : roleFor_e83f645c482c_5 true true true "企业" = none := by decide

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第五条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_66198c7e8493_5 : List String := ["企业", "事业单位"]
def inClass_66198c7e8493_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_66198c7e8493_5)
def roleFor_66198c7e8493_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_66198c7e8493_5 p q e cat then some "原文并列范围" else none
theorem rule_66198c7e8493_5 (p q e : Bool) (cat : String) :
    roleFor_66198c7e8493_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_66198c7e8493_5 := by
  simp [roleFor_66198c7e8493_5, inClass_66198c7e8493_5, and_assoc]
example : roleFor_66198c7e8493_5 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_66198c7e8493_5 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_66198c7e8493_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_66198c7e8493_5 true false false "企业" = none := by decide
example : roleFor_66198c7e8493_5 true true true "企业" = none := by decide

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十条（节选）　鼓励单位和个人
地方分句所列主体与事项类别
-/
def participants_d54ad78be947_30 : List String := ["单位", "个人"]
def inClass_d54ad78be947_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d54ad78be947_30)
def roleFor_d54ad78be947_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d54ad78be947_30 p q e cat then some "鼓励事项" else none
theorem rule_d54ad78be947_30 (p q e : Bool) (cat : String) :
    roleFor_d54ad78be947_30 p q e cat = some "鼓励事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d54ad78be947_30 := by
  simp [roleFor_d54ad78be947_30, inClass_d54ad78be947_30, and_assoc]
example : roleFor_d54ad78be947_30 true true false "单位" = some "鼓励事项" := by decide
example : roleFor_d54ad78be947_30 true true false "个人" = some "鼓励事项" := by decide
example : roleFor_d54ad78be947_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_d54ad78be947_30 true false false "单位" = none := by decide
example : roleFor_d54ad78be947_30 true true true "单位" = none := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十三条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_26f009961dfc_23 : List String := ["单位", "个人"]
def inClass_26f009961dfc_23 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_26f009961dfc_23)
def roleFor_26f009961dfc_23 (p q e : Bool) (cat : String) : Option String :=
  if inClass_26f009961dfc_23 p q e cat then some "原文并列范围" else none
theorem rule_26f009961dfc_23 (p q e : Bool) (cat : String) :
    roleFor_26f009961dfc_23 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_26f009961dfc_23 := by
  simp [roleFor_26f009961dfc_23, inClass_26f009961dfc_23, and_assoc]
example : roleFor_26f009961dfc_23 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_26f009961dfc_23 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_26f009961dfc_23 true true false "未列入的其他类别" = none := by decide
example : roleFor_26f009961dfc_23 true false false "单位" = none := by decide
example : roleFor_26f009961dfc_23 true true true "单位" = none := by decide

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第四条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_7edd445f21b1_4 : List String := ["企业", "事业单位"]
def inClass_7edd445f21b1_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7edd445f21b1_4)
def roleFor_7edd445f21b1_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7edd445f21b1_4 p q e cat then some "原文并列范围" else none
theorem rule_7edd445f21b1_4 (p q e : Bool) (cat : String) :
    roleFor_7edd445f21b1_4 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7edd445f21b1_4 := by
  simp [roleFor_7edd445f21b1_4, inClass_7edd445f21b1_4, and_assoc]
example : roleFor_7edd445f21b1_4 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_7edd445f21b1_4 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_7edd445f21b1_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_7edd445f21b1_4 true false false "企业" = none := by decide
example : roleFor_7edd445f21b1_4 true true true "企业" = none := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_1c587638c036_29 : List String := ["单位", "个人"]
def inClass_1c587638c036_29 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1c587638c036_29)
def roleFor_1c587638c036_29 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1c587638c036_29 p q e cat then some "原文并列范围" else none
theorem rule_1c587638c036_29 (p q e : Bool) (cat : String) :
    roleFor_1c587638c036_29 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1c587638c036_29 := by
  simp [roleFor_1c587638c036_29, inClass_1c587638c036_29, and_assoc]
example : roleFor_1c587638c036_29 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_1c587638c036_29 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_1c587638c036_29 true true false "未列入的其他类别" = none := by decide
example : roleFor_1c587638c036_29 true false false "单位" = none := by decide
example : roleFor_1c587638c036_29 true true true "单位" = none := by decide

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_719fa6e5c2d3_39 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_719fa6e5c2d3_39 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_719fa6e5c2d3_39)
def roleFor_719fa6e5c2d3_39 (p q e : Bool) (cat : String) : Option String :=
  if inClass_719fa6e5c2d3_39 p q e cat then some "原文并列范围" else none
theorem rule_719fa6e5c2d3_39 (p q e : Bool) (cat : String) :
    roleFor_719fa6e5c2d3_39 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_719fa6e5c2d3_39 := by
  simp [roleFor_719fa6e5c2d3_39, inClass_719fa6e5c2d3_39, and_assoc]
example : roleFor_719fa6e5c2d3_39 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_719fa6e5c2d3_39 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_719fa6e5c2d3_39 true true false "未列入的其他类别" = none := by decide
example : roleFor_719fa6e5c2d3_39 true false false "乡人民政府" = none := by decide
example : roleFor_719fa6e5c2d3_39 true true true "乡人民政府" = none := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第四十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_e7c441122edf_42 : List String := ["单位", "个人"]
def inClass_e7c441122edf_42 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e7c441122edf_42)
def roleFor_e7c441122edf_42 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e7c441122edf_42 p q e cat then some "原文并列范围" else none
theorem rule_e7c441122edf_42 (p q e : Bool) (cat : String) :
    roleFor_e7c441122edf_42 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e7c441122edf_42 := by
  simp [roleFor_e7c441122edf_42, inClass_e7c441122edf_42, and_assoc]
example : roleFor_e7c441122edf_42 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_e7c441122edf_42 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_e7c441122edf_42 true true false "未列入的其他类别" = none := by decide
example : roleFor_e7c441122edf_42 true false false "单位" = none := by decide
example : roleFor_e7c441122edf_42 true true true "单位" = none := by decide

end LocalLaw.Supplement
