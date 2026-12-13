import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第四十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ab2b47c563df_40 : List String := ["单位", "个人"]
def inClass_ab2b47c563df_40 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ab2b47c563df_40)
def roleFor_ab2b47c563df_40 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ab2b47c563df_40 p q e cat then some "原文并列范围" else none
theorem rule_ab2b47c563df_40 (p q e : Bool) (cat : String) :
    roleFor_ab2b47c563df_40 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ab2b47c563df_40 := by
  simp [roleFor_ab2b47c563df_40, inClass_ab2b47c563df_40, and_assoc]
example : roleFor_ab2b47c563df_40 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ab2b47c563df_40 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ab2b47c563df_40 true true false "未列入的其他类别" = none := by decide
example : roleFor_ab2b47c563df_40 true false false "单位" = none := by decide
example : roleFor_ab2b47c563df_40 true true true "单位" = none := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_77cfc6987009_9 : List String := ["单位", "个人"]
def inClass_77cfc6987009_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_77cfc6987009_9)
def roleFor_77cfc6987009_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_77cfc6987009_9 p q e cat then some "原文并列范围" else none
theorem rule_77cfc6987009_9 (p q e : Bool) (cat : String) :
    roleFor_77cfc6987009_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_77cfc6987009_9 := by
  simp [roleFor_77cfc6987009_9, inClass_77cfc6987009_9, and_assoc]
example : roleFor_77cfc6987009_9 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_77cfc6987009_9 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_77cfc6987009_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_77cfc6987009_9 true false false "单位" = none := by decide
example : roleFor_77cfc6987009_9 true true true "单位" = none := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十一条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_77cfc6987009_11 : List String := ["单位", "个人"]
def inClass_77cfc6987009_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_77cfc6987009_11)
def roleFor_77cfc6987009_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_77cfc6987009_11 p q e cat then some "禁止事项" else none
theorem rule_77cfc6987009_11 (p q e : Bool) (cat : String) :
    roleFor_77cfc6987009_11 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_77cfc6987009_11 := by
  simp [roleFor_77cfc6987009_11, inClass_77cfc6987009_11, and_assoc]
example : roleFor_77cfc6987009_11 true true false "单位" = some "禁止事项" := by decide
example : roleFor_77cfc6987009_11 true true false "个人" = some "禁止事项" := by decide
example : roleFor_77cfc6987009_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_77cfc6987009_11 true false false "单位" = none := by decide
example : roleFor_77cfc6987009_11 true true true "单位" = none := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_77cfc6987009_18 : List String := ["单位", "个人"]
def inClass_77cfc6987009_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_77cfc6987009_18)
def roleFor_77cfc6987009_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_77cfc6987009_18 p q e cat then some "禁止事项" else none
theorem rule_77cfc6987009_18 (p q e : Bool) (cat : String) :
    roleFor_77cfc6987009_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_77cfc6987009_18 := by
  simp [roleFor_77cfc6987009_18, inClass_77cfc6987009_18, and_assoc]
example : roleFor_77cfc6987009_18 true true false "单位" = some "禁止事项" := by decide
example : roleFor_77cfc6987009_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_77cfc6987009_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_77cfc6987009_18 true false false "单位" = none := by decide
example : roleFor_77cfc6987009_18 true true true "单位" = none := by decide

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十一条（节选）　工会、共青团、妇联
按并列称谓核对人员和机关范围
-/
def participants_3bca8d2c5830_31 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_3bca8d2c5830_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_3bca8d2c5830_31)
def roleFor_3bca8d2c5830_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_3bca8d2c5830_31 p q e cat then some "原文并列范围" else none
theorem rule_3bca8d2c5830_31 (p q e : Bool) (cat : String) :
    roleFor_3bca8d2c5830_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_3bca8d2c5830_31 := by
  simp [roleFor_3bca8d2c5830_31, inClass_3bca8d2c5830_31, and_assoc]
example : roleFor_3bca8d2c5830_31 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_3bca8d2c5830_31 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_3bca8d2c5830_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_3bca8d2c5830_31 true false false "工会" = none := by decide
example : roleFor_3bca8d2c5830_31 true true true "工会" = none := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第七条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_8c87335f528a_7 : List String := ["人民法院", "人民检察院"]
def inClass_8c87335f528a_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_8c87335f528a_7)
def roleFor_8c87335f528a_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_8c87335f528a_7 p q e cat then some "原文并列范围" else none
theorem rule_8c87335f528a_7 (p q e : Bool) (cat : String) :
    roleFor_8c87335f528a_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_8c87335f528a_7 := by
  simp [roleFor_8c87335f528a_7, inClass_8c87335f528a_7, and_assoc]
example : roleFor_8c87335f528a_7 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_8c87335f528a_7 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_8c87335f528a_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_8c87335f528a_7 true false false "人民法院" = none := by decide
example : roleFor_8c87335f528a_7 true true true "人民法院" = none := by decide

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十条（节选）　单位、个人
按并列称谓核对人员和机关范围
-/
def participants_ac5a545a3520_10 : List String := ["单位", "个人"]
def inClass_ac5a545a3520_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ac5a545a3520_10)
def roleFor_ac5a545a3520_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ac5a545a3520_10 p q e cat then some "原文并列范围" else none
theorem rule_ac5a545a3520_10 (p q e : Bool) (cat : String) :
    roleFor_ac5a545a3520_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ac5a545a3520_10 := by
  simp [roleFor_ac5a545a3520_10, inClass_ac5a545a3520_10, and_assoc]
