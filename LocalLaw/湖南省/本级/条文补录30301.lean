import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第三条（节选）　县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_c80f74b9c063_3 : List String := ["县人民政府", "县级市人民政府", "区人民政府"]
def inClass_c80f74b9c063_3 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c80f74b9c063_3)
def roleFor_c80f74b9c063_3 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c80f74b9c063_3 p q e cat then some "原文并列范围" else none
theorem rule_c80f74b9c063_3 (p q e : Bool) (cat : String) :
    roleFor_c80f74b9c063_3 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c80f74b9c063_3 := by
  simp [roleFor_c80f74b9c063_3, inClass_c80f74b9c063_3, and_assoc]
example : roleFor_c80f74b9c063_3 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_c80f74b9c063_3 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_c80f74b9c063_3 true true false "未列入的其他类别" = none := by decide
example : roleFor_c80f74b9c063_3 true false false "县人民政府" = none := by decide
example : roleFor_c80f74b9c063_3 true true true "县人民政府" = none := by decide

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第十一条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_7d0b331d56b6_11 : List String := ["单位", "个人"]
def inClass_7d0b331d56b6_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7d0b331d56b6_11)
def roleFor_7d0b331d56b6_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7d0b331d56b6_11 p q e cat then some "禁止事项" else none
theorem rule_7d0b331d56b6_11 (p q e : Bool) (cat : String) :
    roleFor_7d0b331d56b6_11 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7d0b331d56b6_11 := by
  simp [roleFor_7d0b331d56b6_11, inClass_7d0b331d56b6_11, and_assoc]
example : roleFor_7d0b331d56b6_11 true true false "单位" = some "禁止事项" := by decide
example : roleFor_7d0b331d56b6_11 true true false "个人" = some "禁止事项" := by decide
example : roleFor_7d0b331d56b6_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_7d0b331d56b6_11 true false false "单位" = none := by decide
example : roleFor_7d0b331d56b6_11 true true true "单位" = none := by decide

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十五条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_953d6b5ac9f7_15 : List String := ["人民法院", "人民检察院"]
def inClass_953d6b5ac9f7_15 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_953d6b5ac9f7_15)
def roleFor_953d6b5ac9f7_15 (p q e : Bool) (cat : String) : Option String :=
  if inClass_953d6b5ac9f7_15 p q e cat then some "原文并列范围" else none
theorem rule_953d6b5ac9f7_15 (p q e : Bool) (cat : String) :
    roleFor_953d6b5ac9f7_15 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_953d6b5ac9f7_15 := by
  simp [roleFor_953d6b5ac9f7_15, inClass_953d6b5ac9f7_15, and_assoc]
example : roleFor_953d6b5ac9f7_15 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_953d6b5ac9f7_15 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_953d6b5ac9f7_15 true true false "未列入的其他类别" = none := by decide
example : roleFor_953d6b5ac9f7_15 true false false "人民法院" = none := by decide
example : roleFor_953d6b5ac9f7_15 true true true "人民法院" = none := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第七条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_47a5c4ea0190_7 : List String := ["企业", "事业单位"]
def inClass_47a5c4ea0190_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_47a5c4ea0190_7)
def roleFor_47a5c4ea0190_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_47a5c4ea0190_7 p q e cat then some "原文并列范围" else none
theorem rule_47a5c4ea0190_7 (p q e : Bool) (cat : String) :
    roleFor_47a5c4ea0190_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_47a5c4ea0190_7 := by
  simp [roleFor_47a5c4ea0190_7, inClass_47a5c4ea0190_7, and_assoc]
example : roleFor_47a5c4ea0190_7 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_47a5c4ea0190_7 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_47a5c4ea0190_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_47a5c4ea0190_7 true false false "企业" = none := by decide
example : roleFor_47a5c4ea0190_7 true true true "企业" = none := by decide

