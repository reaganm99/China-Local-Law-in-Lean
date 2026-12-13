import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十三条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_77dc3832dd4d_23 : List String := ["企业", "事业单位"]
def inClass_77dc3832dd4d_23 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_77dc3832dd4d_23)
def roleFor_77dc3832dd4d_23 (p q e : Bool) (cat : String) : Option String :=
  if inClass_77dc3832dd4d_23 p q e cat then some "原文并列范围" else none
theorem rule_77dc3832dd4d_23 (p q e : Bool) (cat : String) :
    roleFor_77dc3832dd4d_23 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_77dc3832dd4d_23 := by
  simp [roleFor_77dc3832dd4d_23, inClass_77dc3832dd4d_23, and_assoc]
example : roleFor_77dc3832dd4d_23 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_77dc3832dd4d_23 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_77dc3832dd4d_23 true true false "未列入的其他类别" = none := by decide
example : roleFor_77dc3832dd4d_23 true false false "企业" = none := by decide
example : roleFor_77dc3832dd4d_23 true true true "企业" = none := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十三条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_9fa4ccb2e777_13 : List String := ["单位", "个人"]
def inClass_9fa4ccb2e777_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9fa4ccb2e777_13)
def roleFor_9fa4ccb2e777_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9fa4ccb2e777_13 p q e cat then some "原文并列范围" else none
theorem rule_9fa4ccb2e777_13 (p q e : Bool) (cat : String) :
    roleFor_9fa4ccb2e777_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9fa4ccb2e777_13 := by
  simp [roleFor_9fa4ccb2e777_13, inClass_9fa4ccb2e777_13, and_assoc]
example : roleFor_9fa4ccb2e777_13 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_9fa4ccb2e777_13 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9fa4ccb2e777_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_9fa4ccb2e777_13 true false false "单位" = none := by decide
example : roleFor_9fa4ccb2e777_13 true true true "单位" = none := by decide

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_de1a15ab58c6_8 : List String := ["企业", "事业单位"]
def inClass_de1a15ab58c6_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_de1a15ab58c6_8)
def roleFor_de1a15ab58c6_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_de1a15ab58c6_8 p q e cat then some "原文并列范围" else none
theorem rule_de1a15ab58c6_8 (p q e : Bool) (cat : String) :
    roleFor_de1a15ab58c6_8 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_de1a15ab58c6_8 := by
  simp [roleFor_de1a15ab58c6_8, inClass_de1a15ab58c6_8, and_assoc]
example : roleFor_de1a15ab58c6_8 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_de1a15ab58c6_8 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_de1a15ab58c6_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_de1a15ab58c6_8 true false false "企业" = none := by decide
example : roleFor_de1a15ab58c6_8 true true true "企业" = none := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_b96fa3783d71_12 : List String := ["单位", "个人"]
def inClass_b96fa3783d71_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b96fa3783d71_12)
def roleFor_b96fa3783d71_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b96fa3783d71_12 p q e cat then some "原文并列范围" else none
theorem rule_b96fa3783d71_12 (p q e : Bool) (cat : String) :
    roleFor_b96fa3783d71_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b96fa3783d71_12 := by
  simp [roleFor_b96fa3783d71_12, inClass_b96fa3783d71_12, and_assoc]
example : roleFor_b96fa3783d71_12 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_b96fa3783d71_12 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_b96fa3783d71_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_b96fa3783d71_12 true false false "单位" = none := by decide
example : roleFor_b96fa3783d71_12 true true true "单位" = none := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十五条（节选）　单位或个人
按并列称谓核对人员和机关范围
-/
def participants_e3255757ff90_25 : List String := ["单位", "个人"]
def inClass_e3255757ff90_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e3255757ff90_25)
def roleFor_e3255757ff90_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e3255757ff90_25 p q e cat then some "原文并列范围" else none
theorem rule_e3255757ff90_25 (p q e : Bool) (cat : String) :
    roleFor_e3255757ff90_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e3255757ff90_25 := by
  simp [roleFor_e3255757ff90_25, inClass_e3255757ff90_25, and_assoc]
example : roleFor_e3255757ff90_25 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_e3255757ff90_25 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_e3255757ff90_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_e3255757ff90_25 true false false "单位" = none := by decide
example : roleFor_e3255757ff90_25 true true true "单位" = none := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第二十八条（节选）　单位或个人不得
地方分句所列主体与事项类别
-/
def participants_e3255757ff90_28 : List String := ["单位", "个人"]
def inClass_e3255757ff90_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e3255757ff90_28)
def roleFor_e3255757ff90_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e3255757ff90_28 p q e cat then some "禁止事项" else none
theorem rule_e3255757ff90_28 (p q e : Bool) (cat : String) :
    roleFor_e3255757ff90_28 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e3255757ff90_28 := by
  simp [roleFor_e3255757ff90_28, inClass_e3255757ff90_28, and_assoc]
example : roleFor_e3255757ff90_28 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e3255757ff90_28 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e3255757ff90_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_e3255757ff90_28 true false false "单位" = none := by decide
example : roleFor_e3255757ff90_28 true true true "单位" = none := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第三十条（节选）　单位或个人，应当
地方分句所列主体与事项类别
-/
def participants_e3255757ff90_30 : List String := ["单位", "个人"]
def inClass_e3255757ff90_30 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e3255757ff90_30)
def roleFor_e3255757ff90_30 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e3255757ff90_30 p q e cat then some "应办事项" else none
theorem rule_e3255757ff90_30 (p q e : Bool) (cat : String) :
    roleFor_e3255757ff90_30 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e3255757ff90_30 := by
  simp [roleFor_e3255757ff90_30, inClass_e3255757ff90_30, and_assoc]
