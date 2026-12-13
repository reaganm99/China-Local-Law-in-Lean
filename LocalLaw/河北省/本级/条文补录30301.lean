import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五条（节选）　省、市、县人民政府
按并列称谓核对人员和机关范围
-/
def participants_53829ec33b70_5 : List String := ["省人民政府", "市人民政府", "县人民政府"]
def inClass_53829ec33b70_5 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_53829ec33b70_5)
def roleFor_53829ec33b70_5 (p q e : Bool) (cat : String) : Option String :=
  if inClass_53829ec33b70_5 p q e cat then some "原文并列范围" else none
theorem rule_53829ec33b70_5 (p q e : Bool) (cat : String) :
    roleFor_53829ec33b70_5 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_53829ec33b70_5 := by
  simp [roleFor_53829ec33b70_5, inClass_53829ec33b70_5, and_assoc]
example : roleFor_53829ec33b70_5 true true false "省人民政府" = some "原文并列范围" := by decide
example : roleFor_53829ec33b70_5 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_53829ec33b70_5 true true false "未列入的其他类别" = none := by decide
example : roleFor_53829ec33b70_5 true false false "省人民政府" = none := by decide
example : roleFor_53829ec33b70_5 true true true "省人民政府" = none := by decide

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第十四条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_d0d27f7af7c3_14 : List String := ["企业", "事业单位"]
def inClass_d0d27f7af7c3_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d0d27f7af7c3_14)
def roleFor_d0d27f7af7c3_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d0d27f7af7c3_14 p q e cat then some "原文并列范围" else none
theorem rule_d0d27f7af7c3_14 (p q e : Bool) (cat : String) :
    roleFor_d0d27f7af7c3_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d0d27f7af7c3_14 := by
  simp [roleFor_d0d27f7af7c3_14, inClass_d0d27f7af7c3_14, and_assoc]
example : roleFor_d0d27f7af7c3_14 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_d0d27f7af7c3_14 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_d0d27f7af7c3_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_d0d27f7af7c3_14 true false false "企业" = none := by decide
example : roleFor_d0d27f7af7c3_14 true true true "企业" = none := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会
按并列称谓核对人员和机关范围
-/
def participants_5afa12e380ba_7 : List String := ["工会", "共产主义青年团", "妇女联合会"]
def inClass_5afa12e380ba_7 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5afa12e380ba_7)
def roleFor_5afa12e380ba_7 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5afa12e380ba_7 p q e cat then some "原文并列范围" else none
theorem rule_5afa12e380ba_7 (p q e : Bool) (cat : String) :
    roleFor_5afa12e380ba_7 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5afa12e380ba_7 := by
  simp [roleFor_5afa12e380ba_7, inClass_5afa12e380ba_7, and_assoc]
example : roleFor_5afa12e380ba_7 true true false "工会" = some "原文并列范围" := by decide
example : roleFor_5afa12e380ba_7 true true false "妇女联合会" = some "原文并列范围" := by decide
example : roleFor_5afa12e380ba_7 true true false "未列入的其他类别" = none := by decide
example : roleFor_5afa12e380ba_7 true false false "工会" = none := by decide
example : roleFor_5afa12e380ba_7 true true true "工会" = none := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十八条（节选）　人民法院、人民检察院
按并列称谓核对人员和机关范围
-/
def participants_5afa12e380ba_38 : List String := ["人民法院", "人民检察院"]
def inClass_5afa12e380ba_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5afa12e380ba_38)
def roleFor_5afa12e380ba_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5afa12e380ba_38 p q e cat then some "原文并列范围" else none
theorem rule_5afa12e380ba_38 (p q e : Bool) (cat : String) :
    roleFor_5afa12e380ba_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5afa12e380ba_38 := by
  simp [roleFor_5afa12e380ba_38, inClass_5afa12e380ba_38, and_assoc]
example : roleFor_5afa12e380ba_38 true true false "人民法院" = some "原文并列范围" := by decide
example : roleFor_5afa12e380ba_38 true true false "人民检察院" = some "原文并列范围" := by decide
example : roleFor_5afa12e380ba_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_5afa12e380ba_38 true false false "人民法院" = none := by decide
example : roleFor_5afa12e380ba_38 true true true "人民法院" = none := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十四条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_e731cc5329d4_54 : List String := ["单位", "个人"]
def inClass_e731cc5329d4_54 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_e731cc5329d4_54)
def roleFor_e731cc5329d4_54 (p q e : Bool) (cat : String) : Option String :=
  if inClass_e731cc5329d4_54 p q e cat then some "禁止事项" else none
theorem rule_e731cc5329d4_54 (p q e : Bool) (cat : String) :
    roleFor_e731cc5329d4_54 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_e731cc5329d4_54 := by
  simp [roleFor_e731cc5329d4_54, inClass_e731cc5329d4_54, and_assoc]
example : roleFor_e731cc5329d4_54 true true false "单位" = some "禁止事项" := by decide
example : roleFor_e731cc5329d4_54 true true false "个人" = some "禁止事项" := by decide
example : roleFor_e731cc5329d4_54 true true false "未列入的其他类别" = none := by decide
example : roleFor_e731cc5329d4_54 true false false "单位" = none := by decide
example : roleFor_e731cc5329d4_54 true true true "单位" = none := by decide

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第三十九条（节选）　单位和个人都不得
地方分句所列主体与事项类别
-/
def participants_b963c3a0416f_39 : List String := ["单位", "个人"]
def inClass_b963c3a0416f_39 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_b963c3a0416f_39)
def roleFor_b963c3a0416f_39 (p q e : Bool) (cat : String) : Option String :=
  if inClass_b963c3a0416f_39 p q e cat then some "禁止事项" else none
theorem rule_b963c3a0416f_39 (p q e : Bool) (cat : String) :
    roleFor_b963c3a0416f_39 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_b963c3a0416f_39 := by
  simp [roleFor_b963c3a0416f_39, inClass_b963c3a0416f_39, and_assoc]
example : roleFor_b963c3a0416f_39 true true false "单位" = some "禁止事项" := by decide
example : roleFor_b963c3a0416f_39 true true false "个人" = some "禁止事项" := by decide
example : roleFor_b963c3a0416f_39 true true false "未列入的其他类别" = none := by decide
example : roleFor_b963c3a0416f_39 true false false "单位" = none := by decide
example : roleFor_b963c3a0416f_39 true true true "单位" = none := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_9542cafb405c_10 : List String := ["单位", "个人"]
def inClass_9542cafb405c_10 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_9542cafb405c_10)
def roleFor_9542cafb405c_10 (p q e : Bool) (cat : String) : Option String :=
  if inClass_9542cafb405c_10 p q e cat then some "原文并列范围" else none
theorem rule_9542cafb405c_10 (p q e : Bool) (cat : String) :
    roleFor_9542cafb405c_10 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_9542cafb405c_10 := by
  simp [roleFor_9542cafb405c_10, inClass_9542cafb405c_10, and_assoc]
example : roleFor_9542cafb405c_10 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_9542cafb405c_10 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_9542cafb405c_10 true true false "未列入的其他类别" = none := by decide
example : roleFor_9542cafb405c_10 true false false "单位" = none := by decide
example : roleFor_9542cafb405c_10 true true true "单位" = none := by decide

end LocalLaw.Supplement