example : roleFor_ac5a545a3520_10 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ac5a545a3520_10 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ac5a545a3520_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_ac5a545a3520_10 true false false "单位" = none := by decide
example : roleFor_ac5a545a3520_10 true true true "单位" = none := by decide

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_065fd24002b8_67 : List String := ["企业", "事业单位"]
def inClass_065fd24002b8_67 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_065fd24002b8_67)
def roleFor_065fd24002b8_67 (p q e : Bool) (cat : String) : Option String :=
  if inClass_065fd24002b8_67 p q e cat then some "原文并列范围" else none
theorem rule_065fd24002b8_67 (p q e : Bool) (cat : String) :
    roleFor_065fd24002b8_67 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_065fd24002b8_67 := by
  simp [roleFor_065fd24002b8_67, inClass_065fd24002b8_67, and_assoc]
example : roleFor_065fd24002b8_67 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_065fd24002b8_67 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_065fd24002b8_67 true true false "未列入的其他类别" = none := by decide
example : roleFor_065fd24002b8_67 true false false "企业" = none := by decide
example : roleFor_065fd24002b8_67 true true true "企业" = none := by decide

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第七条（节选）　乡镇人民政府负责
地方分句所列主体与事项类别
-/
def participants_6294190bf7d2_7 : List String := ["乡人民政府", "镇人民政府"]
def inClass_6294190bf7d2_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6294190bf7d2_7)
def roleFor_6294190bf7d2_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6294190bf7d2_7 p q e cat then some "职责范围" else none
theorem rule_6294190bf7d2_7 (p q e : Bool) (cat : String) :
    roleFor_6294190bf7d2_7 p q e cat = some "职责范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6294190bf7d2_7 := by
  simp [roleFor_6294190bf7d2_7, inClass_6294190bf7d2_7, and_assoc]
example : roleFor_6294190bf7d2_7 true true false "乡人民政府" = some "职责范围" := by decide
example : roleFor_6294190bf7d2_7 true true false "镇人民政府" = some "职责范围" := by decide
example : roleFor_6294190bf7d2_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_6294190bf7d2_7 true false false "乡人民政府" = none := by decide
example : roleFor_6294190bf7d2_7 true true true "乡人民政府" = none := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十一条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_e776f1680922_31 : List String := ["单位", "个人"]
def inClass_e776f1680922_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e776f1680922_31)
def roleFor_e776f1680922_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e776f1680922_31 p q e cat then some "禁止事项" else none
theorem rule_e776f1680922_31 (p q e : Bool) (cat : String) :
    roleFor_e776f1680922_31 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e776f1680922_31 := by
  simp [roleFor_e776f1680922_31, inClass_e776f1680922_31, and_assoc]
example : roleFor_e776f1680922_31 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e776f1680922_31 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e776f1680922_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_e776f1680922_31 true false false "单位" = none := by decide
example : roleFor_e776f1680922_31 true true true "单位" = none := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十四条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_e776f1680922_34 : List String := ["乡人民政府", "镇人民政府"]
def inClass_e776f1680922_34 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e776f1680922_34)
def roleFor_e776f1680922_34 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e776f1680922_34 p q e cat then some "原文并列范围" else none
theorem rule_e776f1680922_34 (p q e : Bool) (cat : String) :
    roleFor_e776f1680922_34 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e776f1680922_34 := by
  simp [roleFor_e776f1680922_34, inClass_e776f1680922_34, and_assoc]
example : roleFor_e776f1680922_34 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_e776f1680922_34 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_e776f1680922_34 true true false "未列入的其他类别" = none := by decide
example : roleFor_e776f1680922_34 true false false "乡人民政府" = none := by decide
example : roleFor_e776f1680922_34 true true true "乡人民政府" = none := by decide

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_7470114e96e0_2 : List String := ["单位", "个人"]
def inClass_7470114e96e0_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7470114e96e0_2)
def roleFor_7470114e96e0_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7470114e96e0_2 p q e cat then some "原文并列范围" else none
theorem rule_7470114e96e0_2 (p q e : Bool) (cat : String) :
    roleFor_7470114e96e0_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7470114e96e0_2 := by
  simp [roleFor_7470114e96e0_2, inClass_7470114e96e0_2, and_assoc]
example : roleFor_7470114e96e0_2 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_7470114e96e0_2 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_7470114e96e0_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_7470114e96e0_2 true false false "单位" = none := by decide
example : roleFor_7470114e96e0_2 true true true "单位" = none := by decide

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第九条（节选）　组织和个人有权
地方分句所列主体与事项类别
-/
def participants_e5c89c2fbe26_9 : List String := ["组织", "个人"]
def inClass_e5c89c2fbe26_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e5c89c2fbe26_9)
def roleFor_e5c89c2fbe26_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e5c89c2fbe26_9 p q e cat then some "权利事项" else none
theorem rule_e5c89c2fbe26_9 (p q e : Bool) (cat : String) :
    roleFor_e5c89c2fbe26_9 p q e cat = some "权利事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e5c89c2fbe26_9 := by
  simp [roleFor_e5c89c2fbe26_9, inClass_e5c89c2fbe26_9, and_assoc]
example : roleFor_e5c89c2fbe26_9 true true false "组织" = some "权利事项" := by decide
example : roleFor_e5c89c2fbe26_9 true true false "个人" = some "权利事项" := by decide
example : roleFor_e5c89c2fbe26_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_e5c89c2fbe26_9 true false false "组织" = none := by decide
example : roleFor_e5c89c2fbe26_9 true true true "组织" = none := by decide

end LocalLaw.Supplement
