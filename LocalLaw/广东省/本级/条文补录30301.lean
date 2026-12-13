import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第五条（节选）　乡镇人民政府或者街道办事处
按并列称谓核对人员和机关范围
-/
def participants_6697d04bee62_5 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_6697d04bee62_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6697d04bee62_5)
def roleFor_6697d04bee62_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6697d04bee62_5 p q e cat then some "原文并列范围" else none
theorem rule_6697d04bee62_5 (p q e : Bool) (cat : String) :
    roleFor_6697d04bee62_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6697d04bee62_5 := by
  simp [roleFor_6697d04bee62_5, inClass_6697d04bee62_5, and_assoc]
example : roleFor_6697d04bee62_5 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_6697d04bee62_5 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_6697d04bee62_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_6697d04bee62_5 true false false "乡人民政府" = none := by decide
example : roleFor_6697d04bee62_5 true true true "乡人民政府" = none := by decide

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第十二条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_49e727816ee5_12 : List String := ["组织", "个人"]
def inClass_49e727816ee5_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_49e727816ee5_12)
def roleFor_49e727816ee5_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_49e727816ee5_12 p q e cat then some "原文并列范围" else none
theorem rule_49e727816ee5_12 (p q e : Bool) (cat : String) :
    roleFor_49e727816ee5_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_49e727816ee5_12 := by
  simp [roleFor_49e727816ee5_12, inClass_49e727816ee5_12, and_assoc]
example : roleFor_49e727816ee5_12 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_49e727816ee5_12 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_49e727816ee5_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_49e727816ee5_12 true false false "组织" = none := by decide
example : roleFor_49e727816ee5_12 true true true "组织" = none := by decide

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十八条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_ba712d508c39_38 : List String := ["村民委员会", "居民委员会"]
def inClass_ba712d508c39_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ba712d508c39_38)
def roleFor_ba712d508c39_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ba712d508c39_38 p q e cat then some "原文并列范围" else none
theorem rule_ba712d508c39_38 (p q e : Bool) (cat : String) :
    roleFor_ba712d508c39_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ba712d508c39_38 := by
  simp [roleFor_ba712d508c39_38, inClass_ba712d508c39_38, and_assoc]
example : roleFor_ba712d508c39_38 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_ba712d508c39_38 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_ba712d508c39_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_ba712d508c39_38 true false false "村民委员会" = none := by decide
example : roleFor_ba712d508c39_38 true true true "村民委员会" = none := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_ffc39548f648_20 : List String := ["单位", "个人"]
def inClass_ffc39548f648_20 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ffc39548f648_20)
def roleFor_ffc39548f648_20 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ffc39548f648_20 p q e cat then some "应办事项" else none
theorem rule_ffc39548f648_20 (p q e : Bool) (cat : String) :
    roleFor_ffc39548f648_20 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ffc39548f648_20 := by
  simp [roleFor_ffc39548f648_20, inClass_ffc39548f648_20, and_assoc]
example : roleFor_ffc39548f648_20 true true false "单位" = some "应办事项" := by decide
example : roleFor_ffc39548f648_20 true true false "个人" = some "应办事项" := by decide
example : roleFor_ffc39548f648_20 true true false "未列入的其他类别" = none := by decide
example : roleFor_ffc39548f648_20 true false false "单位" = none := by decide
example : roleFor_ffc39548f648_20 true true true "单位" = none := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三十一条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_ffc39548f648_31 : List String := ["单位", "个人"]
def inClass_ffc39548f648_31 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ffc39548f648_31)
def roleFor_ffc39548f648_31 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ffc39548f648_31 p q e cat then some "原文并列范围" else none
theorem rule_ffc39548f648_31 (p q e : Bool) (cat : String) :
    roleFor_ffc39548f648_31 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ffc39548f648_31 := by
  simp [roleFor_ffc39548f648_31, inClass_ffc39548f648_31, and_assoc]
example : roleFor_ffc39548f648_31 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_ffc39548f648_31 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_ffc39548f648_31 true true false "未列入的其他类别" = none := by decide
example : roleFor_ffc39548f648_31 true false false "单位" = none := by decide
example : roleFor_ffc39548f648_31 true true true "单位" = none := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第六条（节选）　乡镇人民政府、街道办事处
按并列称谓核对人员和机关范围
-/
def participants_c93d9065b1c4_6 : List String := ["乡人民政府", "镇人民政府", "街道办事处"]
def inClass_c93d9065b1c4_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_c93d9065b1c4_6)
def roleFor_c93d9065b1c4_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_c93d9065b1c4_6 p q e cat then some "原文并列范围" else none
theorem rule_c93d9065b1c4_6 (p q e : Bool) (cat : String) :
    roleFor_c93d9065b1c4_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_c93d9065b1c4_6 := by
  simp [roleFor_c93d9065b1c4_6, inClass_c93d9065b1c4_6, and_assoc]
example : roleFor_c93d9065b1c4_6 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_c93d9065b1c4_6 true true false "街道办事处" = some "原文并列范围" := by decide
example : roleFor_c93d9065b1c4_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_c93d9065b1c4_6 true false false "乡人民政府" = none := by decide
example : roleFor_c93d9065b1c4_6 true true true "乡人民政府" = none := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十八条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_722b769ff7dd_18 : List String := ["人民法院", "人民检察院"]
def inClass_722b769ff7dd_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_722b769ff7dd_18)
def roleFor_722b769ff7dd_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_722b769ff7dd_18 p q e cat then some "原文并列范围" else none
theorem rule_722b769ff7dd_18 (p q e : Bool) (cat : String) :
    roleFor_722b769ff7dd_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_722b769ff7dd_18 := by
  simp [roleFor_722b769ff7dd_18, inClass_722b769ff7dd_18, and_assoc]
example : roleFor_722b769ff7dd_18 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_722b769ff7dd_18 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_722b769ff7dd_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_722b769ff7dd_18 true false false "人民法院" = none := by decide
example : roleFor_722b769ff7dd_18 true true true "人民法院" = none := by decide

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第十条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_4b047e1ff6a9_10 : List String := ["人民法院", "人民检察院"]
def inClass_4b047e1ff6a9_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_4b047e1ff6a9_10)
def roleFor_4b047e1ff6a9_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_4b047e1ff6a9_10 p q e cat then some "原文并列范围" else none
theorem rule_4b047e1ff6a9_10 (p q e : Bool) (cat : String) :
    roleFor_4b047e1ff6a9_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_4b047e1ff6a9_10 := by
  simp [roleFor_4b047e1ff6a9_10, inClass_4b047e1ff6a9_10, and_assoc]
example : roleFor_4b047e1ff6a9_10 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_4b047e1ff6a9_10 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_4b047e1ff6a9_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_4b047e1ff6a9_10 true false false "人民法院" = none := by decide
example : roleFor_4b047e1ff6a9_10 true true true "人民法院" = none := by decide

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第十条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_2602c837660d_10 : List String := ["村民委员会", "居民委员会"]
def inClass_2602c837660d_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2602c837660d_10)
def roleFor_2602c837660d_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2602c837660d_10 p q e cat then some "原文并列范围" else none
theorem rule_2602c837660d_10 (p q e : Bool) (cat : String) :
    roleFor_2602c837660d_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2602c837660d_10 := by
  simp [roleFor_2602c837660d_10, inClass_2602c837660d_10, and_assoc]
example : roleFor_2602c837660d_10 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_2602c837660d_10 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_2602c837660d_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_2602c837660d_10 true false false "村民委员会" = none := by decide
example : roleFor_2602c837660d_10 true true true "村民委员会" = none := by decide

end LocalLaw.Supplement