/- 《湖南省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819cf545ab7
原文节选
第二十四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_47a5c4ea0190_24 : List String := ["单位", "个人"]
def inClass_47a5c4ea0190_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_47a5c4ea0190_24)
def roleFor_47a5c4ea0190_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_47a5c4ea0190_24 p q e cat then some "禁止事项" else none
theorem rule_47a5c4ea0190_24 (p q e : Bool) (cat : String) :
    roleFor_47a5c4ea0190_24 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_47a5c4ea0190_24 := by
  simp [roleFor_47a5c4ea0190_24, inClass_47a5c4ea0190_24, and_assoc]
example : roleFor_47a5c4ea0190_24 true true false "单位" = some "禁止事项" := by decide
example : roleFor_47a5c4ea0190_24 true true false "个人" = some "禁止事项" := by decide
example : roleFor_47a5c4ea0190_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_47a5c4ea0190_24 true false false "单位" = none := by decide
example : roleFor_47a5c4ea0190_24 true true true "单位" = none := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第三十一条（节选）　乡镇人民政府
按并列称谓核对人员和机关范围
-/
def participants_796b1feae33f_31 : List String := ["乡人民政府", "镇人民政府"]
def inClass_796b1feae33f_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_796b1feae33f_31)
def roleFor_796b1feae33f_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_796b1feae33f_31 p q e cat then some "原文并列范围" else none
theorem rule_796b1feae33f_31 (p q e : Bool) (cat : String) :
    roleFor_796b1feae33f_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_796b1feae33f_31 := by
  simp [roleFor_796b1feae33f_31, inClass_796b1feae33f_31, and_assoc]
example : roleFor_796b1feae33f_31 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_796b1feae33f_31 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_796b1feae33f_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_796b1feae33f_31 true false false "乡人民政府" = none := by decide
example : roleFor_796b1feae33f_31 true true true "乡人民政府" = none := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_6541e4dba106_8 : List String := ["单位", "个人"]
def inClass_6541e4dba106_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6541e4dba106_8)
def roleFor_6541e4dba106_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6541e4dba106_8 p q e cat then some "应办事项" else none
theorem rule_6541e4dba106_8 (p q e : Bool) (cat : String) :
    roleFor_6541e4dba106_8 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6541e4dba106_8 := by
  simp [roleFor_6541e4dba106_8, inClass_6541e4dba106_8, and_assoc]
example : roleFor_6541e4dba106_8 true true false "单位" = some "应办事项" := by decide
example : roleFor_6541e4dba106_8 true true false "个人" = some "应办事项" := by decide
example : roleFor_6541e4dba106_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_6541e4dba106_8 true false false "单位" = none := by decide
example : roleFor_6541e4dba106_8 true true true "单位" = none := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第九条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_aee67845f267_9 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_aee67845f267_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_aee67845f267_9)
def roleFor_aee67845f267_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_aee67845f267_9 p q e cat then some "原文并列范围" else none
theorem rule_aee67845f267_9 (p q e : Bool) (cat : String) :
    roleFor_aee67845f267_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_aee67845f267_9 := by
  simp [roleFor_aee67845f267_9, inClass_aee67845f267_9, and_assoc]
example : roleFor_aee67845f267_9 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_aee67845f267_9 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_aee67845f267_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_aee67845f267_9 true false false "乡人民政府" = none := by decide
example : roleFor_aee67845f267_9 true true true "乡人民政府" = none := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第十条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_aee67845f267_10 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_aee67845f267_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_aee67845f267_10)
def roleFor_aee67845f267_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_aee67845f267_10 p q e cat then some "原文并列范围" else none
theorem rule_aee67845f267_10 (p q e : Bool) (cat : String) :
    roleFor_aee67845f267_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_aee67845f267_10 := by
  simp [roleFor_aee67845f267_10, inClass_aee67845f267_10, and_assoc]
example : roleFor_aee67845f267_10 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_aee67845f267_10 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_aee67845f267_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_aee67845f267_10 true false false "乡人民政府" = none := by decide
example : roleFor_aee67845f267_10 true true true "乡人民政府" = none := by decide

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_aee67845f267_23 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_aee67845f267_23 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_aee67845f267_23)
def roleFor_aee67845f267_23 (p q e : Bool) (cat : String) : Option String :=
  if inClass_aee67845f267_23 p q e cat then some "原文并列范围" else none
