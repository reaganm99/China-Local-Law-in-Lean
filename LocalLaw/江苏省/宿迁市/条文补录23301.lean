import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十条（节选）　未经本人书面同意不得采集自然人的收入、存款、有价证券、商业保险、不动产的信息和纳税数额信息，但国家机关、法律法规授权的具有管理公共事务职能的组织依法可以采集的除外。
但书及除外情形与一般规则
-/
def check_5079ded6f420_20 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "未经本人书面同意不得采集自然人的收入、存款、有价证券、商业保险、不动产的信息和纳税数额信息" && (condition "国家机关、法律法规授权的具有管理公共事务职能的组织依法可以采集的" == .no)
theorem rule_5079ded6f420_20 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_5079ded6f420_20 s f linked = true ↔ linked = true ∧ s "未经本人书面同意不得采集自然人的收入、存款、有价证券、商业保险、不动产的信息和纳税数额信息" = true ∧ f "国家机关、法律法规授权的具有管理公共事务职能的组织依法可以采集的" = .no := by
  simp [check_5079ded6f420_20, and_assoc]
example : check_5079ded6f420_20 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_5079ded6f420_20 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_5079ded6f420_20 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_5079ded6f420_20 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
