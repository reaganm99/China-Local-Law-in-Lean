import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十六条（节选）　常务委员会主任、副主任、秘书长、委员
按并列称谓核对人员和机关范围
-/
def participants_43e1d2b81e64_66 : List String := ["常务委员会主任", "常务委员会副主任", "常务委员会秘书长", "常务委员会委员"]
def inClass_43e1d2b81e64_66 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_43e1d2b81e64_66)
def roleFor_43e1d2b81e64_66 (p q e : Bool) (cat : String) : Option String :=
  if inClass_43e1d2b81e64_66 p q e cat then some "原文并列范围" else none
theorem rule_43e1d2b81e64_66 (p q e : Bool) (cat : String) :
    roleFor_43e1d2b81e64_66 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_43e1d2b81e64_66 := by
  simp [roleFor_43e1d2b81e64_66, inClass_43e1d2b81e64_66, and_assoc]
example : roleFor_43e1d2b81e64_66 true true false "常务委员会主任" = some "原文并列范围" := by decide
example : roleFor_43e1d2b81e64_66 true true false "常务委员会委员" = some "原文并列范围" := by decide
example : roleFor_43e1d2b81e64_66 true true false "未列入的其他类别" = none := by decide
example : roleFor_43e1d2b81e64_66 true false false "常务委员会主任" = none := by decide
example : roleFor_43e1d2b81e64_66 true true true "常务委员会主任" = none := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十二条（节选）　单位和个人，应当
地方分句所列主体与事项类别
-/
def participants_5f807ff1a5ba_22 : List String := ["单位", "个人"]
def inClass_5f807ff1a5ba_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_5f807ff1a5ba_22)
def roleFor_5f807ff1a5ba_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_5f807ff1a5ba_22 p q e cat then some "应办事项" else none
theorem rule_5f807ff1a5ba_22 (p q e : Bool) (cat : String) :
    roleFor_5f807ff1a5ba_22 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_5f807ff1a5ba_22 := by
  simp [roleFor_5f807ff1a5ba_22, inClass_5f807ff1a5ba_22, and_assoc]
example : roleFor_5f807ff1a5ba_22 true true false "单位" = some "应办事项" := by decide
example : roleFor_5f807ff1a5ba_22 true true false "个人" = some "应办事项" := by decide
example : roleFor_5f807ff1a5ba_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_5f807ff1a5ba_22 true false false "单位" = none := by decide
example : roleFor_5f807ff1a5ba_22 true true true "单位" = none := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十四条（节选）　居民委员会、村民委员会
按并列称谓核对人员和机关范围
-/
def participants_d7cc887e46a1_14 : List String := ["村民委员会", "居民委员会"]
def inClass_d7cc887e46a1_14 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d7cc887e46a1_14)
def roleFor_d7cc887e46a1_14 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d7cc887e46a1_14 p q e cat then some "原文并列范围" else none
theorem rule_d7cc887e46a1_14 (p q e : Bool) (cat : String) :
    roleFor_d7cc887e46a1_14 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d7cc887e46a1_14 := by
  simp [roleFor_d7cc887e46a1_14, inClass_d7cc887e46a1_14, and_assoc]
example : roleFor_d7cc887e46a1_14 true true false "村民委员会" = some "原文并列范围" := by decide
example : roleFor_d7cc887e46a1_14 true true false "居民委员会" = some "原文并列范围" := by decide
example : roleFor_d7cc887e46a1_14 true true false "未列入的其他类别" = none := by decide
example : roleFor_d7cc887e46a1_14 true false false "村民委员会" = none := by decide
example : roleFor_d7cc887e46a1_14 true true true "村民委员会" = none := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十二条（节选）　省、市、县人民政府
按并列称谓核对人员和机关范围
-/
def participants_bc112a34703f_12 : List String := ["省人民政府", "市人民政府", "县人民政府"]
def inClass_bc112a34703f_12 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_bc112a34703f_12)
def roleFor_bc112a34703f_12 (p q e : Bool) (cat : String) : Option String :=
  if inClass_bc112a34703f_12 p q e cat then some "原文并列范围" else none
theorem rule_bc112a34703f_12 (p q e : Bool) (cat : String) :
    roleFor_bc112a34703f_12 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_bc112a34703f_12 := by
  simp [roleFor_bc112a34703f_12, inClass_bc112a34703f_12, and_assoc]
example : roleFor_bc112a34703f_12 true true false "省人民政府" = some "原文并列范围" := by decide
example : roleFor_bc112a34703f_12 true true false "县人民政府" = some "原文并列范围" := by decide
example : roleFor_bc112a34703f_12 true true false "未列入的其他类别" = none := by decide
example : roleFor_bc112a34703f_12 true false false "省人民政府" = none := by decide
example : roleFor_bc112a34703f_12 true true true "省人民政府" = none := by decide

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第十八条（节选）　企业、事业单位
按并列称谓核对人员和机关范围
-/
def participants_81124c499603_18 : List String := ["企业", "事业单位"]
def inClass_81124c499603_18 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_81124c499603_18)
def roleFor_81124c499603_18 (p q e : Bool) (cat : String) : Option String :=
  if inClass_81124c499603_18 p q e cat then some "原文并列范围" else none