theorem rule_aee67845f267_23 (p q e : Bool) (cat : String) :
    roleFor_aee67845f267_23 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_aee67845f267_23 := by
  simp [roleFor_aee67845f267_23, inClass_aee67845f267_23, and_assoc]
example : roleFor_aee67845f267_23 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_aee67845f267_23 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_aee67845f267_23 true true false "未列入的其他类别" = none := by decide
example : roleFor_aee67845f267_23 true false false "乡人民政府" = none := by decide
example : roleFor_aee67845f267_23 true true true "乡人民政府" = none := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十二条（节选）　单位或者个人
按并列称谓核对人员和机关范围
-/
def participants_0dada6e1046a_22 : List String := ["单位", "个人"]
def inClass_0dada6e1046a_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0dada6e1046a_22)
def roleFor_0dada6e1046a_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0dada6e1046a_22 p q e cat then some "原文并列范围" else none
theorem rule_0dada6e1046a_22 (p q e : Bool) (cat : String) :
    roleFor_0dada6e1046a_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0dada6e1046a_22 := by
  simp [roleFor_0dada6e1046a_22, inClass_0dada6e1046a_22, and_assoc]
example : roleFor_0dada6e1046a_22 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_0dada6e1046a_22 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_0dada6e1046a_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_0dada6e1046a_22 true false false "单位" = none := by decide
example : roleFor_0dada6e1046a_22 true true true "单位" = none := by decide

/- 《湖南省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05c07de3c5ac8
原文节选
第二十七条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_0dada6e1046a_27 : List String := ["单位", "个人"]
def inClass_0dada6e1046a_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0dada6e1046a_27)
def roleFor_0dada6e1046a_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0dada6e1046a_27 p q e cat then some "原文并列范围" else none
theorem rule_0dada6e1046a_27 (p q e : Bool) (cat : String) :
    roleFor_0dada6e1046a_27 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0dada6e1046a_27 := by
  simp [roleFor_0dada6e1046a_27, inClass_0dada6e1046a_27, and_assoc]
example : roleFor_0dada6e1046a_27 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_0dada6e1046a_27 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_0dada6e1046a_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_0dada6e1046a_27 true false false "单位" = none := by decide
example : roleFor_0dada6e1046a_27 true true true "单位" = none := by decide

/- 《湖南省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937d14391691
原文节选
第三十二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_38973eedc423_32 : List String := ["单位", "个人"]
def inClass_38973eedc423_32 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_38973eedc423_32)
def roleFor_38973eedc423_32 (p q e : Bool) (cat : String) : Option String :=
  if inClass_38973eedc423_32 p q e cat then some "原文并列范围" else none
theorem rule_38973eedc423_32 (p q e : Bool) (cat : String) :
    roleFor_38973eedc423_32 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_38973eedc423_32 := by
  simp [roleFor_38973eedc423_32, inClass_38973eedc423_32, and_assoc]
example : roleFor_38973eedc423_32 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_38973eedc423_32 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_38973eedc423_32 true true false "未列入的其他类别" = none := by decide
example : roleFor_38973eedc423_32 true false false "单位" = none := by decide
example : roleFor_38973eedc423_32 true true true "单位" = none := by decide

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第十条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_786122e6c2d3_10 : List String := ["村民委员会", "居民委员会"]
def inClass_786122e6c2d3_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_786122e6c2d3_10)
def roleFor_786122e6c2d3_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_786122e6c2d3_10 p q e cat then some "原文并列范围" else none
theorem rule_786122e6c2d3_10 (p q e : Bool) (cat : String) :
    roleFor_786122e6c2d3_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_786122e6c2d3_10 := by
  simp [roleFor_786122e6c2d3_10, inClass_786122e6c2d3_10, and_assoc]
example : roleFor_786122e6c2d3_10 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_786122e6c2d3_10 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_786122e6c2d3_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_786122e6c2d3_10 true false false "村民委员会" = none := by decide
example : roleFor_786122e6c2d3_10 true true true "村民委员会" = none := by decide

end LocalLaw.Supplement
