import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第二十二条（节选）　组织和个人
按并列称谓核对人员和机关范围
-/
def participants_fbb5fd33cf3d_22 : List String := ["组织", "个人"]
def inClass_fbb5fd33cf3d_22 (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_fbb5fd33cf3d_22)
def roleFor_fbb5fd33cf3d_22 (p q e : Bool) (cat : String) : Option String :=
  if inClass_fbb5fd33cf3d_22 p q e cat then some "原文并列范围" else none
theorem rule_fbb5fd33cf3d_22 (p q e : Bool) (cat : String) :
    roleFor_fbb5fd33cf3d_22 p q e cat = some "原文并列范围" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_fbb5fd33cf3d_22 := by
  simp [roleFor_fbb5fd33cf3d_22, inClass_fbb5fd33cf3d_22, and_assoc]
example : roleFor_fbb5fd33cf3d_22 true true false "组织" = some "原文并列范围" := by decide
example : roleFor_fbb5fd33cf3d_22 true true false "个人" = some "原文并列范围" := by decide
example : roleFor_fbb5fd33cf3d_22 true true false "未列入的其他类别" = none := by decide
example : roleFor_fbb5fd33cf3d_22 true false false "组织" = none := by decide
example : roleFor_fbb5fd33cf3d_22 true true true "组织" = none := by decide

end LocalLaw.Supplement
