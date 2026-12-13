import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十二条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_ac22b8742974_22 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_ac22b8742974_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_ac22b8742974_22)
def roleFor_ac22b8742974_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_ac22b8742974_22 p q e cat then some "原文并列范围" else none
theorem rule_ac22b8742974_22 (p q e : Bool) (cat : String) :
    roleFor_ac22b8742974_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_ac22b8742974_22 := by
  simp [roleFor_ac22b8742974_22, inClass_ac22b8742974_22, and_assoc]
example : roleFor_ac22b8742974_22 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_ac22b8742974_22 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_ac22b8742974_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_ac22b8742974_22 true false false "市人民政府" = none := by decide
example : roleFor_ac22b8742974_22 true true true "市人民政府" = none := by decide

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_0c30386814eb_6 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_0c30386814eb_6 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0c30386814eb_6)
def roleFor_0c30386814eb_6 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0c30386814eb_6 p q e cat then some "原文并列范围" else none
theorem rule_0c30386814eb_6 (p q e : Bool) (cat : String) :
    roleFor_0c30386814eb_6 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0c30386814eb_6 := by
  simp [roleFor_0c30386814eb_6, inClass_0c30386814eb_6, and_assoc]
example : roleFor_0c30386814eb_6 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_0c30386814eb_6 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_0c30386814eb_6 true true false "未列入的其他类别" = none := by decide
example : roleFor_0c30386814eb_6 true false false "工会" = none := by decide
example : roleFor_0c30386814eb_6 true true true "工会" = none := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第十八条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_dd8c7fba045f_18 : List String := ["人民法院", "人民检察院"]
def inClass_dd8c7fba045f_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dd8c7fba045f_18)
def roleFor_dd8c7fba045f_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dd8c7fba045f_18 p q e cat then some "原文并列范围" else none
theorem rule_dd8c7fba045f_18 (p q e : Bool) (cat : String) :
    roleFor_dd8c7fba045f_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dd8c7fba045f_18 := by
  simp [roleFor_dd8c7fba045f_18, inClass_dd8c7fba045f_18, and_assoc]
example : roleFor_dd8c7fba045f_18 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_dd8c7fba045f_18 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_dd8c7fba045f_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_dd8c7fba045f_18 true false false "人民法院" = none := by decide
example : roleFor_dd8c7fba045f_18 true true true "人民法院" = none := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十四条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_dd8c7fba045f_24 : List String := ["村民委员会", "居民委员会"]
def inClass_dd8c7fba045f_24 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dd8c7fba045f_24)
def roleFor_dd8c7fba045f_24 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dd8c7fba045f_24 p q e cat then some "原文并列范围" else none
theorem rule_dd8c7fba045f_24 (p q e : Bool) (cat : String) :
    roleFor_dd8c7fba045f_24 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dd8c7fba045f_24 := by
  simp [roleFor_dd8c7fba045f_24, inClass_dd8c7fba045f_24, and_assoc]
example : roleFor_dd8c7fba045f_24 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_dd8c7fba045f_24 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_dd8c7fba045f_24 true true false "未列入的其他类别" = none := by decide
example : roleFor_dd8c7fba045f_24 true false false "村民委员会" = none := by decide
example : roleFor_dd8c7fba045f_24 true true true "村民委员会" = none := by decide

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第二十五条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_dd8c7fba045f_25 : List String := ["村民委员会", "居民委员会"]
def inClass_dd8c7fba045f_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_dd8c7fba045f_25)
def roleFor_dd8c7fba045f_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_dd8c7fba045f_25 p q e cat then some "原文并列范围" else none
theorem rule_dd8c7fba045f_25 (p q e : Bool) (cat : String) :
    roleFor_dd8c7fba045f_25 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_dd8c7fba045f_25 := by
  simp [roleFor_dd8c7fba045f_25, inClass_dd8c7fba045f_25, and_assoc]
example : roleFor_dd8c7fba045f_25 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_dd8c7fba045f_25 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_dd8c7fba045f_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_dd8c7fba045f_25 true false false "村民委员会" = none := by decide
example : roleFor_dd8c7fba045f_25 true true true "村民委员会" = none := by decide

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第十八条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_0a2b1f5bf235_18 : List String := ["单位", "个人"]
def inClass_0a2b1f5bf235_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_0a2b1f5bf235_18)
def roleFor_0a2b1f5bf235_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_0a2b1f5bf235_18 p q e cat then some "应办事项" else none
theorem rule_0a2b1f5bf235_18 (p q e : Bool) (cat : String) :
    roleFor_0a2b1f5bf235_18 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_0a2b1f5bf235_18 := by
  simp [roleFor_0a2b1f5bf235_18, inClass_0a2b1f5bf235_18, and_assoc]
example : roleFor_0a2b1f5bf235_18 true true false "单位" = some "应办事项" := by decide
example : roleFor_0a2b1f5bf235_18 true true false "个人" = some "应办事项" := by decide
example : roleFor_0a2b1f5bf235_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_0a2b1f5bf235_18 true false false "单位" = none := by decide
example : roleFor_0a2b1f5bf235_18 true true true "单位" = none := by decide

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第四十六条（节选）　村民委员会、居民委员会
按并列称谓核对人员和机关范围
-/
def participants_003a0d56f5bc_46 : List String := ["村民委员会", "居民委员会"]
def inClass_003a0d56f5bc_46 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_003a0d56f5bc_46)
def roleFor_003a0d56f5bc_46 (p q e : Bool) (cat : String) : Option String :=
  if inClass_003a0d56f5bc_46 p q e cat then some "原文并列范围" else none
