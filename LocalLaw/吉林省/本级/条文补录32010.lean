import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十一条（节选）　企业事业单位，应当
地方分句所列主体与事项类别
-/
def participants_d11e8bc92dbf_11 : List String := ["企业", "事业单位"]
def inClass_d11e8bc92dbf_11 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d11e8bc92dbf_11)
def roleFor_d11e8bc92dbf_11 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d11e8bc92dbf_11 p q e cat then some "应办事项" else none
theorem rule_d11e8bc92dbf_11 (p q e : Bool) (cat : String) :
    roleFor_d11e8bc92dbf_11 p q e cat = some "应办事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d11e8bc92dbf_11 := by
  simp [roleFor_d11e8bc92dbf_11, inClass_d11e8bc92dbf_11, and_assoc]
example : roleFor_d11e8bc92dbf_11 true true false "企业" = some "应办事项" := by decide
example : roleFor_d11e8bc92dbf_11 true true false "事业单位" = some "应办事项" := by decide
example : roleFor_d11e8bc92dbf_11 true true false "未列入的其他类别" = none := by decide
example : roleFor_d11e8bc92dbf_11 true false false "企业" = none := by decide
example : roleFor_d11e8bc92dbf_11 true true true "企业" = none := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第二十七条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_d7341324dec9_27 : List String := ["单位", "个人"]
def inClass_d7341324dec9_27 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d7341324dec9_27)
def roleFor_d7341324dec9_27 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d7341324dec9_27 p q e cat then some "禁止事项" else none
theorem rule_d7341324dec9_27 (p q e : Bool) (cat : String) :
    roleFor_d7341324dec9_27 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d7341324dec9_27 := by
  simp [roleFor_d7341324dec9_27, inClass_d7341324dec9_27, and_assoc]
example : roleFor_d7341324dec9_27 true true false "单位" = some "禁止事项" := by decide
example : roleFor_d7341324dec9_27 true true false "个人" = some "禁止事项" := by decide
example : roleFor_d7341324dec9_27 true true false "未列入的其他类别" = none := by decide
example : roleFor_d7341324dec9_27 true false false "单位" = none := by decide
example : roleFor_d7341324dec9_27 true true true "单位" = none := by decide

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第三十二条（节选）　企业事业单位可以
地方分句所列主体与事项类别
-/
def participants_d7341324dec9_32 : List String := ["企业", "事业单位"]
def inClass_d7341324dec9_32 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d7341324dec9_32)
def roleFor_d7341324dec9_32 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d7341324dec9_32 p q e cat then some "可选事项" else none
theorem rule_d7341324dec9_32 (p q e : Bool) (cat : String) :
    roleFor_d7341324dec9_32 p q e cat = some "可选事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d7341324dec9_32 := by
  simp [roleFor_d7341324dec9_32, inClass_d7341324dec9_32, and_assoc]
example : roleFor_d7341324dec9_32 true true false "企业" = some "可选事项" := by decide
example : roleFor_d7341324dec9_32 true true false "事业单位" = some "可选事项" := by decide
example : roleFor_d7341324dec9_32 true true false "未列入的其他类别" = none := by decide
example : roleFor_d7341324dec9_32 true false false "企业" = none := by decide
example : roleFor_d7341324dec9_32 true true true "企业" = none := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第四条（节选）　单位和个人不得
地方分句所列主体与事项类别
-/
def participants_1ad0fbf75278_4 : List String := ["单位", "个人"]
def inClass_1ad0fbf75278_4 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ad0fbf75278_4)
def roleFor_1ad0fbf75278_4 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ad0fbf75278_4 p q e cat then some "禁止事项" else none
theorem rule_1ad0fbf75278_4 (p q e : Bool) (cat : String) :
    roleFor_1ad0fbf75278_4 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ad0fbf75278_4 := by
  simp [roleFor_1ad0fbf75278_4, inClass_1ad0fbf75278_4, and_assoc]
example : roleFor_1ad0fbf75278_4 true true false "单位" = some "禁止事项" := by decide
example : roleFor_1ad0fbf75278_4 true true false "个人" = some "禁止事项" := by decide
example : roleFor_1ad0fbf75278_4 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ad0fbf75278_4 true false false "单位" = none := by decide
example : roleFor_1ad0fbf75278_4 true true true "单位" = none := by decide

end LocalLaw.Supplement
