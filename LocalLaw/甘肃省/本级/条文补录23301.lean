import LocalLaw.Conditional
/- 仅核实一个明示前提或一组除外情形。行为人、时点、前提中的并列与择一、上位依据和其他例外另核。
“方可”只给必要条件。前提满足不代表当然获准。未经许可的禁令仅在确认缺少该许可时进入；
除外情形成立时只排除所引限制，不表示相反行为获准。材料不足时不作肯定判断。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十七条（节选）　从事家庭接生的人员，经考核并取得县级以上卫生行政部门核发的家庭接生员技术合格证后，方可从事正常产的家庭接生工作。
明示必要前提与行为顺序
-/
def check_27584b7c4922_27 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "从事正常产的家庭接生工作" && (condition "从事家庭接生的人员，经考核并取得县级以上卫生行政部门核发的家庭接生员技术合格证后" == .yes)
theorem rule_27584b7c4922_27 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_27584b7c4922_27 s f linked = true ↔ linked = true ∧ s "从事正常产的家庭接生工作" = true ∧ f "从事家庭接生的人员，经考核并取得县级以上卫生行政部门核发的家庭接生员技术合格证后" = .yes := by
  simp [check_27584b7c4922_27, and_assoc]
example : check_27584b7c4922_27 (fun _ => true) (fun _ => .yes) true = true := rfl
example : check_27584b7c4922_27 (fun _ => true) (fun _ => .no) true = false := rfl
example : check_27584b7c4922_27 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_27584b7c4922_27 (fun _ => true) (fun _ => .yes) false = false := rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十八条（节选）　市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息，但是明确告知提供该信息可能产生的不利后果并取得其书面同意的除外。
但书及除外情形与一般规则
-/
def check_8569de9331d4_18 (inScope : String → Bool) (condition : String → Fact) (sameCase : Bool) : Bool :=
  sameCase && inScope "市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息" && (condition "明确告知提供该信息可能产生的不利后果并取得其书面同意的" == .no)
theorem rule_8569de9331d4_18 (s : String → Bool) (f : String → Fact) (linked : Bool) :
    check_8569de9331d4_18 s f linked = true ↔ linked = true ∧ s "市场信用信息提供单位不得采集自然人的收入、存款、有价证券、商业保险、不动产、纳税数额等信息" = true ∧ f "明确告知提供该信息可能产生的不利后果并取得其书面同意的" = .no := by
  simp [check_8569de9331d4_18, and_assoc]
example : check_8569de9331d4_18 (fun _ => true) (fun _ => .no) true = true := rfl
example : check_8569de9331d4_18 (fun _ => true) (fun _ => .yes) true = false := rfl
example : check_8569de9331d4_18 (fun _ => true) (fun _ => .unknown) true = false := rfl
example : check_8569de9331d4_18 (fun _ => true) (fun _ => .no) false = false := rfl

end LocalLaw.Supplement