theorem rule_003a0d56f5bc_46 (p q e : Bool) (cat : String) :
    roleFor_003a0d56f5bc_46 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_003a0d56f5bc_46 := by
  simp [roleFor_003a0d56f5bc_46, inClass_003a0d56f5bc_46, and_assoc]
example : roleFor_003a0d56f5bc_46 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_003a0d56f5bc_46 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_003a0d56f5bc_46 true true false "未列入的其他类别" = none := by decide
example : roleFor_003a0d56f5bc_46 true false false "村民委员会" = none := by decide
example : roleFor_003a0d56f5bc_46 true true true "村民委员会" = none := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第三十三条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_2393661c19f3_33 : List String := ["单位", "个人"]
def inClass_2393661c19f3_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_2393661c19f3_33)
def roleFor_2393661c19f3_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_2393661c19f3_33 p q e cat then some "原文并列范围" else none
theorem rule_2393661c19f3_33 (p q e : Bool) (cat : String) :
    roleFor_2393661c19f3_33 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_2393661c19f3_33 := by
  simp [roleFor_2393661c19f3_33, inClass_2393661c19f3_33, and_assoc]
example : roleFor_2393661c19f3_33 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_2393661c19f3_33 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_2393661c19f3_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_2393661c19f3_33 true false false "单位" = none := by decide
example : roleFor_2393661c19f3_33 true true true "单位" = none := by decide

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十六条（节选）　市、县（市、区）人民政府
按并列称谓核对人员和机关范围
-/
def participants_933d4736365f_36 : List String := ["市人民政府", "县人民政府", "县级市人民政府", "区人民政府"]
def inClass_933d4736365f_36 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_933d4736365f_36)
def roleFor_933d4736365f_36 (p q e : Bool) (cat : String) : Option String :=
  if inClass_933d4736365f_36 p q e cat then some "原文并列范围" else none
theorem rule_933d4736365f_36 (p q e : Bool) (cat : String) :
    roleFor_933d4736365f_36 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_933d4736365f_36 := by
  simp [roleFor_933d4736365f_36, inClass_933d4736365f_36, and_assoc]
example : roleFor_933d4736365f_36 true true false "市人民政府" = some "原文并列范围" := by decide
example : roleFor_933d4736365f_36 true true false "区人民政府" = some "原文并列范围" := by decide
example : roleFor_933d4736365f_36 true true false "未列入的其他类别" = none := by decide
example : roleFor_933d4736365f_36 true false false "市人民政府" = none := by decide
example : roleFor_933d4736365f_36 true true true "市人民政府" = none := by decide

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十八条（节选）　乡（镇）人民政府
按并列称谓核对人员和机关范围
-/
def participants_09d692cefa33_18 : List String := ["乡人民政府", "镇人民政府"]
def inClass_09d692cefa33_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_09d692cefa33_18)
def roleFor_09d692cefa33_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_09d692cefa33_18 p q e cat then some "原文并列范围" else none
theorem rule_09d692cefa33_18 (p q e : Bool) (cat : String) :
    roleFor_09d692cefa33_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_09d692cefa33_18 := by
  simp [roleFor_09d692cefa33_18, inClass_09d692cefa33_18, and_assoc]
example : roleFor_09d692cefa33_18 true true false "乡人民政府" = some "原文并列范围" := by decide
example : roleFor_09d692cefa33_18 true true false "镇人民政府" = some "原文并列范围" := by decide
example : roleFor_09d692cefa33_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_09d692cefa33_18 true false false "乡人民政府" = none := by decide
example : roleFor_09d692cefa33_18 true true true "乡人民政府" = none := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第十八条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_bad29c58b597_18 : List String := ["单位", "个人"]
def inClass_bad29c58b597_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bad29c58b597_18)
def roleFor_bad29c58b597_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bad29c58b597_18 p q e cat then some "禁止事项" else none
theorem rule_bad29c58b597_18 (p q e : Bool) (cat : String) :
    roleFor_bad29c58b597_18 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bad29c58b597_18 := by
  simp [roleFor_bad29c58b597_18, inClass_bad29c58b597_18, and_assoc]
example : roleFor_bad29c58b597_18 true true false "单位" = some "禁止事项" := by decide
example : roleFor_bad29c58b597_18 true true false "个人" = some "禁止事项" := by decide
example : roleFor_bad29c58b597_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_bad29c58b597_18 true false false "单位" = none := by decide
example : roleFor_bad29c58b597_18 true true true "单位" = none := by decide

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第九条（节选）　公民、法人和其他组织
按并列称谓核对人员和机关范围
-/
def participants_07f71b14e6f5_9 : List String := ["公民", "法人", "其他组织"]
def inClass_07f71b14e6f5_9 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_07f71b14e6f5_9)
def roleFor_07f71b14e6f5_9 (p q e : Bool) (cat : String) : Option String :=
  if inClass_07f71b14e6f5_9 p q e cat then some "原文并列范围" else none
theorem rule_07f71b14e6f5_9 (p q e : Bool) (cat : String) :
    roleFor_07f71b14e6f5_9 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_07f71b14e6f5_9 := by
  simp [roleFor_07f71b14e6f5_9, inClass_07f71b14e6f5_9, and_assoc]
example : roleFor_07f71b14e6f5_9 true true false "公民" = some "原文并列范围" := by decide
example : roleFor_07f71b14e6f5_9 true true false "其他组织" = some "原文并列范围" := by decide
example : roleFor_07f71b14e6f5_9 true true false "未列入的其他类别" = none := by decide
example : roleFor_07f71b14e6f5_9 true false false "公民" = none := by decide
example : roleFor_07f71b14e6f5_9 true true true "公民" = none := by decide

end LocalLaw.Supplement