example : roleFor_e3255757ff90_30 true true false "单位" = some "应办事项" := by decide
example : roleFor_e3255757ff90_30 true true false "个人" = some "应办事项" := by decide
example : roleFor_e3255757ff90_30 true true false "未列入的其他类别" = none := by decide
example : roleFor_e3255757ff90_30 true false false "单位" = none := by decide
example : roleFor_e3255757ff90_30 true true true "单位" = none := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二条（节选）　公民、法人和其他组织，应当
地方分句所列主体与事项类别
-/
def participants_034771c40f9d_2 : List String := ["公民", "法人", "其他组织"]
def inClass_034771c40f9d_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_034771c40f9d_2)
def roleFor_034771c40f9d_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_034771c40f9d_2 p q e cat then some "应办事项" else none
theorem rule_034771c40f9d_2 (p q e : Bool) (cat : String) :
    roleFor_034771c40f9d_2 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_034771c40f9d_2 := by
  simp [roleFor_034771c40f9d_2, inClass_034771c40f9d_2, and_assoc]
example : roleFor_034771c40f9d_2 true true false "公民" = some "应办事项" := by decide
example : roleFor_034771c40f9d_2 true true false "其他组织" = some "应办事项" := by decide
example : roleFor_034771c40f9d_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_034771c40f9d_2 true false false "公民" = none := by decide
example : roleFor_034771c40f9d_2 true true true "公民" = none := by decide

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十九条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_7debec27dd99_19 : List String := ["人民法院", "人民检察院"]
def inClass_7debec27dd99_19 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7debec27dd99_19)
def roleFor_7debec27dd99_19 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7debec27dd99_19 p q e cat then some "原文并列范围" else none
theorem rule_7debec27dd99_19 (p q e : Bool) (cat : String) :
    roleFor_7debec27dd99_19 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7debec27dd99_19 := by
  simp [roleFor_7debec27dd99_19, inClass_7debec27dd99_19, and_assoc]
example : roleFor_7debec27dd99_19 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_7debec27dd99_19 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_7debec27dd99_19 true true false "未列入的其他类别" = none := by decide
example : roleFor_7debec27dd99_19 true false false "人民法院" = none := by decide
example : roleFor_7debec27dd99_19 true true true "人民法院" = none := by decide

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十八条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_626c251a338b_18 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_626c251a338b_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_626c251a338b_18)
def roleFor_626c251a338b_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_626c251a338b_18 p q e cat then some "原文并列范围" else none
theorem rule_626c251a338b_18 (p q e : Bool) (cat : String) :
    roleFor_626c251a338b_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_626c251a338b_18 := by
  simp [roleFor_626c251a338b_18, inClass_626c251a338b_18, and_assoc]
example : roleFor_626c251a338b_18 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_626c251a338b_18 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_626c251a338b_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_626c251a338b_18 true false false "工会" = none := by decide
example : roleFor_626c251a338b_18 true true true "工会" = none := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_1228c84fcc44_39 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_1228c84fcc44_39 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1228c84fcc44_39)
def roleFor_1228c84fcc44_39 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1228c84fcc44_39 p q e cat then some "原文并列范围" else none
theorem rule_1228c84fcc44_39 (p q e : Bool) (cat : String) :
    roleFor_1228c84fcc44_39 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1228c84fcc44_39 := by
  simp [roleFor_1228c84fcc44_39, inClass_1228c84fcc44_39, and_assoc]
example : roleFor_1228c84fcc44_39 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_1228c84fcc44_39 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_1228c84fcc44_39 true true false "未列入的其他类别" = none := by decide
example : roleFor_1228c84fcc44_39 true false false "乡人民政府" = none := by decide
example : roleFor_1228c84fcc44_39 true true true "乡人民政府" = none := by decide

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第二条（节选）　机关、团体、企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_98b3c83a6de2_2 : List String := ["机关", "团体", "企业", "事业单位"]
def inClass_98b3c83a6de2_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_98b3c83a6de2_2)
def roleFor_98b3c83a6de2_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_98b3c83a6de2_2 p q e cat then some "原文并列范围" else none
theorem rule_98b3c83a6de2_2 (p q e : Bool) (cat : String) :
    roleFor_98b3c83a6de2_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_98b3c83a6de2_2 := by
  simp [roleFor_98b3c83a6de2_2, inClass_98b3c83a6de2_2, and_assoc]
example : roleFor_98b3c83a6de2_2 true true false "机关" = some "原文并列范围" := by decide
example : roleFor_98b3c83a6de2_2 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_98b3c83a6de2_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_98b3c83a6de2_2 true false false "机关" = none := by decide
example : roleFor_98b3c83a6de2_2 true true true "机关" = none := by decide

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第九条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_7a3dcbde77b3_9 : List String := ["乡人民政府", "镇人民政府"]
def inClass_7a3dcbde77b3_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7a3dcbde77b3_9)
def roleFor_7a3dcbde77b3_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7a3dcbde77b3_9 p q e cat then some "原文并列范围" else none
theorem rule_7a3dcbde77b3_9 (p q e : Bool) (cat : String) :
    roleFor_7a3dcbde77b3_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7a3dcbde77b3_9 := by
  simp [roleFor_7a3dcbde77b3_9, inClass_7a3dcbde77b3_9, and_assoc]
example : roleFor_7a3dcbde77b3_9 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_7a3dcbde77b3_9 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_7a3dcbde77b3_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_7a3dcbde77b3_9 true false false "乡人民政府" = none := by decide
example : roleFor_7a3dcbde77b3_9 true true true "乡人民政府" = none := by decide

end LocalLaw.Supplement
