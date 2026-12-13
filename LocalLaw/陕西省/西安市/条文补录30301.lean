import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十八条（节选）　企业事业单位
按并列称谓核对人员和机关范围
-/
def participants_1ea097c8c981_28 : List String := ["企业", "事业单位"]
def inClass_1ea097c8c981_28 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_1ea097c8c981_28)
def roleFor_1ea097c8c981_28 (p q e : Bool) (cat : String) : Option String :=
  if inClass_1ea097c8c981_28 p q e cat then some "原文并列范围" else none
theorem rule_1ea097c8c981_28 (p q e : Bool) (cat : String) :
    roleFor_1ea097c8c981_28 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_1ea097c8c981_28 := by
  simp [roleFor_1ea097c8c981_28, inClass_1ea097c8c981_28, and_assoc]
example : roleFor_1ea097c8c981_28 true true false "企业" = some "原文并列范围" := by decide
example : roleFor_1ea097c8c981_28 true true false "事业单位" = some "原文并列范围" := by decide
example : roleFor_1ea097c8c981_28 true true false "未列入的其他类别" = none := by decide
example : roleFor_1ea097c8c981_28 true false false "企业" = none := by decide
example : roleFor_1ea097c8c981_28 true true true "企业" = none := by decide

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十二条（节选）　禁止任何单位和个人
地方分句所列主体与事项类别
-/
def participants_d3c2dd0ec7f5_52 : List String := ["单位", "个人"]
def inClass_d3c2dd0ec7f5_52 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_d3c2dd0ec7f5_52)
def roleFor_d3c2dd0ec7f5_52 (p q e : Bool) (cat : String) : Option String :=
  if inClass_d3c2dd0ec7f5_52 p q e cat then some "禁止事项" else none
theorem rule_d3c2dd0ec7f5_52 (p q e : Bool) (cat : String) :
    roleFor_d3c2dd0ec7f5_52 p q e cat = some "禁止事项" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_d3c2dd0ec7f5_52 := by
  simp [roleFor_d3c2dd0ec7f5_52, inClass_d3c2dd0ec7f5_52, and_assoc]
example : roleFor_d3c2dd0ec7f5_52 true true false "单位" = some "禁止事项" := by decide
example : roleFor_d3c2dd0ec7f5_52 true true false "个人" = some "禁止事项" := by decide
example : roleFor_d3c2dd0ec7f5_52 true true false "未列入的其他类别" = none := by decide
example : roleFor_d3c2dd0ec7f5_52 true false false "单位" = none := by decide
example : roleFor_d3c2dd0ec7f5_52 true true true "单位" = none := by decide

end LocalLaw.Supplement