theorem rule_81124c499603_18 (p q e : Bool) (cat : String) :
    roleFor_81124c499603_18 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_81124c499603_18 := by
  simp [roleFor_81124c499603_18, inClass_81124c499603_18, and_assoc]
example : roleFor_81124c499603_18 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_81124c499603_18 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_81124c499603_18 true true false "未列入的其他类别" = none := by decide
example : roleFor_81124c499603_18 true false false "企业" = none := by decide
example : roleFor_81124c499603_18 true true true "企业" = none := by decide

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第二条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_cb6714bc0a13_2 : List String := ["单位", "个人"]
def inClass_cb6714bc0a13_2 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_cb6714bc0a13_2)
def roleFor_cb6714bc0a13_2 (p q e : Bool) (cat : String) : Option String :=
  if inClass_cb6714bc0a13_2 p q e cat then some "原文并列范围" else none
theorem rule_cb6714bc0a13_2 (p q e : Bool) (cat : String) :
    roleFor_cb6714bc0a13_2 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_cb6714bc0a13_2 := by
  simp [roleFor_cb6714bc0a13_2, inClass_cb6714bc0a13_2, and_assoc]
example : roleFor_cb6714bc0a13_2 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_cb6714bc0a13_2 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_cb6714bc0a13_2 true true false "未列入的其他类别" = none := by decide
example : roleFor_cb6714bc0a13_2 true false false "单位" = none := by decide
example : roleFor_cb6714bc0a13_2 true true true "单位" = none := by decide

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第十三条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_6d71afaefa2a_13 : List String := ["单位", "个人"]
def inClass_6d71afaefa2a_13 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_6d71afaefa2a_13)
def roleFor_6d71afaefa2a_13 (p q e : Bool) (cat : String) : Option String :=
  if inClass_6d71afaefa2a_13 p q e cat then some "原文并列范围" else none
theorem rule_6d71afaefa2a_13 (p q e : Bool) (cat : String) :
    roleFor_6d71afaefa2a_13 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_6d71afaefa2a_13 := by
  simp [roleFor_6d71afaefa2a_13, inClass_6d71afaefa2a_13, and_assoc]
example : roleFor_6d71afaefa2a_13 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_6d71afaefa2a_13 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_6d71afaefa2a_13 true true false "未列入的其他类别" = none := by decide
example : roleFor_6d71afaefa2a_13 true false false "单位" = none := by decide
example : roleFor_6d71afaefa2a_13 true true true "单位" = none := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第二十五条（节选）　单位或者个人不得
地方分句所列主体与事项类别
-/
def participants_a57b32c2d1d4_25 : List String := ["单位", "个人"]
def inClass_a57b32c2d1d4_25 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_a57b32c2d1d4_25)
def roleFor_a57b32c2d1d4_25 (p q e : Bool) (cat : String) : Option String :=
  if inClass_a57b32c2d1d4_25 p q e cat then some "禁止事项" else none
theorem rule_a57b32c2d1d4_25 (p q e : Bool) (cat : String) :
    roleFor_a57b32c2d1d4_25 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_a57b32c2d1d4_25 := by
  simp [roleFor_a57b32c2d1d4_25, inClass_a57b32c2d1d4_25, and_assoc]
example : roleFor_a57b32c2d1d4_25 true true false "单位" = some "禁止事项" := by decide
example : roleFor_a57b32c2d1d4_25 true true false "个人" = some "禁止事项" := by decide
example : roleFor_a57b32c2d1d4_25 true true false "未列入的其他类别" = none := by decide
example : roleFor_a57b32c2d1d4_25 true false false "单位" = none := by decide
example : roleFor_a57b32c2d1d4_25 true true true "单位" = none := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十八条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_d721387f8041_38 : List String := ["单位", "个人"]
def inClass_d721387f8041_38 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d721387f8041_38)
def roleFor_d721387f8041_38 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d721387f8041_38 p q e cat then some "原文并列范围" else none
theorem rule_d721387f8041_38 (p q e : Bool) (cat : String) :
    roleFor_d721387f8041_38 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d721387f8041_38 := by
  simp [roleFor_d721387f8041_38, inClass_d721387f8041_38, and_assoc]
example : roleFor_d721387f8041_38 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_d721387f8041_38 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_d721387f8041_38 true true false "未列入的其他类别" = none := by decide
example : roleFor_d721387f8041_38 true false false "单位" = none := by decide
example : roleFor_d721387f8041_38 true true true "单位" = none := by decide

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第三十九条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_7cb127f765c1_39 : List String := ["单位", "个人"]
def inClass_7cb127f765c1_39 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_7cb127f765c1_39)
def roleFor_7cb127f765c1_39 (p q e : Bool) (cat : String) : Option String :=
  if inClass_7cb127f765c1_39 p q e cat then some "原文并列范围" else none
theorem rule_7cb127f765c1_39 (p q e : Bool) (cat : String) :
    roleFor_7cb127f765c1_39 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_7cb127f765c1_39 := by
  simp [roleFor_7cb127f765c1_39, inClass_7cb127f765c1_39, and_assoc]
example : roleFor_7cb127f765c1_39 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_7cb127f765c1_39 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_7cb127f765c1_39 true true false "未列入的其他类别" = none := by decide
example : roleFor_7cb127f765c1_39 true false false "单位" = none := by decide
example : roleFor_7cb127f765c1_39 true true true "单位" = none := by decide

end LocalLaw.Supplement
