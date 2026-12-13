import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第八条（节选）　组织或者个人不得
地方分句所列主体与事项类别
-/
def participants_02d3bc83e797_8 : List String := ["组织", "个人"]
def inClass_02d3bc83e797_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_02d3bc83e797_8)
def roleFor_02d3bc83e797_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_02d3bc83e797_8 p q e cat then some "禁止事项" else none
theorem rule_02d3bc83e797_8 (p q e : Bool) (cat : String) :
    roleFor_02d3bc83e797_8 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_02d3bc83e797_8 := by
  simp [roleFor_02d3bc83e797_8, inClass_02d3bc83e797_8, and_assoc]
example : roleFor_02d3bc83e797_8 true true false "组织" = some "禁止事项" := by decide
example : roleFor_02d3bc83e797_8 true true false "个人" = some "禁止事项" := by decide
example : roleFor_02d3bc83e797_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_02d3bc83e797_8 true false false "组织" = none := by decide
example : roleFor_02d3bc83e797_8 true true true "组织" = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第八条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_42a50e4b00ba_8 : List String := ["企业", "事业单位"]
def inClass_42a50e4b00ba_8 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a50e4b00ba_8)
def roleFor_42a50e4b00ba_8 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a50e4b00ba_8 p q e cat then some "应办事项" else none
theorem rule_42a50e4b00ba_8 (p q e : Bool) (cat : String) :
    roleFor_42a50e4b00ba_8 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a50e4b00ba_8 := by
  simp [roleFor_42a50e4b00ba_8, inClass_42a50e4b00ba_8, and_assoc]
example : roleFor_42a50e4b00ba_8 true true false "企业" = some "应办事项" := by decide
example : roleFor_42a50e4b00ba_8 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_42a50e4b00ba_8 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a50e4b00ba_8 true false false "企业" = none := by decide
example : roleFor_42a50e4b00ba_8 true true true "企业" = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十七条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_42a50e4b00ba_17 : List String := ["企业", "事业单位"]
def inClass_42a50e4b00ba_17 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a50e4b00ba_17)
def roleFor_42a50e4b00ba_17 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a50e4b00ba_17 p q e cat then some "应办事项" else none
theorem rule_42a50e4b00ba_17 (p q e : Bool) (cat : String) :
    roleFor_42a50e4b00ba_17 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a50e4b00ba_17 := by
  simp [roleFor_42a50e4b00ba_17, inClass_42a50e4b00ba_17, and_assoc]
example : roleFor_42a50e4b00ba_17 true true false "企业" = some "应办事项" := by decide
example : roleFor_42a50e4b00ba_17 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_42a50e4b00ba_17 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a50e4b00ba_17 true false false "企业" = none := by decide
example : roleFor_42a50e4b00ba_17 true true true "企业" = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第三十三条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_42a50e4b00ba_33 : List String := ["单位", "个人"]
def inClass_42a50e4b00ba_33 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a50e4b00ba_33)
def roleFor_42a50e4b00ba_33 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a50e4b00ba_33 p q e cat then some "禁止事项" else none
theorem rule_42a50e4b00ba_33 (p q e : Bool) (cat : String) :
    roleFor_42a50e4b00ba_33 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a50e4b00ba_33 := by
  simp [roleFor_42a50e4b00ba_33, inClass_42a50e4b00ba_33, and_assoc]
example : roleFor_42a50e4b00ba_33 true true false "单位" = some "禁止事项" := by decide
example : roleFor_42a50e4b00ba_33 true true false "个人" = some "禁止事项" := by decide
example : roleFor_42a50e4b00ba_33 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a50e4b00ba_33 true false false "单位" = none := by decide
example : roleFor_42a50e4b00ba_33 true true true "单位" = none := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第三十七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_42a50e4b00ba_37 : List String := ["单位", "个人"]
def inClass_42a50e4b00ba_37 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_42a50e4b00ba_37)
def roleFor_42a50e4b00ba_37 (p q e : Bool) (cat : String) : Option String :=
  if inClass_42a50e4b00ba_37 p q e cat then some "禁止事项" else none
theorem rule_42a50e4b00ba_37 (p q e : Bool) (cat : String) :
    roleFor_42a50e4b00ba_37 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_42a50e4b00ba_37 := by
  simp [roleFor_42a50e4b00ba_37, inClass_42a50e4b00ba_37, and_assoc]
example : roleFor_42a50e4b00ba_37 true true false "单位" = some "禁止事项" := by decide
example : roleFor_42a50e4b00ba_37 true true false "个人" = some "禁止事项" := by decide
example : roleFor_42a50e4b00ba_37 true true false "未列入的其他类别" = none := by decide
example : roleFor_42a50e4b00ba_37 true false false "单位" = none := by decide
example : roleFor_42a50e4b00ba_37 true true true "单位" = none := by decide

end LocalLaw.Supplement
