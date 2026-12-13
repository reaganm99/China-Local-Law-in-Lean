import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第四十条（节选）　单位和个人
按并列称谓核对人员和机关范围
-/
def participants_01e3bef050d1_40 : List String := ["单位", "个人"]
def inClass_01e3bef050d1_40 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_01e3bef050d1_40)
def roleFor_01e3bef050d1_40 (p q e : Bool) (cat : String) : Option String :=
  if inClass_01e3bef050d1_40 p q e cat then some "原文并列范围" else none
theorem rule_01e3bef050d1_40 (p q e : Bool) (cat : String) :
    roleFor_01e3bef050d1_40 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_01e3bef050d1_40 := by
  simp [roleFor_01e3bef050d1_40, inClass_01e3bef050d1_40, and_assoc]
example : roleFor_01e3bef050d1_40 true true false "单位" = some "原文并列范围" := by decide
example : roleFor_01e3bef050d1_40 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_01e3bef050d1_40 true true false "未列入的其他类别" = none := by decide
example : roleFor_01e3bef050d1_40 true false false "单位" = none := by decide
example : roleFor_01e3bef050d1_40 true true true "单位" = none := by decide

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第四十四条（节选）　人民政府、人民法院、人民检察院履行
地方分句所列主体与事项类别
-/
def participants_20d9fd2edc59_44 : List String := ["人民政府", "人民法院", "人民检察院"]
def inClass_20d9fd2edc59_44 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_20d9fd2edc59_44)
def roleFor_20d9fd2edc59_44 (p q e : Bool) (cat : String) : Option String :=
  if inClass_20d9fd2edc59_44 p q e cat then some "履行事项" else none
theorem rule_20d9fd2edc59_44 (p q e : Bool) (cat : String) :
    roleFor_20d9fd2edc59_44 p q e cat = some "履行事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_20d9fd2edc59_44 := by
  simp [roleFor_20d9fd2edc59_44, inClass_20d9fd2edc59_44, and_assoc]
example : roleFor_20d9fd2edc59_44 true true false "人民政府" = some "履行事项" := by decide
example : roleFor_20d9fd2edc59_44 true true false "人民检察院" = some "履行事项" := by decide
example : roleFor_20d9fd2edc59_44 true true false "未列入的其他类别" = none := by decide
example : roleFor_20d9fd2edc59_44 true false false "人民政府" = none := by decide
example : roleFor_20d9fd2edc59_44 true true true "人民政府" = none := by decide

end LocalLaw.Supplement
